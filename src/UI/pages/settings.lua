local cui = require("ui.cui")
local gui = ac.getUI()
local settings = require("settings")

local settingsPage = {}

local function settingsItem(label, item, hint)
        local changed = false
        if settings[item] ~= settings["__data__"][item]["default"] then
                ui.pushStyleColor(ui.StyleColor.Text, rgbm.colors.red)
        else
                ui.pushStyleColor(ui.StyleColor.Text, rgbm.colors.white)
        end
        ui.setCursorX(cui.windowMargin)
        if ui.checkbox(label, settings[item]) then
                settings[item] = not settings[item]
                changed = true
        end
        ui.popStyleColor(1)

        if hint then
                if ui.itemHovered(ui.HoveredFlags.AllowWhenBlockedByActiveItem) then
                        ui.tooltip(function() ui.text(hint) end)
                end
        end

        return changed
end

local function settingsText()
        ui.pushFont(ui.Font.Title)
        ui.textAligned("设置", vec2(0.5, 0.5), vec2(ui.availableSpaceX(), 30))
        ui.popFont()
end

function settingsPage:draw()
        settingsText()

        ui.setCursorY(105)

        ui.drawSimpleLine(vec2(0, ui.getCursorY()), vec2(ui.windowWidth(), ui.getCursorY()), gui.accentColor)
        ui.newLine()

        settingsItem(
                "显示图标说明",
                "showIconLegend",
                "在窗口底部显示信息、扩展物理和 Lua 图标的说明。"
        )
        settingsItem(
                "将所有控制项保存到当前车辆专用预设",
                "saveAllControlsToPreset",
                "默认情况下，“车辆”标签页之外的控制项会保存到主控制配置。"
        )

        settingsItem(
                "停用强制绑定",
                "disableForcedBinds",
                "禁止车辆脚本要求玩家绑定指定控制项。"
        )
        settingsItem("显示应用版本", "showAppVersion", "在窗口顶部显示应用版本。")

        if ac.getPatchVersionCode() > 2685 then
                settingsItem(
                        "切换 MPS 模式时保留绑定",
                        "disableBindDeactivation",
                        "默认在顺序切换和多位置开关间切换时，隐藏的绑定会被停用，以免冲突。"
                )
        end
        ui.newLine()

        settingsItem(
                "开发者模式",
                "developerMode",
                "启用开发者模式，仅在创建自定义车辆控制文件时需要。"
        )

        ui.newLine()

        ui.setCursorX(cui.windowMargin)
        if ui.button("重置", vec2(ui.windowWidth() - cui.windowMargin * 2, 22)) then
                for _k, _v in pairs(settings) do
                        for key, table in pairs(_v) do
                                settings[key] = table["default"]
                        end
                end
        end
end

return settingsPage
