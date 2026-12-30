-- layouts.luau

--!strict

local settings: OmniWMSettings = {
    -- Binary space partitioning
    dwindle = {
        defaultSplitRatio = 1,    -- Equal split; 1 means 50:50
        moveToRootStable = true,  -- Preserve screen side when moving to root
        resizeStepPercent = 5,    -- Keyboard resize increment in percentage points
        singleWindowFit = "fill", -- Single window fills available space
        smartSplit = false,       -- Choose split direction based on window geometry
        splitWidthMultiplier = 1, -- Bias towards horizontal or vertical splits
        useGlobalGaps = true,     -- Use gaps defined in appearance.luau
    },

    -- Scrollable column tiling
    niri = {
        -- Column sizing
        containerPrimarySpanPresets = {
            1 / 3,
            1 / 2,
            2 / 3,
        },
        defaultContainerPrimarySpan = 0.5, -- Default column occupies half the viewport
        visibleContainerCount = 2,
        fitToVisibleContainerCount = false,
        singleWindowFit = "fill",
        resizeStepPercent = 5,
        shrinkToFit = false,               -- Adjust neighbouring columns to fit

        -- Centering
        centerFocusedColumn = "never",    -- "never", "always" or "onOverflow"
        alwaysCenterSingleColumn = false,
        keepStripEndsOnScreen = false,    -- Avoid empty space beyond strip ends

        -- Scrolling and edges
        infiniteLoop = false,             -- Wrap around the column strip
        allowOverscroll = false,          -- Allow scrolling beyond the strip
        overscrollVisibleStripPercent = 5,
        edgePeekPercent = 0,              -- Reveal part of the next column
        edgeGaps = true,                  -- Include inner gaps at screen edges
        showSharedEdgePreviews = false,

        -- Size preservation
        keepExistingWindowWidth = false,
        keepSizeOnUnstack = false,
        keepSizesOnDisplayMove = false,
        keepSizesOnSettingsChange = false,

        -- Window movement
        moveWindowStacksIntoColumn = true, -- Allow movement into neighbouring stacks
    },
}

return settings
