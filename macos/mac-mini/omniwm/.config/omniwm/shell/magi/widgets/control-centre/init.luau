local t = require("../lib/tokens")
local wifi = require("../lib/wifi")
local bluetooth = require("../lib/bluetooth")
local audio = require("../lib/audio")
local media = require("../lib/media")

local width, padding, gap = 340, 12, 8
local tileWidth = (width - gap) / 2

local function symbol(name, color)
    return ui.symbol{ name = name, size = t.iconSize, weight = "medium", color = color or t.controlForeground }
end

local function button(key, name, help, action)
    return ui.stack{ key = key, w = 32, h = 32, radius = t.controlRadius, fill = t.controlFill,
        hover = "foreground/0.10", help = help, onClick = action, symbol(name) }
end

local function profile(ctx)
    local user = ctx.data.user
    local hour = tonumber(os.date("%H")) or 0
    local greeting = if hour < 12 then "Good morning" elseif hour < 18 then "Good afternoon" else "Good evening"
    local size = 42
    local picture = if user and user.avatar
        then ui.image{ image = user.avatar, w = size, h = size, radius = t.controlRadius }
        else ui.stack{ w = size, h = size, radius = t.controlRadius, fill = t.controlFill, symbol("person.crop.circle") }
    return ui.row{ w = width, gap = gap, picture,
        ui.column{ gap = 3, grow = 1, center = false,
            ui.text{ text = greeting, size = 15, weight = "semibold" },
            user and ui.text{ text = user.name, size = t.textSize, lines = 1, color = "secondaryForeground" } or nil },
        button("system-settings", "gearshape", "System Settings", function()
            omniwm.open("x-apple.systempreferences:")
        end),
    }
end

local function networkTile(key, name, summary, glyph, connected)
    return ui.row{ key = key, w = tileWidth, h = 52, pad = gap, gap = gap, radius = t.controlRadius,
        fill = t.controlFill, hover = "foreground/0.10", help = name .. " controls",
        onClick = function(ctx) ctx.state.section = key end,
        ui.stack{ w = 30, h = 30, radius = t.controlRadius, fill = if connected then t.activeFill else "surface", glyph },
        ui.column{ gap = 2, grow = 1, center = false,
            ui.text{ text = name, size = t.textSize, weight = "semibold" },
            ui.text{ text = summary, size = 11, lines = 1, color = "secondaryForeground" } },
    }
end

local function networkTiles(ctx)
    local network = wifi.state(ctx)
    local wireless = network ~= nil and network.connected
    local networkLabel = if not network or not network.available then "Unavailable"
        elseif wireless then network.ssid or "Connected"
        elseif not network.power then "Off" else "Not connected"
    local devices = bluetooth.state(ctx)
    local paired = devices ~= nil and devices.granted and devices.power and devices.connected > 0
    local deviceLabel = if not devices then "Unavailable"
        elseif not devices.granted then "Access required"
        elseif not devices.power then "Off"
        elseif paired then tostring(devices.connected) .. " connected" else "On"
    return ui.row{ gap = gap,
        networkTile("wifi", "Wi-Fi", networkLabel,
            symbol(if wireless then "wifi" else "wifi.slash", if wireless then t.activeText else nil), wireless),
        networkTile("bluetooth", "Bluetooth", deviceLabel,
            bluetooth.rune(t.iconSize, if paired then t.activeText else t.controlForeground), paired),
    }
end

local function wifiDetails(ctx)
    local m = wifi.model(ctx)
    if not m then
        return ui.column{ w = width, gap = gap,
            ui.text{ text = "Wi-Fi unavailable", color = "secondaryForeground" },
            button("wifi-settings", "gearshape", "Wi-Fi Settings", wifi.settings) }
    end
    local sections, joining = wifi.networkSections(ctx, width)
    if joining then
        m.name, m.level, m.details, m.connected = joining.ssid, -1, {}, true
        m.connectionStatus = "Joining…"
    end
    return wifi.content(ctx, width, m, sections)
end

local function bluetoothDetails(ctx)
    local m = bluetooth.model(ctx)
    local rows = { w = width, gap = gap, center = false }
    if m and m.granted and m.power then
        local devices = { w = width, gap = 4, center = false }
        for _, device in m.devices do
            -- The host accepts device connection commands only from direct mouse clicks.
            local action = if device.connected then "bluetooth disconnect " else "bluetooth connect "
            devices[#devices + 1] = ui.row{ key = device.id, w = width, h = 36, pad = gap, gap = gap,
                radius = t.controlRadius, fill = t.controlFill, hover = "foreground/0.10",
                help = if device.connected then "Disconnect device" else "Connect device",
                onClick = action .. device.id,
                symbol(device.symbol, if device.connected then t.activeFill else nil),
                ui.text{ text = device.name, size = t.textSize, lines = 1, grow = 1 },
                ui.text{ text = device.batteryText or device.status, size = 11, color = "secondaryForeground" },
            }
        end
        if #m.devices > 4 then
            devices.h, devices.scroll = 156, true
        end
        rows[#rows + 1] = if #m.devices > 0 then ui.column(devices)
            else ui.text{ text = "No paired devices", color = "secondaryForeground" }
    else
        local status = if not m then "Bluetooth unavailable" elseif not m.granted then "Access required" else "Bluetooth is off"
        rows[#rows + 1] = ui.text{ text = status, color = "secondaryForeground" }
    end
    if m then
        for _, action in m.actions do
            rows[#rows + 1] = ui.row{ key = action.command, w = width, pad = gap, gap = gap, radius = t.controlRadius,
                fill = t.controlFill, hover = "foreground/0.10", onClick = action.command, symbol(action.symbol),
                ui.text{ text = action.text, size = t.textSize, lines = 2, grow = 1 } }
        end
    else
        rows[#rows + 1] = button("bluetooth-settings", "gearshape", "Bluetooth Settings", "bluetooth settings")
    end
    return ui.column(rows)
end

function render()
    -- Keep a transparent bar anchor so the keyboard popout clears the bar.
    return ui.box{ w = 1, h = t.controlHeight }
end

function popout(ctx)
    local panel = { key = "control-centre", w = width + 2 * padding, pad = padding, gap = gap,
        center = false, radius = t.controlRadius, fill = "background" }
    local section = ctx.state.section
    if section == "wifi" or section == "bluetooth" then
        panel[#panel + 1] = ui.row{ w = width, gap = gap,
            button("back", "chevron.left", "Back to Control Centre", function(current) current.state.section = nil end),
            ui.text{ text = if section == "wifi" then "Control Centre" else "Bluetooth", size = 15, weight = "semibold" } }
        panel[#panel + 1] = if section == "wifi" then wifiDetails(ctx) else bluetoothDetails(ctx)
    else
        panel[#panel + 1] = profile(ctx)
        panel[#panel + 1] = networkTiles(ctx)
        panel[#panel + 1] = audio.level(ctx, width)
        panel[#panel + 1] = media.content(ctx, true, width)
    end
    return ui.column(panel)
end
