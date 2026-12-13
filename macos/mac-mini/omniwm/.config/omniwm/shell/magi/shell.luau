-- User-owned profile; the status group reuses bundled Wi-Fi and audio content.
return {
    theme = "everforest-hard",
    leading = { "clock" },
    center = { "workspaces" },
    trailing = { "status" },
    widgets = {
        workspaces = { indicator = "numbers", compact = true, occupiedBackground = false },
    },
    workspaceBar = {
        position = "overlappingMenuBar",
        height = 30,
        fullWidth = true,
        reserveLayoutSpace = false,
        transparentBackground = true,
        showItemBackgrounds = false,
        showAccentHighlights = true,
        showLabels = true,
        systemStatsButton = false,
    },
}
