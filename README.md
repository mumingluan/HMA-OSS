# HMA-OSS · vivo prestart

[frknkrc44/HMA-OSS](https://github.com/frknkrc44/HMA-OSS) 的 vivo 适配分支，基于 `oss-173`，上游提交 `1fe86ce2b4a6f21197e6e92d15e054d609b7d77c`。

## 改动

vivo 的 `preStart_down` 路径可能传入 `isTopApp=false`，使原有应用数据隔离逻辑跳过这些受管进程。本分支只移除 `ZygoteHook.getForceMountArgs` 中找到 `long[]` 参数后的 isTopApp 限制，让既有隔离逻辑继续工作。

作用域、系统应用排除、targetSdk、GID 过滤与服务构造沿用上游。作者、更新地址及其他模块元信息沿用上游，版本号带有 `vivo-prestart` 后缀。

## 安装

从本仓库 Releases 下载 ZIP，通过支持 Zygisk 的模块管理器安装；管理器 APK 可单独安装。启用与隐藏规则按上游 HMA 使用方法设置。已加载的进程需要重新启动才会使用新版代码，Zygisk 模块更新按框架要求加载。

版本 `oss-173-vivo-prestart.2`，模块 ID `hma_oss_zygisk`，管理器包名 `org.frknkrc44.hma_oss`。发布 APK 使用本机 Android debug key，私钥不分发；与其他签名的管理器不能直接覆盖安装。

## 构建

```sh
git clone --recurse-submodules https://github.com/mumingluan/HMA-OSS.git
cd HMA-OSS
```

需要 JDK 21、Android SDK platform 37。复制 `local.properties.example` 为 `local.properties`，填写自己的 SDK 路径。使用自己的 Android debug keystore 或自行设置签名配置。Windows 可运行 `./build-local.ps1`；其他系统依次执行：

```sh
./gradlew :app:assembleRelease --no-daemon
./gradlew :zygote:generateReleaseSignInfo --rerun-tasks --no-daemon
./gradlew :zygote:assembleRelease --no-daemon
```

分开执行是为了先生成管理器 APK，再让模块嵌入正确的管理器与签名信息。

## 许可与来源

继承上游 **AGPL-3.0**，见 [LICENSE.md](LICENSE.md)。原致谢见 [CREDITS.md](CREDITS.md)，依赖和原始功能说明见 [上游项目](https://github.com/frknkrc44/HMA-OSS)。
