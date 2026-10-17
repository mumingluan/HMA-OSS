# 上游与依赖

本项目为 [frknkrc44/HMA-OSS](https://github.com/frknkrc44/HMA-OSS) 的 fork，继承 AGPL-3.0。原版权与 [CREDITS.md](CREDITS.md) 保留。

`external/AndroidVMTools` 固定在 `6fa2d5cbbf51c96fb81a9b5d96fdd74beac4aafe`，来源为 `.gitmodules` 中的公开上游。对应源码随源码附件提供。

其余 Gradle 依赖声明保留在原构建文件中。Gradle wrapper 的原始文件保留，Gradle 采用 Apache-2.0；Android SDK 仅作为外部构建工具使用。发布包不包含个人签名私钥、设备配置或固件样本。
