local cui = require("ui.cui")

local sdkPage = {}

local function sdkText()
        ui.pushFont(ui.Font.Title)
        ui.textAligned("SDK", vec2(0.5, 0.5), vec2(ui.availableSpaceX(), 30))
        ui.popFont()
end

local function sdkWindow()
        ui.childWindow("sdkWindow", vec2(451, 398), function()
                ui.pushFont(ui.Font.Small)

                ui.setCursorX(cui.windowMargin)
                ui.header("ext_car_controls.ini 参数")
                ui.drawSimpleLine(
                        vec2(cui.windowMargin, ui.getCursorY()),
                        vec2(ui.windowWidth() - cui.windowMargin - 1, ui.getCursorY()),
                        rgbm.colors.gray
                )
                ui.newLine()
                ui.setCursorX(cui.windowMargin)

                ui.setNextItemWidth()
                ui.copyable([[

[BALANCE] # 节名称对应 controls.ini 中的节（去掉 UP/DN）
TAB=Brakes # 此控制项所属的标签页名称
NAME=Brake Bias # 此控制项的显示名称
DN=DN # 与节名称组合成顺序切换的控制 ID
UP=UP # 与节名称组合成顺序切换的控制 ID
DN_LABEL=Move to Rear # 顺序切换中减小按键的标签
UP_LABEL=Move to Front # 顺序切换中增大按键的标签
POS=0 # 多位置开关可用的位置数量
POS_LABEL= # 位置的标签
ACTIVATION=0 # 优先于顺序切换和多位置开关
HOLD_MODE=0 # 可设为按一下切换或长按生效
EXT_PHYSICS=0 # 标记此控制是否用于扩展物理
LUA=0 # 标记可触发 Lua 事件的按键
HELP= # 鼠标悬停时显示的控制项说明

]])
                ui.newLine()

                ui.setCursorX(cui.windowMargin)
                ui.header("ext_app_controls.ini 参数")
                ui.drawSimpleLine(
                        vec2(cui.windowMargin, ui.getCursorY()),
                        vec2(ui.windowWidth() - cui.windowMargin - 1, ui.getCursorY()),
                        rgbm.colors.gray
                )
                ui.newLine()
                ui.setCursorX(cui.windowMargin)

                ui.setNextItemWidth()
                ui.copyable([[

[BALANCE] # 节名称对应 controls.ini 中的节（去掉 UP/DN）
TAB=Brakes # 此控制项所属的标签页名称
NAME=Brake Bias # 此控制项的显示名称
DN=DN # 与节名称组合成顺序切换的控制 ID
UP=UP # 与节名称组合成顺序切换的控制 ID
DN_LABEL=Move to Rear # 顺序切换中减小按键的标签
UP_LABEL=Move to Front # 顺序切换中增大按键的标签
POS=0 # 多位置开关可用的位置数量
POS_LABEL= # 位置的标签
ACTIVATION=0 # 优先于顺序切换和多位置开关
HOLD_MODE=0 # 可设为按一下切换或长按生效
HELP= # 鼠标悬停时显示的控制项说明

]])
                ui.newLine()

                ui.setCursorX(cui.windowMargin)
                ui.header("示例：为附加选项设置激活按键")
                ui.drawSimpleLine(
                        vec2(cui.windowMargin, ui.getCursorY()),
                        vec2(ui.windowWidth() - cui.windowMargin - 1, ui.getCursorY()),
                        rgbm.colors.gray
                )
                ui.newLine()
                ui.setCursorX(cui.windowMargin)

                ui.copyable([[

[__EXT_LIGHT_A]
TAB=Critical
NAME=Ignition
ACTIVATION=1
HELP=Toggles the ignition state. Press to toggle on, hold to toggle off.

]])
                ui.newLine()

                ui.setCursorX(cui.windowMargin)
                ui.header("示例：用两个附加选项设置顺序切换按键")
                ui.drawSimpleLine(
                        vec2(cui.windowMargin, ui.getCursorY()),
                        vec2(ui.windowWidth() - cui.windowMargin - 1, ui.getCursorY()),
                        rgbm.colors.gray
                )
                ui.newLine()
                ui.setCursorX(cui.windowMargin)

                ui.text([[
“EXT_LIGHT”后可添加文字来说明绑定的用途。
UP 和 DN 分别对应附加选项的字母。
在此例中，附加选项 E 用于向下切换，附加选项 F 用于向上切换。

]])
                ui.setCursorX(cui.windowMargin)
                ui.copyable([[

[__EXT_LIGHT_DISPLAY]
TAB=Display
NAME=Display Page
DN=E
UP=F
DN_LABEL=Page down
UP_LABEL=Page up
ACTIVATION=0
HELP=

]])

                ui.newLine()

                ui.setCursorX(cui.windowMargin)
                ui.header("[TAB_ORDER] 按指定顺序排列车辆控制的标签页")
                ui.drawSimpleLine(
                        vec2(cui.windowMargin, ui.getCursorY()),
                        vec2(ui.windowWidth() - cui.windowMargin - 1, ui.getCursorY()),
                        rgbm.colors.gray
                )

                ui.newLine()
                ui.setCursorX(cui.windowMargin)
                ui.text("若未指定标签页顺序，则按字母排序")

                ui.setCursorX(cui.windowMargin)
                ui.copyable([[

[TAB_ORDER]
TAB_1=Critical
TAB_2=Gearbox
TAB_3=Brakes
TAB_4=Suspension
TAB_5=Lights
TAB_6=Display
TAB_7=Misc.

]])

                ui.newLine()

                ui.setCursorX(cui.windowMargin)
                ui.header("车辆 Lua 脚本")
                ui.drawSimpleLine(
                        vec2(cui.windowMargin, ui.getCursorY()),
                        vec2(ui.windowWidth() - cui.windowMargin - 1, ui.getCursorY()),
                        rgbm.colors.gray
                )
                ui.newLine()
                ui.setCursorX(cui.windowMargin)

                ui.text([[
设置 LUA=1 可定义 Lua 控制项。
ext_car_controls.ini 中的节名称会自动加上“__EXT_CAR_”前缀。

在车辆物理脚本中注册事件监听器的示例：

]])

                ui.setCursorX(cui.windowMargin)
                ui.copyable([[

	local helloButton = ac.ControlButton("__EXT_CAR_HELLO")
	helloButton:onPressed(function()
		ac.log("Hello there")
	end)

]])
                ui.setCursorX(cui.windowMargin)
                ui.text([[

上例仅在按下已绑定的 HELLO 按钮时向日志输出“Hello there”。

为 Lua 创建控制项时，请设置 LUA=1，以避免与其他 AC 或 CM 控制项冲突。
]])

                ui.newLine()

                ui.setCursorX(cui.windowMargin)
                ui.header("调试")
                ui.drawSimpleLine(
                        vec2(cui.windowMargin, ui.getCursorY()),
                        vec2(ui.windowWidth() - cui.windowMargin - 1, ui.getCursorY()),
                        rgbm.colors.gray
                )
                ui.newLine()
                ui.setCursorX(cui.windowMargin)

                ui.text([[
日志会列出缺失的键及使用的默认值。
ext_car_controls.ini 需放在车辆的 extension 文件夹内。
如果该文件不存在，则会加载包含 CM 所有可用车辆控制项的默认文件。

]])
                ui.popFont()
        end)
end

function sdkPage:draw()
        sdkText()

        ui.setCursorY(105)
        ui.drawSimpleLine(vec2(0, ui.getCursorY()), vec2(ui.windowWidth(), ui.getCursorY()), rgbm.colors.red)
        ui.newLine()

        sdkWindow()
end

return sdkPage
