# AwesomeHyper · Android 公开证书

[AwesomeHyper.cer](AwesomeHyper.cer) 是 AwesomeHyper 用于给 HyperBreak 正式安装包签名的 X.509 公钥证书（DER 格式，RSA 4096，主体 `CN=AwesomeHyper, OU=Android, O=AwesomeHyper`）。它只包含公钥，**不包含私钥**，用于离线核对 APK 是否由组织密钥签发，不需要导入手机或系统的根证书库。

| 项目 | 值 |
| --- | --- |
| 应用包名 | `org.awesomehyper.hyperbreak` |
| 证书有效期至 | 2066-12-24 |
| 证书文件 SHA-256（pin） | `2C44D19F51CABA41D553FE19B2C0ED94001F03FEBCDCC1F0EC55081627179888` |

## 这份签名对应什么样的安装包

由这份证书签名的官方完整安装包：

- 一个 APK 同时包含用户界面、Shell 连接服务与 Core / CorePost 运行组件；
- 包名为 `org.awesomehyper.hyperbreak`，正式版面向 `arm64-v8a`，最低 Android 12（API 31）；
- 非 `debuggable`、非 `testOnly`，按 16 KiB 页大小对齐；
- 不包含私钥、测试夹具或调试专用自检库。

## 离线验证步骤

准备 JDK 21、Android SDK Build Tools `37.0.0` 和 PowerShell 7，设置好 `JAVA_HOME` 和 `ANDROID_HOME`，然后在 PowerShell 7 中进入本目录执行：

```powershell
# 1. 核对证书文件本身没有被替换（输出应与上方 pin 完全一致）
(Get-FileHash -Algorithm SHA256 ./AwesomeHyper.cer).Hash

# 可选：查看证书有效期和颁发者详情
keytool -printcert -file ./AwesomeHyper.cer

# 2. 核对 APK 签名、包名、非调试标记与 16 KiB 对齐
./Test-ReleaseSignature.ps1 -Apk "C:\路径\到你的\HyperBreak.apk"
```

验签通过时脚本返回的对象中 `SignerSha256` 等于上方 pin，且 `Aligned` 为 `True`，同时退出码为 0。

> 同一个证书可以签发不同内容的安装包。确认签名后，请再对比发行方在 Release 页面公布的 APK 文件 SHA-256：
> `(Get-FileHash -Algorithm SHA256 "C:\路径\到你的\HyperBreak.apk").Hash`

## 常见问题

- **提示找不到 `java` 或 `apksigner`**：检查 `JAVA_HOME` 是否指向 JDK 21，以及 `ANDROID_HOME\build-tools\37.0.0` 是否存在（脚本会使用该目录下的 `apksigner.jar` 和 `zipalign.exe`）。
- **提示签名证书不匹配**：说明你手里的安装包不是由 AwesomeHyper 正式证书签发的（例如他人自行编译的调试签名包）。不要在来源不明的安装包上输入配对信息或执行系统级操作。
- **Android 签名与 Git 提交签名**：两者是相互独立的密钥体系。本目录核对的是 Android APK 安装包签名。

## 许可说明

本目录的原创说明和校验脚本按 [MIT](LICENSE) 提供，证书本身仅用于标识签名者身份。第三方组件的许可证（含 GPL-3.0 引擎部分的对应源码义务）不因 APK 签名而改变。