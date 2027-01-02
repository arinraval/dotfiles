local Style = require("../lib/style")

function render(ctx)
    return ui.stack{
        w = Style.buttonSize,
        h = Style.separatorSpacing,
        align = "center",

        ui.box{
            w = Style.separatorWidth,
            h = Style.separatorHeight,
            fill = Style.separatorColor,
        },
    }
end
