-- Mac mini · OmniWM pilot. Keep native Spaces to one normal desktop when practical.
local bar = require("./shell/magi/lib/tokens")

return {
    general = {
        defaultLayoutType = "dwindle",
        ipcEnabled = true,
        animationsEnabled = true,
        animationSpeed = 1.0,
    },
    gaps = {
        size = 16,
        fullscreenUsesOuterGaps = true,
        outer = {
            left = bar.edgeInset,
            right = bar.edgeInset,
            top = bar.controlTopInset + bar.controlHeight + bar.edgeInset,
            bottom = bar.edgeInset,
        },
    },
    borders = {
        enabled = true,
        aboveWindows = true,
        width = 2,
        color = { red = 0.655, green = 0.753, blue = 0.502, alpha = 1 },
        darkColor = { red = 0.655, green = 0.753, blue = 0.502, alpha = 1 },
    },
    workspaces = {
        { id = "2754F6B2-A650-42CB-8892-9F797D6EA796", name = "1", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "6A530D40-6F09-4CC9-9E75-F4233940B192", name = "2", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "02906EDF-A6E2-4ED1-A498-52D61A3E612B", name = "3", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "C294D8C1-B4F4-41F5-8AEF-BF034F61FDE2", name = "4", layoutType = "dwindle", monitorAssignment = { type = "main" } },
    },
    workspaceBar = {
        enabled = true,
        position = "overlappingMenuBar",
        height = bar.barHeight,
        fullWidth = true,
        reserveLayoutSpace = false,
        transparentBackground = true,
        showItemBackgrounds = false,
        showAccentHighlights = true,
        showLabels = true,
        systemStatsButton = false,
        hideInNativeFullscreen = true,
    },
    island = { enabled = false },
    hiddenBar = { enabled = false },
    appTheming = {
        ghostty = { enabled = false },
        kitty = { enabled = false },
        neovim = { enabled = false },
    },
}
