function render(ctx)
    return ui.stack{
        w = 32,
        h = 42,
        align = "center",

        ui.stack{
            w = 32,
            h = 32,
            radius = 16,
            align = "center",
            hover = "#FFFFFF33",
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
