local Style = require("../lib/style")

function render(ctx)
    return ui.stack{
        w = Style.buttonSize,
        h = Style.buttonSize + 10,
        align = "center",

        ui.stack{
            w = Style.buttonSize,
            h = Style.buttonSize,
            radius = Style.buttonSize / 2,
            align = "center",
            hover = Style.hoverColor,
            cursor = "pointer",
            help = "Spotlight",

            onClick = function()
                omniwm.invokeFlexCommand("Open Spotlight")
            end,

            ui.symbol{
                name = "apple.logo",
                size = 22,
                color = "foreground",
            },
        },
    }
end
