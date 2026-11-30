# iOS Archive Tools 安装包

安装包在 [GitHub Releases](https://github.com/wenping-office/ios-archive-tools-downloads/releases)。

## 前言

### Privacy Builder

在同一台 Mac 上为多个 iOS 产品打包时，本机用户名和项目路径可能随构建产物一起留下。Privacy Builder 为这种场景设计，适合希望减少打包产物中的本机信息，又不想为每个项目单独购置一台 Mac 来隔离构建环境的团队。

构建时可使用自定义编译路径，减少本机用户名和原项目路径被写入 IPA。导出后可扫描 IPA，检查是否还有路径残留。也支持在安装了 Xcode 的 macOS 虚拟机中完成构建、签名和导出。

### IPA Uploader

如果多个 iOS 产品共用一台 Mac 打包，又希望使用独立的上传环境，可以用 IPA Uploader 在 Windows 上上传已打包的 IPA。添加 App Store Connect API 密钥、选中 IPA 即可上传，Windows 端无需安装 Xcode。

在 Mac 上打包后，可将 IPA 传到租用的 Windows 云虚拟机，再用 IPA Uploader 上传。上传走云虚拟机的出网线路和公网 IP，可将上传网络与本地开发网络分开。

## 下载与激活

- [下载安装包](https://github.com/wenping-office/ios-archive-tools-downloads/releases)
- [获取激活码（ipauploader.top）](https://ipauploader.top/register)
- [Privacy Builder 使用说明（中英文）](https://ipauploader.top/guide#privacy-builder)
- [IPA Uploader 使用说明（中英文）](https://ipauploader.top/guide#ipa-uploader)

打开软件后，复制界面显示的设备注册码，在激活页面粘贴到对应产品下，选择使用天数并付款。回到付款弹窗点「我已支付」，然后将激活码复制回软件。忘记复制时，可在原付款浏览器打开激活页，通过「找回激活码」查询。

### Privacy Builder（macOS）

1. 下载适合 Mac 芯片的版本（Apple 芯片或 Intel），解压并打开。构建环境需要安装 Xcode。
2. 激活后，按终端提示选择 Xcode、项目、Target、Release Scheme 和导出类型。准备上架时选择「App Store」。
3. 确认输出目录并开始构建。完成后，终端会显示 IPA、构建报告和按需导出的 dSYM 压缩包的位置。

[查看 Privacy Builder 图文说明](https://ipauploader.top/guide#privacy-builder)

### IPA Uploader（Windows）

1. 按 Windows 系统类型下载 64 位（x64）或 32 位（ia32）版本，打开并激活。
2. 在 App Store Connect 准备团队 API 密钥，保存 Issuer ID、Key ID 和下载的 `.p8` 私钥。
3. 在软件中点「添加 API 密钥」，填写两个 ID 并选择 `.p8` 文件。保存后点「上传 IPA」，选择密钥和打包好的 IPA 文件。

[查看 IPA Uploader 图文说明](https://ipauploader.top/guide#ipa-uploader)

## 联系方式

- 管理员 QQ：188083699
- QQ 群：1134172939
- 邮箱：[188083699@qq.com](mailto:188083699@qq.com)
