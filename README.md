<div align="center">

# MyProbe v2

**轻量、克制、零依赖的自托管 VPS 与服务监控探针**

<p>
  <img src="https://img.shields.io/badge/Release-v2.0.3-007aff?style=flat-square" alt="Release v2.0.1" />
  <img src="https://img.shields.io/badge/Platform-Linux%20amd64%2Farm64%20%7C%20Windows-10b981?style=flat-square" alt="Platforms" />
  <img src="https://img.shields.io/badge/Database-SQLite%20WAL%20Zero--Dep-6366f1?style=flat-square" alt="SQLite WAL" />
  <img src="https://img.shields.io/badge/License-Proprietary%20%C2%A9%20Zyforge-18181b?style=flat-square" alt="Proprietary License" />
</p>

<p>
  <a href="#-界面预览">界面预览</a> ·
  <a href="#-核心特性">核心特性</a> ·
  <a href="#-快速安装">快速安装</a> ·
  <a href="#-接入被控节点">接入节点</a> ·
  <a href="#-安全与隐私">安全与隐私</a> ·
  <a href="#-版权与许可">版权与许可</a>
</p>

</div>

---

> **MyProbe v2** 由 **Zyforge** 设计与维护，面向个人自托管 1–30 台境内外 VPS 与自建服务监控场景。  
> 本仓库为**官方预编译分发仓库**（不含源代码），仅提供 Release 二进制、校验清单、安装脚本、许可声明与使用文档。

## 📸 界面预览

### 公开监控看板（暗色模式 · 左右分栏 16+16 格延迟与丢包条）

<p align="center">
  <img src="docs/screenshots/dashboard-dark.png" alt="MyProbe v2 公开监控看板" width="100%" />
</p>

### 右滑抽屉 4-Tab 节点详情（聚焦常态 + 包络带 + 丢包热力条 + 加权摘要）

<p align="center">
  <img src="docs/screenshots/detail-drawer-latency.png" alt="MyProbe v2 节点详情抽屉" width="100%" />
</p>

### 管理控制台（带图标分组侧边栏 + 单一货币自动汇率折算）

<p align="center">
  <img src="docs/screenshots/admin-dark.png" alt="MyProbe v2 管理控制台" width="100%" />
</p>

---

## ✨ 核心特性

| 能力模块 | 亮点说明 |
| :--- | :--- |
| **零外部依赖** | 单一可执行文件内嵌前端资源与 SQLite WAL 存储（无须安装 MySQL / Redis / Node） |
| **高密度监控卡片** | 桌面 3 列平衡卡片 + 紧凑对比表格切换；每条线路**左 16 格纯延迟 + 右 16 格纯丢包**独立色条 |
| **运维级详情抽屉** | 右滑抽屉保留首页视野，支持直达链接分享：`概况`、`流量`（分组双柱图 + 速率）、`延迟`（`Ping/TCPing`、**聚焦常态**、包络带、热力条、加权摘要）、`事件` |
| **流量配额与账单** | 支持双向 / 仅出站 / 取大值口径、一键重置/校准；多币种账单支持**单一选定币种即时换算**（`CNY/USD/EUR/GBP/JPY/HKD/CAD`） |
| **服务拨测与证书** | 默认启用 HTTP/HTTPS 可用率与 TLS 证书剩余天数监测；公开页仅显示脱敏色块条，绝不泄露真实探测 URL |
| **统一告警中心** | 4 视图整合（规则 / 渠道 / 静默 / 故障记录），支持 Telegram / Webhook / Discord / SMTP、恢复通知与一键静默 |
| **托管分发与自升级** | 主控自带 `/agent-dist/*` 缓存与可选加速前缀同步，支持 SHA256 校验原子自升级（支持本地开关物理锁定） |
| **明暗双主题控制台** | 浅/深/跟随系统三态切换，强调色预设，单层分组图标侧边栏，零占位菜单 |

---

## 🚀 快速安装

### 方式一：Linux 服务端一键安装（推荐）

支持 `x86_64 (amd64)` 与 `ARM64 (aarch64)`（自动从本仓库 Latest Release 下载并校验 SHA256，注册 `systemd` 服务）：

```bash
curl -fsSL https://raw.githubusercontent.com/zhengyifei200112-collab/myprobe-release/main/install-server.sh \
  | sudo bash
```

国内服务器若直连 GitHub 较慢，可附带加速前缀：

```bash
curl -fsSL https://gh-proxy.com/https://raw.githubusercontent.com/zhengyifei200112-collab/myprobe-release/main/install-server.sh \
  | sudo bash -s -- --mirror https://gh-proxy.com
```

安装完成后：

- 默认监听 `127.0.0.1:25775`（推荐配合 Nginx / Caddy / Cloudflare Tunnel 反代并启用 HTTPS）
- 配置文件位于 `/etc/myprobe/myprobe.env`（自动生成 32 位以上加密主密钥）
- 首次启动若未指定管理员密码，会在日志中输出随机初始密码：`sudo journalctl -u myprobe-server -n 30`

### 方式二：手动下载预编译包（Linux / Windows）

前往 [**Releases**](https://github.com/zhengyifei200112-collab/myprobe-release/releases/latest) 下载对应架构文件，并使用 `SHA256SUMS.txt` 校验完整性：

| 文件名 | 适用环境 |
| :--- | :--- |
| `myprobe-server-linux-amd64` | Linux x86_64 主控服务端 |
| `myprobe-server-linux-arm64` | Linux ARM64 主控服务端 |
| `myprobe-server-windows-amd64.exe` | Windows x64 主控服务端 |
| `myprobe-agent-linux-amd64` | Linux x86_64 被控端探针 |
| `myprobe-agent-linux-arm64` | Linux ARM64 被控端探针 |
| `myprobe-agent-windows-amd64.exe` | Windows x64 被控端探针 |
| `manifest.json` | Agent 版本与 SHA256 清单 |
| `SHA256SUMS.txt` | 全量产物 SHA256 校验文件 |

Windows 快速启动示例（PowerShell）：

```powershell
$env:MYPROBE_LISTEN = "127.0.0.1:25775"
$env:MYPROBE_DATABASE = "data\myprobe.db"
$env:MYPROBE_AGENT_DIST_DIR = "data\agent-dist"
.\myprobe-server-windows-amd64.exe
```

> 附加 `--seed-demo` 参数可生成 13 台演示节点与 2 项公开服务体验完整界面（建议仅在测试数据库中使用）。

### 常用环境变量

完整模板见 [`.env.example`](.env.example)：

| 变量 | 默认值 | 说明 |
| :--- | :--- | :--- |
| `MYPROBE_LISTEN` | `0.0.0.0:25775` | 监听地址（反代场景建议设为 `127.0.0.1:25775`） |
| `MYPROBE_DATABASE` | `data/myprobe.db` | SQLite 数据库路径 |
| `MYPROBE_AGENT_DIST_DIR` | `data/agent-dist` | 主控托管的 Agent 分发目录 |
| `MYPROBE_ENCRYPTION_KEY` | — | 加密通知渠道/OAuth 凭证的主密钥（≥ 32 位随机字符） |
| `MYPROBE_ADMIN_USERNAME` | `admin` | 初始管理员用户名 |
| `MYPROBE_ADMIN_PASSWORD` | 随机生成 | 初始管理员密码（留空则首次启动打印于日志） |
| `MYPROBE_COOKIE_SECURE` | `false` | HTTPS 反代下建议改为 `true` |
| `MYPROBE_HTTP_PROBES_ENABLED` | `true` | 是否启用 HTTP/HTTPS 可用率与证书拨测 |

---

## 📡 接入被控节点

1. 登录管理后台 → **系统设置 → 接入与加速源**，填入你的主控访问地址（如 `https://probe.example.com`），保存配置。
2. 进入 **监控管理 → 节点与账单 → 添加节点**，保存后会弹出**仅展示一次**的接入命令：
   - **Linux systemd（主控直拉）**：自动从你的主控 `/agent-dist/` 拉取二进制并校验 SHA256，国内机器无需直连 GitHub。
   - **禁止远程自升级**：安装时勾选「禁止面板远程自升级」，或为 Agent 设置 `MYPROBE_DISABLE_SELF_UPDATE=true`。
3. 忘记保存命令或怀疑 Token 泄露时，在节点列表点击 **「重置接入」** 轮换新 Token（旧 Token 会立即失效）。

---

## 🔒 安全与隐私

- **无 Web SSH、无任意远程命令执行**，仅执行系统指标采集与受控探针任务。
- 公开面板强制脱敏节点公网 IP、隐藏真实主机名及内部探测目标 URL。
- 通知渠道密钥与 GitHub OAuth Secret 经主密钥加密存储；支持加密 `.mpb` 备份与恢复。
- 登录支持 bcrypt 密码哈希 + 失败限速，也可选开启 GitHub OAuth 白名单登录。

---

## ❓ 常见问题

**Q：可以修改、二开或商用部署 MyProbe v2 吗？**  
A：不可以。本项目为闭源专有软件，仅允许**个人非商业自托管使用**官方预编译版本；商用授权或合作咨询请通过 Issue 联系。

**Q：升级主控后，被控端怎么跟着更新？**  
A：新版本发布后，在后台「接入与加速源」点击同步（或替换服务器 `data/agent-dist/` 对应文件），再在「节点与账单」勾选在线节点点击「一键安全升级 Agent」即可（全程自动校验 SHA256 与 `.bak` 回滚保护）。

**Q：如何完全卸载服务端？**  
A：`sudo systemctl disable --now myprobe-server && sudo rm -f /etc/systemd/system/myprobe-server.service && sudo systemctl daemon-reload`，按需备份或清理 `/opt/myprobe` 与 `/etc/myprobe`。

---

## © 版权与许可

**Copyright © 2026 Zyforge. All rights reserved.**

- 本项目为闭源专有软件，使用前请阅读完整条款：[LICENSE](LICENSE)。
- 第三方开源组件版权与许可清单见：[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
