-- Shared dimensions and semantic colours for the user-owned bar.
local edgeInset = 32

return {
    barHeight = 30,
    edgeInset = edgeInset,
    edgeSpacer = edgeInset - 4, -- The full-width bar adds a 4-point lane inset.
    controlTopInset = 16,
    controlHeight = 24,
    controlRadius = 10,
    controlFill = "#374145", -- Everforest Dark Hard BG2.
    controlForeground = "foreground",
    textSize = 13,
    iconSize = 16,
    iconTarget = 26,
    iconSlotHeight = 20,
    statusGap = 2,
    statusPad = 2,
    workspaceMarkerHeight = 18,
    workspaceMarkerActiveWidth = 34,
    workspaceMarkerInactiveWidth = 18,
    workspaceGap = 2,
    workspacePad = 2,
    activeFill = "accent",
    activeText = "accentForeground",
    inactiveText = "foreground",
}
