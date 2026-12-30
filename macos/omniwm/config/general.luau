-- general.luau

--!strict

local settings: OmniWMSettings = {
    general = {
        -- Layout
        defaultLayoutType = "dwindle",       -- "dwindle" or "niri"
        tileSettingsWindow = false,          -- Tile OmniWM's settings window

        -- Animations
        animationsEnabled = true,               -- Animate layout changes
        animationSpeed = 1,                     -- Animation speed multiplier
        focusBorderFadeIn = false,              -- Fade in the focus border
        focusBorderFadeInDuration = 0.12,       -- Fade duration in seconds
        slideWorkspaceSwitches = true,          -- Animate workspace transitions
        workspaceSlideDirection = "horizontal", -- "swipe", "horizontal", "vertical"

        -- Keyboard
        hotkeysEnabled = true, 

        -- Uncomment to customise Hyper
        -- hyperKeyModifiers = "Control+Option+Shift+Command",   -- Change to the keys you want for Hyper
        -- systemHyperTrigger = "Caps Lock",                     -- Physical key acting as Hyper

        -- Workspace behaviour
        workspaceAutoBackAndForth = false,   -- Repeated shortcut returns to previous workspace
        workspaceSwitchWrapAround = true,   -- Cycle through workspaces
        restoreReopenedAppWindows = false,  -- Restore previous workspace and Niri column width

        -- System
        preventSleepEnabled = false,        -- Prevent idle display sleep
        updateChecksEnabled = true,         -- Automatically check for updates
        ipcEnabled = true,                 -- Enable omniwmctl communication
        externalClaimsEnabled = false,     -- Allow external tools to claim windows and displays

        -- Secure Input
        pausePalettePasteDuringSecureInput = true,
        showSecureInputExplanation = true,
    },

    shellPermissions = {
        links = {},     -- Link-opening permissions
        programs = {},  -- External program execution permissions
        widgets = {},   -- Widget network permissions

        services = {
            lyrics = true,  -- Allow online lyrics retrieval
            weather = true, -- Allow online weather retrieval
        },
    },
}

return settings
