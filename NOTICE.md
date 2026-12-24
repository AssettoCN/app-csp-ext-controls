# 扩展控制的上游来源与改动说明

- 原作者为 VRC（Virtual Racing Cars）。
- 上游项目为 [ac-custom-shaders-patch/app-csp-defaults](https://github.com/ac-custom-shaders-patch/app-csp-defaults)，对应固定提交中的 [ext_controls/](https://github.com/ac-custom-shaders-patch/app-csp-defaults/tree/6dd07cf7a5a9956701f0c179ab0db2fb589eadc9/ext_controls)。
- 运行时基线为 [CSP AppShelf 官方 3.0.0 ZIP](https://acstuff.club/app/app-loader/app-ext_controls-3.0.0.zip)。其 SHA-256 为 `3cd4e2ab6afd6df857e2e20db4169c9a61e1ca037f16e73906d8b8d84b814183`。
- 独立中文版本为 `3.0.0-cn.1`，沿用上游 [AGPL-3.0 许可证](LICENSE)。

## 拆分与汉化

- 主脚本由 `ext_controls.lua` 改名为 `csp-ext-controls.lua`，对应 `apps/lua/csp-ext-controls/`。更新 manifest 的应用元数据，保留原窗口配置、标题和入口。
- 官方 AppShelf 包的运行时与固定提交内容一致，差异为文本的 CRLF 换行。此处保留 AppShelf 包的换行，并从上游应用目录逐字节保留 AGPL-3.0 许可原文及 VRC（Virtual Racing Cars）署名。
- 2026-12-24，由 AssettoCN 拆分并简体中文化主界面、设置、内置控制项名称、方向标签及 SDK 说明。绑定 ID、标签分组键、可复制示例中的配置值和外部应用注册协议沿用上游。主脚本内强制绑定弹窗的自引用使用独立安装 ID。
- 官方版与独立版共享上游控制注册通道。使用独立版时请在应用栏停用官方版，避免两份实例同时处理绑定事件。
