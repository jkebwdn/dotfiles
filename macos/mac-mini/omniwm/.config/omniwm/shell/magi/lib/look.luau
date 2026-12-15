-- User-owned look hooks; bundled widgets keep their actions and state updates.
local t = require("./tokens")

return require("./skin")({
    base = t.barHeight,
    size = { text = t.textSize, barSymbol = t.iconSize },
    clockBar = function(_, _)
        return ui.row{ gap = 0,
            ui.box{ w = t.edgeSpacer, h = 1 },
            ui.row{ h = t.controlHeight, pad = 9, radius = t.controlRadius, fill = t.controlFill,
                ui.text{ text = os.date("%H:%M  •  %d/%m/%y"), size = t.textSize,
                    weight = "medium", color = t.controlForeground } },
        }
    end,
    wifiBar = function(_, state)
        local name = "wifi"
        if state.wired then
            name = "network"
        elseif not state.power or not state.connected then
            name = "wifi.slash"
        end
        return ui.stack{ w = t.iconTarget, h = t.iconSlotHeight,
            radius = t.controlRadius, hover = "foreground/0.08",
            ui.symbol{ name = name, size = t.iconSize, weight = "medium", color = t.controlForeground } }
    end,
    volumeBar = function(_, state)
        return ui.stack{ w = t.iconTarget, h = t.iconSlotHeight,
            radius = t.controlRadius, hover = "foreground/0.08",
            ui.symbol{ name = state.symbol or "speaker.slash", size = t.iconSize,
                weight = "medium", color = t.controlForeground } }
    end,
    workspaceMarker = function(_, workspace)
        local active = workspace.focused
        local width = if active then t.workspaceMarkerActiveWidth else t.workspaceMarkerInactiveWidth
        return ui.stack{ w = width, h = t.workspaceMarkerHeight,
            radius = t.workspaceMarkerHeight / 2,
            fill = if active then t.activeFill else nil,
            ui.text{ text = workspace.name, size = t.textSize,
                weight = if active then "semibold" else "medium",
                color = if active then t.activeText else t.inactiveText } }, width
    end,
    workspacePill = function(pill)
        pill.gap = 0
        pill.fill = nil
        pill.border = nil
        pill.borderWidth = nil
        pill.hover = "foreground/0.06"
    end,
    workspaceMetrics = function()
        return { item = t.iconSlotHeight }
    end,
    workspaceGroup = function(_, pills)
        pills.h = t.controlHeight
        pills.pad = t.workspacePad
        pills.gap = t.workspaceGap
        pills.radius = t.controlRadius
        pills.fill = t.controlFill
        return ui.row(pills)
    end,
})
