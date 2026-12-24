<p align="center">
  <img src="assets/hyperbreak.svg" width="84" height="84" alt="HyperBreak">
</p>

<h1 align="center">HyperBreak</h1>

<p align="center">
  简洁、直观的 Android 安全验证工具，由 AwesomeHyper 团队维护<br>
  <a href="README.en.md">English</a> · <a href="https://github.com/AwesomeHyper/HyperBreak/releases">下载与发布（Releases）</a> · <a href="https://github.com/AwesomeHyper/HyperBreak/issues">问题反馈（Issues）</a> · <a href="HyperBreak-Cert/README.md">验证安装包签名</a>
</p>

**HyperBreak** 是一款把操作界面、设备连接服务和运行组件整合在同一个安装包里的 Android 应用。安装一个 APK 即可使用完整界面与配套组件，无需手动拼合多个安装包。应用提供贴近 MIUIX 与 COUI 的两套原生视觉风格，可在设置中随时切换。

> [!IMPORTANT]
> **实验阶段提示**：HyperBreak 目前仍处于安全研究与实验阶段，尚未发布正式版 Release。请只在**本人拥有或已获得明确授权**的设备上使用。系统级验证可能导致设备意外重启或数据丢失，使用前请务必备份重要数据。
>
> **当前下载状态**：[`Releases`](https://github.com/AwesomeHyper/HyperBreak/releases) 页面目前暂未提供正式安装包。GitHub 自动生成的 `Source code (zip)` / `Source code (tar.gz)` 是源码归档，**不能作为 APK 安装**。正式发布后，请只从 Releases 页面下载以 `.apk` 结尾的安装包，并按下方「核对安装包真伪」步骤验签。

## 你能用它做什么

- **一眼看清运行状态**：首页顶部信息卡直接展示后台服务的真实连接状态，支持按压反馈；只有服务连接并准备就绪时，才能点按卡片进入后续流程。卡片下方会根据未启动、未就绪、运行中或完成/失败状态显示对应操作入口。
- **清晰的 USB 与无线连接引导**：按你选择的连接方式一次只展示一套步骤（无线 6 步、USB 4 步）。支持在通知栏直接输入配对码，也支持手动输入兜底。配对码只在内存中一次性使用并立即清除，不会写入日志、偏好设置、通知正文或文件。
- **按设备匹配的方案与后处理**：自动展示适配当前设备的方案（`YY-<ID>` 复选框单选）和后处理选项（复选框多选）。管理器图标取自本机已安装应用；暂时不可用的选项会变灰并说明原因，无法误点。
- **按需下载，双重校验**：只有勾选了需要下载的模块时，应用才会进入下载步骤。GitHub 加速源默认开启（可在设置中修改或关闭），下载过程会核对文件大小与 SHA-256。NoMount VFS 会自动匹配当前内核分支（包含 `android17-6.18` 的 `kg5` / `kg6` 区分），从官方发布压缩包的 `lkm/` 目录提取对应 `.ko` 并单独校验；无法可靠判断内核分支时会安全禁用并说明原因，避免选错模块。
- **完整、干净的过程日志**：实时查看、搜索、跟随、复制和导出运行日志，方便复盘与反馈问题。
- **实用工具与环境诊断**：集中提供权限状态、系统环境事实查看和常用诊断入口。
- **两套界面风格与细致外观设置**：支持 MIUIX 与 COUI 风格切换、深色模式、动态取色与显示大小调整；显示大小提供一条滑块和可直接点按修改的数值框。遵循系统减弱动效与无障碍设置。
- **开发者团队**：关于页展示 AwesomeHyper 组织信息与团队成员卡片（头像、账号与分工）。

## 安装要求

| 项目 | 要求 |
| --- | --- |
| 应用包名 | `org.awesomehyper.hyperbreak` |
| 系统版本 | Android 12（API 31）及以上 |
| 处理器架构 | 正式版支持 `arm64-v8a`（主流 ARM64 手机与平板） |
| 所需权限 | 按功能需要授予本地网络、通知、无线调试配对等权限；修改安全设置权限（`WRITE_SECURE_SETTINGS`）在应用内提供图文教学与一键复制命令 |

## 核对安装包真伪（验签）

为了保证安装包确实由 AwesomeHyper 签发且未被篡改，正式版 APK 均使用组织专用证书签名。你可以在本机离线完成核验：

1. **准备工具**：安装 JDK 21、Android SDK Build Tools `37.0.0` 与 PowerShell 7，并设置好 `JAVA_HOME` 和 `ANDROID_HOME` 环境变量。
2. **获取证书与脚本**：下载本仓库中的 [`HyperBreak-Cert/`](HyperBreak-Cert/README.md) 文件夹（或直接将整个仓库下载到电脑后进入该目录）。
3. **核对证书指纹**：确认证书文件 `AwesomeHyper.cer` 的 SHA-256 为：

   ```text
   2C44D19F51CABA41D553FE19B2C0ED94001F03FEBCDCC1F0EC55081627179888
   ```

4. **运行验签脚本**：

   ```powershell
   cd HyperBreak-Cert
   ./Test-ReleaseSignature.ps1 -Apk "C:\路径\到你的\安装包.apk"
   ```

   脚本会自动检查签名证书指纹、包名 `org.awesomehyper.hyperbreak`、非调试版本以及 16 KiB 对齐。

5. **比对文件 SHA-256**（正式 Release 发布时同步公布）：

   ```powershell
   (Get-FileHash -Algorithm SHA256 "C:\路径\到你的\安装包.apk").Hash
   ```

> 验签通过代表「这个包确实由我们的证书签发」，比对发布页公布的文件 SHA-256 则代表「你下载的文件与发布页那份一字节不差」。两者都通过即可放心安装。

## 隐私与安全边界

- **配对码零留存**：无线配对码只在进程内存中短暂存在，单次消费后立即清零，不进入日志、通知正文、文件、路由或截图。
- **最小数据收集**：应用不会收集你的个人身份信息；日志导出由你主动触发，分享前建议自行检查是否包含设备序列号等信息。
- **不承诺绝对安全**：构建期的去符号、封存与路径处理只能提高静态分析成本，不代表绝对不可逆向；请始终在可信环境中使用。

## 问题反馈

遇到问题或有改进建议，欢迎提交 [GitHub Issue](https://github.com/AwesomeHyper/HyperBreak/issues/new)。为了让维护者更快定位问题，建议附上：

- 应用版本号（关于页可见）与手机型号、Android / HyperOS 版本；
- 使用的是无线还是 USB 连接，以及复现步骤和实际现象；
- 遮盖设备序列号、账号信息后导出的日志片段或截图。

**请勿在公开 Issue 中粘贴配对码、私钥、密码或设备凭据。**

## 团队与致谢

HyperBreak 由 [AwesomeHyper](https://github.com/AwesomeHyper) 团队设计与开发：

- [Higanoneko](https://github.com/Higanoneko) — Framework / UI / UX
- [Aoki-Shinshi](https://github.com/Aoki-Shinshi)、[PianCat](https://github.com/PianCat)、[woshigenm](https://github.com/woshigenm)、[xingranya](https://github.com/xingranya)、[Yunnijian](https://github.com/Yunnijian) — Core Chain Designer

感谢 MIUIX、COUI 等开源界面库，以及 Android 安全研究社区提供的工具与灵感。

## 开源许可

- 本项目第一方原创代码采用 [MIT 许可证](LICENSE)。
- 第三方开源组件保留各自的许可证与声明。完整运行组件中包含基于 GPL-3.0 许可的第三方引擎部分，MIT 许可不覆盖该部分；对外分发包含该引擎的二进制时，需同时遵守 GPL-3.0 的对应源码与声明义务。