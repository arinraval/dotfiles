-- appearance.luau
-- Edit how you want your window manager to look.

--!strict

local settings: OmniWMSettings = {
    appearance = {
        tabRailAppIcons = true,   -- Add app icons on top
        tabRailMode = "reserved", -- Reserves space for the tab rails
        tabRailPosition = "top",  -- Positions tab rails to the top
    },

    -- FOCUS BORDERS
    borders = {
        enabled = true,      -- Set to false to disable focus borders
        aboveWindows = true, -- Draws the focus indicator above the window

        color = {
        -- Change to what you prefer
        alpha = 1,
        red = 0.085,
        green = 1,
        blue = 0.98,
        },

        inactiveWindowDimming = {
        enabled = false,    -- Set to true to enable inactive window dimming
        direction = "dark", -- Make dimming "darker" or "lighter"
        },

        width = 2, -- Thickness of focus border
    },
    
    -- WINDOW GAPS
    gaps = {
        fullscreenUsesOuterGaps = false, -- Ignore outer gaps in fullscreen
        -- Set outer gap size
        outer = {
        bottom = 12,
        left   = 12,
        right  = 12,
        top    = 12,
        },
        size = 6,
    },
    
    -- WORKSPACE MANAGER
    overview = {
        enabled               = true,  -- Enable overview mode
        invertScrollDirection = false, -- Reverse scrolling direction
        matchFocusBorder      = true,  -- Match the active window border
        mouseScrollSpeed      = 1,     -- Scroll speed multiplier

        backdrop = {
        alpha = 0.6, -- Overview baclground opacity
        red   = 0.05,
        green = 0.05,
        blue  = 0.08,
        },
        windowBorders = {
        -- Border of the window under the cursor
        hovered = {
            red   = 0.35,
            green = 0.65,
            blue  = 1,
            alpha = 1,
        },

        -- Border of inactive windows
        normal = {
            red   = 0.35,
            green = 0.35,
            blue  = 0.40,
            alpha = 0.5,
        },

        -- Border of the selected window
        selected = {
            red   = 0.085,
            green = 1,
            blue  = 0.98,
            alpha = 1,
        },
        },
    zoom = 1,
    },
}

return settings
