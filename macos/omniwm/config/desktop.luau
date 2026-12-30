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
    enabled = true,
    pillStyle = false,
    showAllMonitors = false,
    showAppNames = false,
    showIcon = true,
    showLayout = false,
    showStateBadges = true,
    showWorkspaceName = false,
    useWorkspaceId = false,
  },

  statusMenu = {
    hiddenControls = {},
    hiddenMenuItems = {},
    showControlHelp = true,
    showControls = true,
    showMenuItems = true,
  },
  workspaceBar = {
    autoHide = false,
    autoHideHideDelayMilliseconds = 0,
    autoHideRevealDelayMilliseconds = 0,
    backgroundOpacity = 0.1,
    deduplicateAppIcons = false,
    edgeReveal = true,
    enabled = true,
    excludedBundleIDs = {},
    fullWidth = false,
    fullWidthIgnoresDock = false,
    fullWidthNotchMode = "rightOfNotch",
    height = 24,
    hideEmptyWorkspaces = false,
    hideInNativeFullscreen = false,
    hoverPreviewsEnabled = true,
    iconOverrides = {},
    notchActiveZoneWidth = 180,
    notchMode = "moveBelowMenuBar",
    notificationBadgeRefreshIntervalSeconds = 5,
    notificationBadges = "off",
    position = "overlappingMenuBar",
    reserveLayoutSpace = false,
    revealHoldMilliseconds = 200,
    revealModifier = "off",
    showAccentHighlights = true,
    showFloatingWindows = false,
    showItemBackgrounds = true,
    showLabels = true,
    solidBlackBackground = false,
    systemStatsButton = false,
    transparentBackground = false,
    windowLevel = "popup",
    xOffset = 0,
    yOffset = 0,
  },
}

return settings
