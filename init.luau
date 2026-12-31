function render(ctx)
    return ui.row{
        gap = 12,
        pad = 8,

        ui.text{ text = "Local" },
        ui.image{ image = "local.svg", w = 24, h = 24 },

        ui.text{ text = "Linked" },
        ui.image{ image = "linked.svg", w = 24, h = 24 },
    }
end
