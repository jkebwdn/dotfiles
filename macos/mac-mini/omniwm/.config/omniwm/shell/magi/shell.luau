-- User-owned profile; Control Centre draws no bar content of its own.
return {
    theme = "everforest-hard",
    leading = { "clock" },
    center = { "workspaces" },
    trailing = { "control-centre", "status" },
    widgets = {
        workspaces = { indicator = "numbers", compact = true, occupiedBackground = false },
    },
    workspaceBar = {
        position = "overlappingMenuBar",
        fullWidth = true,
        reserveLayoutSpace = false,
        transparentBackground = true,
        showItemBackgrounds = false,
        showAccentHighlights = true,
        showLabels = true,
        systemStatsButton = false,
    },
}
