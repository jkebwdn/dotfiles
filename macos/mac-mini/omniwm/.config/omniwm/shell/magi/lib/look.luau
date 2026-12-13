-- User-owned look hooks; bundled widgets keep their actions and state updates.
local t = require("./tokens")

return require("./skin")({
    base = t.barHeight,
    size = { text = t.textSize, barSymbol = t.iconSize },
    clockBar = function(_, _)
        return ui.row{
            ui.box{ w = t.edgeInset, h = 1 },
            ui.row{ h = t.controlHeight, pad = 9, radius = t.controlRadius, fill = t.clockFill,
                ui.text{ text = os.date("%H:%M  •  %d/%m/%y"), size = t.textSize,
                    weight = "medium", color = "foreground" } },
        }
    end,
    wifiBar = function(_, state)
        local name = "wifi"
        if state.wired then
            name = "network"
        elseif not state.power or not state.connected then
            name = "wifi.slash"
        end
        local tint = "mutedForeground"
        if state.wired or state.connected then tint = "blue" end
        return ui.stack{ w = t.iconTarget, h = t.iconSlotHeight,
            radius = t.controlRadius, hover = "foreground/0.08",
            ui.symbol{ name = name, size = t.iconSize, weight = "medium", color = tint } }
    end,
    volumeBar = function(_, state)
        local tint = "blue"
        if state.muted then tint = "mutedForeground" end
        return ui.stack{ w = t.iconTarget, h = t.iconSlotHeight,
            radius = t.controlRadius, hover = "foreground/0.08",
            ui.symbol{ name = state.symbol or "speaker.slash", size = t.iconSize,
                weight = "medium", color = tint } }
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
        pills.h = t.workspaceHeight
        pills.pad = t.workspacePad
        pills.gap = t.workspaceGap
        pills.radius = t.workspaceRadius
        pills.fill = t.workspaceFill
        return ui.row(pills)
    end,
})
