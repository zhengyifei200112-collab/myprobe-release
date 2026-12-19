# Third-Party Open-Source Notices

MyProbe v2 is proprietary software (see [LICENSE](LICENSE)), Copyright (c) 2026 Zyforge.  
It distributes and builds upon the following third-party open-source components, each governed by its own respective license.

## Backend (Go Modules)

| Component | Version | License | Upstream / Copyright |
| :--- | :--- | :--- | :--- |
| `github.com/coder/websocket` | v1.8.14 | ISC | Copyright (c) 2025 Coder |
| `github.com/gin-gonic/gin` | v1.11.0 | MIT | Copyright (c) 2014 Manuel Martínez-Almeida |
| `github.com/shirou/gopsutil/v4` | v4.26.6 | BSD-3-Clause | Copyright (c) 2014 WAKAYAMA Shirou |
| `modernc.org/sqlite` | v1.42.2 | BSD-3-Clause | Copyright (c) 2017 The Sqlite Authors (bundles SQLite, Public Domain) |
| `golang.org/x/crypto` | v0.54.0 | BSD-3-Clause | Copyright (c) 2009 The Go Authors |
| `golang.org/x/net` | v0.56.0 | BSD-3-Clause | Copyright (c) 2009 The Go Authors |
| `golang.org/x/sys` | v0.47.0 | BSD-3-Clause | Copyright (c) 2009 The Go Authors |
| `golang.org/x/text` | v0.40.0 | BSD-3-Clause | Copyright (c) 2009 The Go Authors |
| `golang.org/x/mod` | v0.37.0 | BSD-3-Clause | Copyright (c) 2009 The Go Authors |
| Go Standard Library | Go 1.26 | BSD-3-Clause | Copyright (c) The Go Authors |

Transitive Go dependencies are listed in `go.mod` / `go.sum` within the private build repository and are distributed under their respective permissive open-source licenses (MIT, BSD-2/3-Clause, Apache-2.0, ISC).

## Frontend (Bundled JavaScript & Assets)

| Component | Version | License | Upstream / Copyright |
| :--- | :--- | :--- | :--- |
| `vue` | 3.5.44 | MIT | Copyright (c) 2018-present Yuxi (Evan) You |
| `vue-router` | 4.6.5 | MIT | Copyright (c) 2019-present Eduardo San Martin Morote |
| `echarts` | 6.1.0 | Apache-2.0 | Copyright (c) The Apache Software Foundation |
| `zrender` | 6.1.0 | BSD-3-Clause | Copyright (c) Baidu Inc. |
| `country-flag-icons` | 1.6.20 | MIT | Copyright (c) Nikolay Kuchumov |

Build-time tools (not redistributed at runtime): `vite` (MIT), `@vitejs/plugin-vue` (MIT), `typescript` (Apache-2.0), `vue-tsc` (MIT).

## License Texts Reference

Standard texts of MIT, BSD-3-Clause, ISC, and Apache-2.0 licenses are available from the Open Source Initiative (https://opensource.org/licenses) and the Apache Software Foundation (https://www.apache.org/licenses/LICENSE-2.0).

If you notice any attribution omission or license concern, please contact Zyforge via the distribution repository issue tracker.
