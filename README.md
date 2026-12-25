# 扩展控制（Extended Controls）

## 简介与前置要求

在《神力科莎》（Assetto Corsa）中，为车辆、CSP 应用和 Content Manager 的控制项绑定键盘按键或控制器按钮。

这是 AssettoCN 汉化的独立中文版，沿用上游 AGPL-3.0 许可。应用依赖 Custom Shaders Patch（CSP），请使用 CSP build 2744 或更新版本。

独立版与官方版共用控制注册通道。使用独立版前，请在应用栏停用官方版，避免同一次按键被两份应用同时处理。

## 安装方式

**推荐通过 OpenShelf 游戏内伴侣一键热装。** [查看「扩展控制」商店详情页](https://openshelf.acmods.cn/apps/csp-ext-controls)

也可使用本仓库的 ZIP 安装包。

1. 从 [Releases](https://github.com/AssettoCN/app-csp-ext-controls/releases) 下载 `csp-ext-controls-v3.0.0-cn.1.zip` 和同一版本的 `SHA256SUMS.txt`。
2. 在下载目录打开 PowerShell，运行 `Get-FileHash .\csp-ext-controls-v3.0.0-cn.1.zip -Algorithm SHA256`，将结果中的哈希值与 `SHA256SUMS.txt` 里的对应值比对。
3. 校验一致后，将 ZIP 拖入 Content Manager 确认安装，或将包内的 `apps/` 解压到 Assetto Corsa 根目录。确认 `apps/lua/csp-ext-controls/` 下直接包含 `manifest.ini` 和 `csp-ext-controls.lua`。

## 使用说明

进入赛道，从应用栏打开 **Extended Controls**。

- **绑定按键**　在「车辆」或「应用」标签页选择控制项，或在 `Race`、`Replay` 等标签页找到 Content Manager 的命令。点击控制项旁的绑定按钮，再按下要使用的按键或按钮。
- **切换输入模式**　支持两种模式的控制项右侧会显示 `MPS`。使用两个按钮逐级增减时选「顺序切换」。使用多位置开关时，点击 `MPS` 旁的方框切到「多位置直选」，再分别绑定各个位置。
- **添加模组控制项**　车辆作者可在左上角菜单的设置中开启「开发者模式」，点击代码图标查看 SDK 示例，按示例编写车辆目录下的 `extension/ext_car_controls.ini`。玩家可直接绑定模组提供的自定义控制项。

## 上游来源、许可与汉化

原作者为 VRC（Virtual Racing Cars）。[上游目录 ext_controls/](https://github.com/ac-custom-shaders-patch/app-csp-defaults/tree/6dd07cf7a5a9956701f0c179ab0db2fb589eadc9/ext_controls) 提供源代码，本版运行文件来自 CSP App Shelf 的 [Extended Controls 3.0.0 官方安装包](https://acstuff.club/app/app-loader/app-ext_controls-3.0.0.zip)。

AssettoCN 汉化了主界面、设置、内置控制项和 SDK 说明，保留了上游绑定 ID 和示例配置值。上游 AGPL-3.0 许可原文见 [LICENSE](LICENSE)，改动详情见 [NOTICE.md](NOTICE.md)。
