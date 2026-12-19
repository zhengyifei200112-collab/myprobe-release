#!/usr/bin/env bash
set -euo pipefail

# MyProbe v2 Server Installer (Copyright (c) 2026 Zyforge — All rights reserved)
REPO="zhengyifei200112-collab/myprobe-release"
MIRROR=""
VERSION="latest"
INSTALL_DIR="/opt/myprobe"
CONFIG_DIR="/etc/myprobe"
DATA_DIR="/opt/myprobe/data"
LISTEN_ADDR="127.0.0.1:25775"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mirror) MIRROR="${2%/}"; shift 2 ;;
    --version) VERSION="$2"; shift 2 ;;
    --listen) LISTEN_ADDR="$2"; shift 2 ;;
    --dir) INSTALL_DIR="$2"; DATA_DIR="${INSTALL_DIR}/data"; shift 2 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

if [[ "$(id -u)" -ne 0 ]]; then
  echo "[MyProbe] Please run as root (sudo bash)." >&2
  exit 1
fi

ARCH_RAW="$(uname -m)"
case "$ARCH_RAW" in
  x86_64|amd64) ARCH="amd64" ;;
  aarch64|arm64) ARCH="arm64" ;;
  *) echo "[MyProbe] Unsupported architecture: $ARCH_RAW" >&2; exit 1 ;;
esac

if [[ "$VERSION" == "latest" ]]; then
  API_URL="https://api.github.com/repos/${REPO}/releases/latest"
  TAG="$(curl -fsSL --connect-timeout 15 "$API_URL" | grep -oE '"tag_name"[[:space:]]*:[[:space:]]*"[^"]+"' | head -n1 | sed -E 's/.*"([^"]+)"$/\1/')"
  if [[ -z "$TAG" ]]; then
    echo "[MyProbe] Failed to resolve latest release tag from GitHub API." >&2
    exit 1
  fi
  VERSION="$TAG"
fi

BASE_URL="https://github.com/${REPO}/releases/download/${VERSION}"
if [[ -n "$MIRROR" ]]; then
  BASE_URL="${MIRROR}/${BASE_URL}"
fi

mkdir -p "$INSTALL_DIR" "$DATA_DIR/agent-dist" "$CONFIG_DIR"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "[MyProbe] Downloading ${VERSION} checksums..."
curl -fSL --connect-timeout 15 --max-time 60 "${BASE_URL}/SHA256SUMS.txt" -o "${TMP_DIR}/SHA256SUMS.txt"

verify_sha() {
  local file="$1"
  local name="$2"
  if command -v sha256sum >/dev/null 2>&1; then
    local expected actual
    expected="$(awk -v n="$name" '$2 == n { print tolower($1) }' "${TMP_DIR}/SHA256SUMS.txt" | head -n1)"
    if [[ -n "$expected" ]]; then
      actual="$(sha256sum "$file" | awk '{ print tolower($1) }')"
      if [[ "$actual" != "$expected" ]]; then
        echo "[MyProbe] SHA256 mismatch for ${name}: expected=${expected} actual=${actual}" >&2
        exit 1
      fi
      echo "[MyProbe] Verified ${name}."
    fi
  fi
}

SERVER_BIN="myprobe-server-linux-${ARCH}"
echo "[MyProbe] Downloading ${SERVER_BIN}..."
curl -fSL --connect-timeout 15 --max-time 300 "${BASE_URL}/${SERVER_BIN}" -o "${TMP_DIR}/${SERVER_BIN}"
verify_sha "${TMP_DIR}/${SERVER_BIN}" "$SERVER_BIN"
install -m 0755 "${TMP_DIR}/${SERVER_BIN}" "${INSTALL_DIR}/myprobe-server"

for agent_bin in myprobe-agent-linux-amd64 myprobe-agent-linux-arm64 myprobe-agent-windows-amd64.exe; do
  echo "[MyProbe] Caching ${agent_bin} for /agent-dist/..."
  if curl -fSL --connect-timeout 15 --max-time 180 "${BASE_URL}/${agent_bin}" -o "${TMP_DIR}/${agent_bin}"; then
    verify_sha "${TMP_DIR}/${agent_bin}" "$agent_bin"
    install -m 0755 "${TMP_DIR}/${agent_bin}" "${DATA_DIR}/agent-dist/${agent_bin}"
  fi
done
curl -fSL --connect-timeout 15 --max-time 60 "${BASE_URL}/manifest.json" -o "${DATA_DIR}/agent-dist/manifest.json" || true

ENV_FILE="${CONFIG_DIR}/myprobe.env"
if [[ ! -f "$ENV_FILE" ]]; then
  ENC_KEY="$(head -c 32 /dev/urandom | base64 | tr -d '=\n/+ ' | head -c 40)"
  umask 077
  cat > "$ENV_FILE" <<EOF
MYPROBE_LISTEN=${LISTEN_ADDR}
MYPROBE_DATABASE=${DATA_DIR}/myprobe.db
MYPROBE_AGENT_DIST_DIR=${DATA_DIR}/agent-dist
MYPROBE_ENCRYPTION_KEY=${ENC_KEY}
MYPROBE_ADMIN_USERNAME=admin
MYPROBE_COOKIE_SECURE=false
MYPROBE_HTTP_PROBES_ENABLED=true
EOF
  echo "[MyProbe] Generated config at ${ENV_FILE}"
fi

SERVICE_FILE="/etc/systemd/system/myprobe-server.service"
cat > "$SERVICE_FILE" <<EOF
[Unit]
Description=MyProbe v2 Monitoring Server (Zyforge)
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=${INSTALL_DIR}
EnvironmentFile=${ENV_FILE}
ExecStart=${INSTALL_DIR}/myprobe-server
Restart=always
RestartSec=5
MemoryMax=256M
NoNewPrivileges=true

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now myprobe-server
echo "[MyProbe] Installed ${VERSION} and started myprobe-server."
echo "[MyProbe] Listening on ${LISTEN_ADDR} (check initial password via: journalctl -u myprobe-server -n 30)"
