function render(ctx)
    local color = "#89b4fa"

    local arcs =
        "M2 8.82a15 15 0 0 1 20 0 " ..
        "M5 12.859a10 10 0 0 1 14 0 " ..
        "M8.5 16.429a5 5 0 0 1 7 0"

    local caps = ""

    for _, point in ipairs({
        {2, 8.82}, {22, 8.82},
        {5, 12.859}, {19, 12.859},
        {8.5, 16.429}, {15.5, 16.429},
        {12, 20},
    }) do
        caps ..= string.format(
            "M%g %g a1 1 0 1 0 2 0 a1 1 0 1 0 -2 0 Z ",
            point[1] - 1, point[2]
        )
    end

    return ui.stack{
        w = 24,
        h = 24,

        ui.path{
            d = arcs,
            viewBox = {0, 0, 24, 24},
            w = 24,
            h = 24,
            border = color,
            borderWidth = 2,
        },

        ui.path{
            d = caps,
            viewBox = {0, 0, 24, 24},
            w = 24,
            h = 24,
            fill = color,
        },
    }
end
