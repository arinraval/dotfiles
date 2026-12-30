--!strict

local mainMod: string = "Option"

-- Kitty
omniwm.keymap.set(`{mainMod}+Q`, function()
    omniwm.launch({ "/usr/bin/open", "-na", "kitty" })
end)

-- xplr
omniwm.keymap.set(`{mainMod}+E`, function()
    omniwm.launch({
        "/usr/bin/open", "-na", "kitty",
        "--args", "/bin/zsh", "-lc", "exec xplr",
    })
end)
