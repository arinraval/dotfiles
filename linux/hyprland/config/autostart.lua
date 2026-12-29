-- Autostart programs hyprland will use
local wallpalocal
pipe = io.popen("xdg-user-dir PICTURES")
local pictures = pipe:read("*l")
pipe:close()

local wallpaper = pictures .. "/wallpaper.png"
hl.on("hyprland.start", function()
	hl.exec_cmd("qs")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("sh -c 'sleep 2 && snappy-switcher --daemon >/dev/null 2>&1'")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)
