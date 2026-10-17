# vivo 适配

基于 HMA-OSS `1fe86ce2b4a6f21197e6e92d15e054d609b7d77c`。

唯一运行时改动为 `ZygoteHook.getForceMountArgs` 的 `long[]` 分支：找到 GID 参数后返回 `Pair(true, gIDsVarIndex)`，不再因 isTopApp=false 跳过已有的数据隔离处理。其余变更是版本标识、构建配置与文档。模块作者、更新地址等元信息沿用上游。

主要验证环境为 PD2505 / OriginOS 6。此分支不新增私有接口扫描或其他应用列表隐藏策略。
