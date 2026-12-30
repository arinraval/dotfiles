--!strict

local settings: OmniWMSettings = {
    dwindle = {
        defaultSplitRatio = 1,
        moveToRootStable = true,
        resizeStepPercent = 5,
        singleWindowFit = "fill",
        smartSplit = false,
        splitWidthMultiplier = 1,
        useGlobalGaps = true,
    },
    niri = {
        allowOverscroll = false,
        alwaysCenterSingleColumn = false,
        centerFocusedColumn = "never",
        containerPrimarySpanPresets = {
            0.3333333333333333,
            0.5,
            0.6666666666666666,
        },
        defaultContainerPrimarySpan = 0.5,
        edgeGaps = true,
        edgePeekPercent = 0,
        fitToVisibleContainerCount = false,
        infiniteLoop = false,
        keepExistingWindowWidth = false,
        keepSizeOnUnstack = false,
        keepSizesOnDisplayMove = false,
        keepSizesOnSettingsChange = false,
        keepStripEndsOnScreen = false,
        moveWindowStacksIntoColumn = true,
        overscrollVisibleStripPercent = 5,
        resizeStepPercent = 5,
        showSharedEdgePreviews = false,
        shrinkToFit = false,
        singleWindowFit = "fill",
        visibleContainerCount = 2,
    },
}

return settings
