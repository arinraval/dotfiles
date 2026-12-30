-- desktop.luau
-- Change you want your desktop to act and look.

--!strict

local settings: OmniWMSettings = {
    hiddenBar = {
        enabled = true, -- Enables menu bar icon hiding 

        -- Bundle IDs of apps whose menu bar icons are hidden
        hiddenBundleIDs = {},

        -- Hidden apps that open their native menus when clicked
        nativeMenuBundleIDs = {},

        rehideIntervalSeconds = 5, -- Automatically hide revealed icons after 5 seconds
    },

    island = {
        enabled = false, -- enable Dynamic Island around display notch.
    },

    statusBar = {
        enabled = true,            -- Enable the macOS menu bar item
        pillStyle = false,         -- Display the workspace in a coloured pill
        showAllMonitors = false,   -- Show active workspaces on all monitors
        showAppNames = false,      -- Display the focused application's name
        showIcon = true,           -- Display the OmniWM icon
        showLayout = false,        -- Display the current layout (Niri or Dwindle)
        showStateBadges = true,    -- Display window and layout state indicators
        showWorkspaceName = false, -- Display the active workspace name
        useWorkspaceId = false,    -- Use workspace numbers instead of names
    },

    statusMenu = {
        hiddenControls  = {},    -- Individual control buttons to hide
        hiddenMenuItems = {},    -- Individual menu entries to hide
        showControlHelp = true,  -- Display descriptions of controls
        showControls    = false, -- Display the grid of control buttons
        showMenuItems   = true,  -- Display menu entries such as Settings
    },

    workspaceBar = {
        -- General
        enabled = true,
        position = "left",           -- Screen edge
        fullWidth = true,            -- Span the entire usable edge
        fullWidthIgnoresDock = false,
        reserveLayoutSpace = true,   -- Prevent tiled windows overlapping the bar
        hideInNativeFullscreen = true,

        -- Geometry
        height = 40,                 -- Width when positioned vertically
        xOffset = 0,                 -- Horizontal offset
        yOffset = 0,                 -- Vertical offset
        windowLevel = "popup",       -- Stacking level

        -- Appearance
        backgroundOpacity = 0.3,    -- Background opacity (0–1)
        transparentBackground = false,
        solidBlackBackground = false,
        showAccentHighlights = true, -- Highlight focused workspaces and icons
        showItemBackgrounds = true,   -- Backgrounds behind bar items

        -- Workspaces
        hideEmptyWorkspaces = false,
        showLabels = false,          -- Display workspace names
        showFloatingWindows = true,  -- Include floating application windows

        -- Application icons
        deduplicateAppIcons = true,  -- Group repeated application icons
        hoverPreviewsEnabled = true, -- Show window thumbnails on hover
        excludedBundleIDs = {},      -- Applications excluded from the bar
        iconOverrides = {},          -- Custom application icons

        -- Notifications
        notificationBadges = "dot",  -- "off", "dot" or "text"
        notificationBadgeRefreshIntervalSeconds = 5,

        -- Automatic hiding
        autoHide = false,
        edgeReveal = true,           -- Reveal hidden bar at screen edge
        autoHideHideDelayMilliseconds = 0,
        autoHideRevealDelayMilliseconds = 0,
        revealModifier = "off",      -- Modifier used to reveal hidden bar
        revealHoldMilliseconds = 200,

        -- Display notch
        notchMode = "moveBelowMenuBar",
        fullWidthNotchMode = "rightOfNotch",
        notchActiveZoneWidth = 180,

        -- System widgets
        systemStatsButton = false,
    },
}

return settings
