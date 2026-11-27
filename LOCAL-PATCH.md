# vivo 适配

基于 HMA-OSS `9094d7db1682b680947e468c72d760e3334304ce`（`oss-177`）。

运行时改动仅位于 `ZygoteHook`：移除 `getForceMountArgs`（`long[]` 分支）与 `hookIntoZygoteProcessModern`（`ProcessParams` 分支）中的 `isTopApp` 限制，不再因 `isTopApp=false` 跳过已有的数据隔离处理。其余变更是版本标识、构建配置与文档。模块作者、更新地址等元信息沿用上游。

验证环境为 PD2505 / OriginOS 7（Android 17）。此分支不新增私有接口扫描或其他应用列表隐藏策略。
