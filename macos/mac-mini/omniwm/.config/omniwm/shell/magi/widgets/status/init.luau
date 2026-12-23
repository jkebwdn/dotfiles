-- One shared bar surface with independent Wi-Fi, audio and Control Centre popouts.
local t = require("../lib/tokens")
local look = require("../lib/look")
local wifi = require("../lib/wifi")
local audio = require("../lib/audio")

local function selectPanel(name)
    return function(ctx, event)
        if event.phase == "down" then
            ctx.state.panel = name
        end
    end
end

function render(ctx)
    local wifiState = wifi.state(ctx) or { power = false, connected = false }
    local network = look.wifiBar(ctx, wifiState)
    network.onPress = selectPanel("wifi")
    network.onClick = ui.popout
    network.help = wifiState.help or "Wi-Fi"

    local sound = look.volumeBar(ctx, audio.state(ctx))
    sound.onPress = selectPanel("volume")
    sound.onClick = ui.popout
    sound.onScroll = audio.scroll
    sound.help = "Volume"

    local centre = ui.stack{ key = "control-centre", w = t.iconTarget, h = t.iconSlotHeight,
        radius = t.controlRadius, hover = "foreground/0.08", help = "Control Centre (⌘⌃M)",
        onClick = "shell toggle control-centre",
        ui.symbol{ name = "switch.2", size = t.iconSize, weight = "medium", color = t.controlForeground } }

    return ui.row{ gap = 0,
        ui.row{ h = t.controlHeight, pad = t.statusPad, gap = t.statusGap,
            radius = t.controlRadius, fill = t.controlFill, network, sound, centre },
        ui.box{ w = t.edgeSpacer, h = 1 },
    }
end

function popout(ctx)
    if ctx.state.panel == "wifi" then
        return wifi.popout(ctx)
    end
    local m = audio.model(ctx)
    return look.audioPanel and look.audioPanel(ctx, m)
        or look.panel(ctx, { w = look.width + 28, audio.content(ctx, nil, m) })
end
