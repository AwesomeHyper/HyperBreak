# HyperBreak 公开主页与分发仓接手指南

本仓（`AwesomeHyper/HyperBreak`）是 **PUBLIC** 的项目主页、公开 Android 签名证书库和将来的 APK Release 分发入口。项目源码仓均为 AwesomeHyper 组织内部协作者私有仓。不要在公开 README、Issue 回复或公开文档中列出内部源码仓名称/链接、内部目录结构、源码编译教程，或复制私有参数、源码快照与内部运行日志。

## 目录职责

- `README.md` / `README.en.md`：**面向普通用户**的中英文说明，包含项目用途、功能亮点、安装要求、Releases 下载状态说明、离线验签方法、隐私与安全边界、Issue 反馈指引、团队与许可证。修改任一份必须同步另一份。开发者构建说明只放在内部源码仓各自的 README / AGENTS.md，不写进本公开主页。
- `assets/hyperbreak.svg`：品牌图。
- `HyperBreak-Cert/`：公开 X.509 证书 `AwesomeHyper.cer`（证书 SHA-256 pin `2C44D19F51CABA41D553FE19B2C0ED94001F03FEBCDCC1F0EC55081627179888`）、`SHA256SUMS`、`Test-ReleaseSignature.ps1` 与说明。公开证书不含私钥，**不要把它当成私钥文件删除**。
- `LICENSE`：本仓原创文档/脚本采用 MIT。

## 硬边界

- 2026-12-24 经仓库所有者明确要求，本仓已强推清理旧提交历史，收敛为单条 `First commit`。后续维护保持线性追加提交；未经所有者再次明确指示，不再重写公开历史。
- 未经维护者明确授权，**不建 tag、不发 Release、不上传 APK 附件**，也不把安装包、构建产物、内部名册文件、`.local/team.txt`、`local.properties` 或运行日志提交进 Git。
- 绝不提交或上传 `*.p12`、`*.pfx`、`*.jks`、`*.keystore`、`*.dpapi`、私钥 PEM 或任何本地私钥备份目录的内容与口令。
- 修改 `HyperBreak-Cert/Test-ReleaseSignature.ps1` 后必须用真实组织签名包、调试签名包和未签名包分别验证接受与拒绝。不得因验签失败而放宽证书 pin、包名或 `debuggable`/`testOnly` 检查。
- 不虚构已发布版本、支持机型或成功率。状态变化时同步更新两份 README。