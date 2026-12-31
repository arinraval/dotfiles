local icons = require("./icons")

local function Icon(name, size, color)
    local icon = assert(icons[name], "Unknown icon: " .. name)
    size = size or 24

    local elements = {
        w = size,
        h = size,
    }

    for _, path in ipairs(icon.paths) do
        table.insert(elements, ui.path{
            d = path.d,
            viewBox = icon.viewBox,
            w = size,
            h = size,
            fill = color or path.fill,
            evenOdd = path.evenOdd,
        })
    end

    return ui.stack(elements)
end

return Icon
