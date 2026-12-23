-- Keep the accepted Command/arrow workflow on OmniWM's Dwindle layout.
local wm = omniwm

for _, direction in ipairs({ "left", "down", "up", "right" }) do
    local arrow = string.upper(string.sub(direction, 1, 1)) .. string.sub(direction, 2) .. " Arrow"
    wm.keymap.set("Command+" .. arrow, wm.cmd.focus(direction))
    wm.keymap.set("Command+Shift+" .. arrow, wm.cmd.moveColumn(direction))
    wm.keymap.set("Command+Control+" .. arrow, wm.cmd.resizeDirection(direction))
end

for index = 1, 4 do
    local target = index
    wm.keymap.set("Command+" .. target, wm.cmd.switchWorkspace(target))
    wm.keymap.set("Command+Shift+" .. target, wm.cmd.moveToWorkspace(target))
    wm.keymap.set("Command+Control+" .. target, function()
        wm.dispatch(wm.cmd.moveToWorkspace(target))
        wm.dispatch(wm.cmd.switchWorkspace(target))
    end)
end

wm.keymap.set("Command+Return", wm.act.openApp("com.mitchellh.ghostty"))
wm.keymap.set("Command+Option+M", wm.cmd.openMenuAnywhere())
wm.keymap.set("Command+Control+M", function()
    wm.dispatch("shell", "toggle", "control-centre")
end, { label = "Toggle Control Centre" })
wm.keymap.set("Command+Shift+F", wm.cmd.toggleFocusedWindowFloating())
wm.keymap.set("Command+Shift+B", wm.cmd.balanceSizes())
wm.keymap.set("Command+Option+F", wm.cmd.toggleNativeFullscreen())
wm.keymap.set("Command+Option+V", wm.cmd.toggleFocusedWindowFloating())

local function rotateDwindle(ctx)
    local tree = ctx.dwindle
    if not tree then return end
    local nodes = {}
    for index, node in ipairs(tree.nodes) do
        if node.kind == "split" then
            local turned = "horizontal"
            if node.orientation == "horizontal" then turned = "vertical" end
            nodes[index] = { kind = "split", orientation = turned, ratio = node.ratio }
        else
            nodes[index] = node
        end
    end
    wm.dispatch("dwindle", "replace", {
        workspaceId = tree.workspaceId,
        revision = tree.revision,
        preselect = tree.preselect,
        nodes = nodes,
    })
end

wm.keymap.set("Command+Shift+R", rotateDwindle, { reads = { "dwindle" } })
wm.keymap.set("Command+Option+T", rotateDwindle, { reads = { "dwindle" } })
