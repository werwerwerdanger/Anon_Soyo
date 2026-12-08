# NapCat 全量备份（2026-12-08）

## 这是什么

国内 QQ 协议端 **NapCatQQ** 的运行文件完整快照，用于在无法从上游重新下载的情况下恢复。

## 为什么需要这份备份

- **2026-11-10**：NapCatQQ（12.5k star）在 README 写下 `## Ending`，宣告停止维护
- **2026-11-12**：仓库清空，所有 GitHub Release 删除，`napcat-linux-installer` / `NapCat-Installer` / `NapCat-Docker` 仓库全部 404
- **2026-11-09**：同生态项目 SnowLuma 收到腾讯律师函，仓库从公开转为私有并删除

上游最后一条公告原文：

> 如果感兴趣可以自行 Fork，不再提供除版本更新以外内容，直到失效。
> 如果追求稳定性更推荐官方 Bot，非常感谢一路陪伴。

**结论：这份文件是绝版，一旦丢失无法从任何官方渠道重新获取。**

## 版本信息

| 项目 | 值 |
|---|---|
| NapCat 版本 | 4.18.38（上游最后一个公开版本） |
| 支持的 Windows QQ | 9.9.36-53644（上限，更高版本会弹「文件已损坏」） |
| 支持的 Linux QQ | 3.2.20-40990（`qqnt.json` 中 `linuxVersion`） |
| 备份日期 | 2026-12-08 |
| 备份机器 | Windows，`C:\Users\20633\NapCat` |

## 目录说明

| 路径 | 说明 |
|---|---|
| `napcat.mjs` | 核心，3.0MB 纯 JS，跨平台，含全部业务逻辑 |
| `native/` | 各平台原生模块（`MoeHoo`=协议包处理、`napi2native`、`ffmpeg`、`pty`） |
| `config/` | NapCat 配置（WebUI、OneBot 账号等） |
| `static/` | WebUI 静态资源 |
| `NapCatWinBootMain.exe` + `NapCatWinBootHook.dll` | Windows 注入器（DLL 注入 QQ.exe） |
| `launcher*.bat` / `start_*.bat` | 启动脚本 |
| `qqnt.json` | QQ 版本标识配置 |

**未包含**：`_dl/`（下载的 QQ 安装包，316MB）、`node_modules/`、`cache/`、`logs/`、`*.db`。

## 怎么恢复

### Windows

1. 把整个目录放到任意位置（如 `C:\Users\<user>\NapCat`）
2. 确保安装 **QQ 9.9.36-53644**（更高版本不兼容）
3. 运行 `launcher.bat`，或带 QQ 号快速登录：`launcher.bat 2458713318`

### Linux

`napcat.mjs` 和 `native/*.linux.x64.node` 是跨平台的，但**缺少 Linux 注入器 `libnapcat_launcher.so`**（上游从未单独发布，只由已删除的 installer 仓库分发）。因此 Linux 端无法仅靠这份备份跑起来。

## 重要提醒

- **不要升级 QQ**：9.9.36 是 NapCat 4.18.38 支持的最后版本，升级后注入会触发「文件已损坏」并退出
- **不要重新安装 NapCat**：上游已无任何下载渠道
- 如果追求长期稳定，社区接力项目 [SnowCat](https://github.com/DandanLLab/SnowCatQQ) 仍在维护（适配 QQ 9.9.37），但仅支持 Windows
