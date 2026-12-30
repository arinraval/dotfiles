-- input.luau

--!strict

local settings: OmniWMSettings = {
    focus = {
        -- Mouse focus
        followsMouse = true,                  -- Focus windows on hover
        followsMouseOnlyFullyVisible = false, -- Restrict Niri hover focus to fully visible windows
        raiseOnMouseFocus = false,            -- Raise windows when hovered
        moveMouseToFocusedWindow = false,      -- Move cursor when focus changes
        clickFocusWithoutScrolling = false,    -- Focus Niri windows without scrolling on click
        lockModifier = "off",                  -- Modifier that prevents focus changes

        -- Monitor navigation
        crossesMonitorAtEdge = true,      -- Allow directional focus across monitors
        moveCrossesMonitorAtEdge = true,  -- Allow directional window movement across monitors
        followsWindowToMonitor = false,   -- Follow windows transferred to another workspace

        -- Niri edge navigation
        edgeNavigationEnabled = true,     -- Navigate columns at screen edges
        edgeNavigationInterval = 1.5,    -- Hover navigation interval in seconds
        parkingEdgeMasksEnabled = true,   -- Hide visible strips of parked windows
    },

    gestures = {
        -- Mouse movement and resizing
        mouseMoveModifier = "option",    -- Option + left drag to move
        mouseResizeModifier = "option",  -- Option + right drag to resize
        dwindleGroupDragAcrossDisplays = "group", -- Move entire group or individual window

        -- Niri scrolling
        scrollEnabled = true,
        fingerCount = 3,
        invertDirection = true,
        scrollModifierKey = "optionShift",
        scrollSensitivity = 5,
        mouseWheelSensitivity = 1,
        trackpadScrollStyle = "snap",    -- "snap" or "momentum"

        -- Workspace gestures
        workspaceSwipeEnabled = false,
        workspaceSwipeFingerCount = 3,
        workspaceSwipeAxis = "horizontal",
        workspaceSwipeEdgeBehavior = "cycle", -- "cycle", "none" or "onePast"
        workspaceSwipeSensitivity = 1,

        -- Overview gestures
        overviewGestureEnabled = false,
        overviewGestureFingerCount = 4,

        -- Window movement gestures
        windowMoveEnabled = false,
        windowMoveFingerCount = 4,
        windowMoveSensitivity = 2,

        -- Window resizing gestures
        windowResizeEnabled = false,
        windowResizeFingerCount = 3,
        windowGestureSensitivity = 1,
    },

    mouseWarp = {
        enabled = true,                   -- Enable cursor warping between monitors
        constrainToArrangement = false,   -- Restrict cursor to custom monitor arrangement
        crossingAlignment = "proportional", -- Preserve relative cursor position
        margin = 1,                       -- Edge margin in pixels
    },
}

return settings
