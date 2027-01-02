-- OmniShell configuration

return {
  profile = "src", -- Active shell profile

  profiles = {
    src = {
      theme = "mocha", -- Active colour palette

      -- Taskbar appearance
      workspaceBar = {
        position = "left",             -- Screen edge
        height = 50,                   -- Bar thickness
        backgroundOpacity = 1.0,       -- Overall background opacity
        transparentBackground = false, -- Allow shader rendering
        barFill = "surface/0",         -- Disable native fill
        barBorder = "border/0",        -- Disable native border
      },

      -- Custom Metal background
      barShader = {
        source = "bar.metal", -- Pill geometry and appearance
        fps = 0,              -- Static shader
      },

      -- Widget placement
      leading = {
        "launcher",
        "separator",
      },
      center = {},
      trailing = {},
    },
  },
}
