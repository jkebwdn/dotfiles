local bar = require("./magi/lib/tokens")

return {
    profile = "magi",
    profiles = {
        magi = {
            workspaceBar = {
                height = bar.barHeight,
                -- OmniWM centres the controls in the bar and uses positive Y upwards.
                yOffset = (bar.barHeight - bar.controlHeight) / 2 - bar.controlTopInset,
            },
        },
    },
}
