local t = require("../lib/tokens")
local look = require("../lib/look")

local months = { "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December" }
local monthLengths = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 }
local weekdays = { "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" }
local cellWidth, cellHeight, cellGap = 34, 28, 4
local width = #weekdays * cellWidth + (#weekdays - 1) * cellGap
local padding, gap = 12, 8

local function monthLength(year, month)
    local leap = year % 4 == 0 and (year % 100 ~= 0 or year % 400 == 0)
    return if month == 2 and leap then 29 else monthLengths[month]
end

local function monthStart(year, month)
    -- The proleptic Gregorian calendar starts on Monday, 1 January 0001.
    local years = year - 1
    local days = 365 * years + math.floor(years / 4) - math.floor(years / 100) + math.floor(years / 400)
    for index = 1, month - 1 do
        days += monthLength(year, index)
    end
    return days % 7
end

local function monthGrid(year, month, today)
    local first, last = monthStart(year, month), monthLength(year, month)
    local currentMonth = year == today.year and month == today.month
    local columns = { w = width, gap = cellGap }
    for _, weekday in weekdays do
        columns[#columns + 1] = ui.stack{ w = cellWidth, h = 20,
            look.text{ text = weekday, size = 11, color = "secondaryForeground", weight = "medium" } }
    end
    local grid = { w = width, gap = cellGap, ui.row(columns) }
    local weeks = math.ceil((first + last) / #weekdays)
    for week = 0, weeks - 1 do
        local row = { w = width, gap = cellGap }
        for column = 1, #weekdays do
            local day = week * #weekdays + column - first
            if day < 1 or day > last then
                row[#row + 1] = ui.box{ w = cellWidth, h = cellHeight }
            else
                local isToday = currentMonth and day == today.day
                row[#row + 1] = ui.stack{ w = cellWidth, h = cellHeight, radius = t.controlRadius,
                    fill = if isToday then t.activeFill else nil,
                    look.text{ text = tostring(day), size = t.textSize,
                        color = if isToday then t.activeText else t.controlForeground,
                        weight = if isToday then "semibold" else "medium" } }
            end
        end
        grid[#grid + 1] = ui.row(row)
    end
    return ui.column(grid)
end

local function showMonth(ctx, monthIndex)
    ctx.state.month = math.clamp(monthIndex, 12, 9999 * 12 + 11)
end

function render(ctx)
    -- Use the native minute update while keeping the profile's fixed clock format.
    local _ = ctx.data.clock
    return ui.row{ gap = 0,
        ui.box{ w = t.edgeSpacer, h = 1 },
        ui.row{ key = "clock", h = t.controlHeight, pad = 9, radius = t.controlRadius, fill = t.controlFill,
            help = "Toggle calendar", onClick = ui.popout,
            look.text{ text = os.date("%H:%M  •  %d/%m/%y"), size = t.textSize,
                weight = "medium", color = t.controlForeground } },
    }
end

function popout(ctx)
    local _ = ctx.data.date
    local now = os.time()
    local today = os.date("*t", now)
    local current = today.year * 12 + today.month - 1
    local index = ctx.state.month or current
    local year, month = math.floor(index / 12), index % 12 + 1
    local fullDate = string.format("%s, %d %s %d", os.date("%A", now), today.day, months[today.month], today.year)

    local header = ui.row{ w = width, gap = cellGap,
        ui.column{ gap = 3, grow = 1, center = false,
            look.text{ text = string.format("%s %d", months[month], year), size = 15, weight = "semibold" },
            look.text{ text = fullDate, size = 11, color = "secondaryForeground" } },
        look.button("chevron.left", function(context) showMonth(context, index - 1) end,
            { key = "previous-month", w = 30, h = 30, radius = t.controlRadius, fill = t.controlFill, help = "Previous month" }),
        look.button("chevron.right", function(context) showMonth(context, index + 1) end,
            { key = "next-month", w = 30, h = 30, radius = t.controlRadius, fill = t.controlFill, help = "Next month" }),
    }
    local footer = ui.row{ w = width, gap = gap,
        ui.row{ key = "today", h = 30, pad = 8, radius = t.controlRadius, fill = t.controlFill,
            hover = look.hover, onClick = function(context) context.state.month = nil end,
            look.text{ text = "Today", size = t.textSize, weight = "medium" } },
        ui.box{ grow = 1 },
        ui.row{ key = "open-calendar", h = 30, pad = 8, gap = 6, radius = t.controlRadius, fill = t.controlFill,
            hover = look.hover, help = "Open macOS Calendar",
            onClick = function()
                omniwm.run("calendar open")
                omniwm.run("shell toggle clock")
            end,
            look.glyph{ name = "calendar", size = 14 },
            look.text{ text = "Calendar", size = t.textSize, weight = "medium" } },
    }
    -- 0.9.6 clamps the native popout to 8 pt from the display's visible edge.
    -- The clear gutter aligns the painted panel with the clock's 32 pt inset.
    return ui.row{ material = "clear", gap = 0,
        ui.box{ w = t.edgeInset - 8, h = 1 },
        ui.column{ key = "month-calendar", w = width + 2 * padding, pad = padding, gap = gap,
            center = false, radius = t.controlRadius, fill = "background",
            header, monthGrid(year, month, today), footer },
    }
end
