-- One shared bar surface, with the bundled Wi-Fi and audio controls inside.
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
    network.help = wifiState.help or omniwm.l10n("Wi-Fi")

    local sound = look.volumeBar(ctx, audio.state(ctx))
    sound.onPress = selectPanel("volume")
    sound.onClick = ui.popout
    sound.onScroll = audio.scroll
    sound.help = omniwm.l10n("Volume")

    return ui.row{ gap = 0,
        ui.row{ h = t.controlHeight, pad = t.statusPad, gap = t.statusGap,
            radius = t.controlRadius, fill = t.controlFill, network, sound },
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
