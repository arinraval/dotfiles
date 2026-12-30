-- tools.luau

--!strict

local settings: OmniWMSettings = {
    -- Clipboard manager
    clipboard = {
        historyEnabled = false,             -- Enable clipboard history
        ignoredTypes = {},                  -- Exclude specified clipboard types
        maxItems = 200,                     -- Maximum unpinned entries
        maxItemBytes = 8 * 1024 * 1024,      -- 8 MiB per entry
        maxTotalBytes = 64 * 1024 * 1024,    -- 64 MiB total history
    },

    -- Command palette
    commandPalette = {
        unifiedSearch = true,  -- Search multiple categories simultaneously
        openExpanded = false,  -- Show results immediately on opening
        disabledModes = {},    -- Disable unwanted search modes

        searchedModes = {
            "windows",
            "applications",
            "commands",
            "files",
        },
    },

    -- Application and command launcher
    launcher = {
        appFolders = {},      -- Additional application directories
        cliFolders = {},      -- Additional executable directories
        entries = {},         -- Custom launcher entries
        shell = "zsh",        -- Default command shell
        shellExecutable = "", -- Optional custom shell executable
        terminal = "kitty",   -- Default terminal emulator
    },

    -- Quake terminal
    quakeTerminal = {
        enabled = true,
        provider = "kitty", -- "ghostty", "kitty" or "foot"

        -- Ghostty settings
        animationDuration = 0.2,
        autoHide = false,
        backgroundBlurRadius = 0,
        backgroundEffect = "standardBlur",
        heightPercent = 50,
        widthPercent = 50,
        monitorMode = "focusedWindow",
        opacity = 1,
        position = "center",

        -- Kitty-specific overrides
        kitty = {
            autoHide = false,
            opacity = 0.85,

            placement = {
                position = "center",
                widthPercent = 80,
                heightPercent = 60,
            },
        },
    },

    -- Window switcher
    windowSwitcher = {
        enabled = true,
        commandTab = "disabled",       -- Preserve native macOS app switching
        optionTab = "allWorkspaces",   -- Switch windows across workspaces
        order = "lastUsed",            -- Sort by most recently focused
        scope = "allWorkspaces",        -- Remembered window selection scope
        showFooter = true,             -- Display scope and window count
    },
}

return settings
