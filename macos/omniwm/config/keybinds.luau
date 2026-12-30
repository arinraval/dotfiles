-- keybinds.luau

--!strict

 local mainMod: string = "Option" -- Main Modifier key

local settings: OmniWMSettings = {
    -- "Unassigned" disables an action; "Default" restores local built-in bindings.
    -- Hyper expands to the modifier chord in general.luau.
    
       hotkeys = {

        -- Scratchpads
        {
            binding = "Unassigned",
            id = "toggleScratchpad.1", -- Toggle scratchpad 1
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.1", -- Assign focused window to scratchpad 1
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.2", -- Toggle scratchpad 2
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.2", -- Assign focused window to scratchpad 2
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.3", -- Toggle scratchpad 3
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.3", -- Assign focused window to scratchpad 3
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.4", -- Toggle scratchpad 4
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.4", -- Assign focused window to scratchpad 4
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.5", -- Toggle scratchpad 5
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.5", -- Assign focused window to scratchpad 5
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.6", -- Toggle scratchpad 6
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.6", -- Assign focused window to scratchpad 6
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.7", -- Toggle scratchpad 7
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.7", -- Assign focused window to scratchpad 7
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.8", -- Toggle scratchpad 8
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.8", -- Assign focused window to scratchpad 8
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.9", -- Toggle scratchpad 9
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.9", -- Assign focused window to scratchpad 9
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.10", -- Toggle scratchpad 10
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.10", -- Assign focused window to scratchpad 10
        },

        -- Numbered workspaces (IDs start at zero)
        {
            binding = `{mainMod}+1`,
            id = "switchWorkspace.0", -- Switch to workspace 1
        },
        {
            binding = `{mainMod}+Shift+1`,
            id = "moveToWorkspace.0", -- Send focused window to workspace 1
        },
        {
            binding = `{mainMod}+2`,
            id = "switchWorkspace.1", -- Switch to workspace 2
        },
        {
            binding = `{mainMod}+Shift+2`,
            id = "moveToWorkspace.1", -- Send focused window to workspace 2
        },
        {
            binding = `{mainMod}+3`,
            id = "switchWorkspace.2", -- Switch to workspace 3
        },
        {
            binding = `{mainMod}+Shift+3`,
            id = "moveToWorkspace.2", -- Send focused window to workspace 3
        },
        {
            binding = `{mainMod}+4`,
            id = "switchWorkspace.3", -- Switch to workspace 4
        },
        {
            binding = `{mainMod}+Shift+4`,
            id = "moveToWorkspace.3", -- Send focused window to workspace 4
        },
        {
            binding = `{mainMod}+5`,
            id = "switchWorkspace.4", -- Switch to workspace 5
        },
        {
            binding = `{mainMod}+Shift+5`,
            id = "moveToWorkspace.4", -- Send focused window to workspace 5
        },
        {
            binding = `{mainMod}+6`,
            id = "switchWorkspace.5", -- Switch to workspace 6
        },
        {
            binding = `{mainMod}+Shift+6`,
            id = "moveToWorkspace.5", -- Send focused window to workspace 6
        },
        {
            binding = `{mainMod}+7`,
            id = "switchWorkspace.6", -- Switch to workspace 7
        },
        {
            binding = `{mainMod}+Shift+7`,
            id = "moveToWorkspace.6", -- Send focused window to workspace 7
        },
        {
            binding = `{mainMod}+8`,
            id = "switchWorkspace.7", -- Switch to workspace 8
        },
        {
            binding = `{mainMod}+Shift+8`,
            id = "moveToWorkspace.7", -- Send focused window to workspace 8
        },
        {
            binding = `{mainMod}+9`,
            id = "switchWorkspace.8", -- Switch to workspace 9
        },
        {
            binding = `{mainMod}+Shift+9`,
            id = "moveToWorkspace.8", -- Send focused window to workspace 9
        },
        -- Workspace slots (IDs start at one)
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.1", -- Switch to workspace slot 1
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.1", -- Send focused window to workspace slot 1
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.2", -- Switch to workspace slot 2
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.2", -- Send focused window to workspace slot 2
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.3", -- Switch to workspace slot 3
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.3", -- Send focused window to workspace slot 3
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.4", -- Switch to workspace slot 4
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.4", -- Send focused window to workspace slot 4
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.5", -- Switch to workspace slot 5
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.5", -- Send focused window to workspace slot 5
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.6", -- Switch to workspace slot 6
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.6", -- Send focused window to workspace slot 6
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.7", -- Switch to workspace slot 7
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.7", -- Send focused window to workspace slot 7
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.8", -- Switch to workspace slot 8
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.8", -- Send focused window to workspace slot 8
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.9", -- Switch to workspace slot 9
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.9", -- Send focused window to workspace slot 9
        },

        -- Workspace navigation
        {
            binding = `{mainMod}+Grave`,
            id = "workspaceBackAndForth", -- Return to the previously active workspace
        },
        {
            binding = `{mainMod}+Right Arrow`,
            id = "switchWorkspace.next", -- Switch Workspace: next
        },
        {
            binding = `{mainMod}+Left Arrow`,
            id = "switchWorkspace.previous", -- Switch Workspace: previous
        },

        -- Directional window focus
        {
            binding = "Unassigned",
            id = "focus.left", -- Focus: left
        },
        {
            binding = "Unassigned",
            id = "focus.down", -- Focus: down
        },
        {
            binding = "Unassigned",
            id = "focus.up", -- Focus: up
        },
        {
            binding = "Unassigned",
            id = "focus.right", -- Focus: right
        },
        {
            binding = "Unassigned",
            id = "focusPrevious", -- Focus the previously focused window
        },
        {
            binding = "Unassigned",
            id = "focusDownOrLeft", -- Focus down or left, depending on layout
        },
        {
            binding = "Unassigned",
            id = "focusUpOrRight", -- Focus up or right, depending on layout
        },
        {
            binding = "Unassigned",
            id = "focusWindowTop", -- Focus Window Top
        },
        {
            binding = "Unassigned",
            id = "focusWindowBottom", -- Focus Window Bottom
        },
        {
            binding = "Unassigned",
            id = "focusWindowDownOrTop", -- Focus Window Down Or Top
        },
        {
            binding = "Unassigned",
            id = "focusWindowUpOrBottom", -- Focus Window Up Or Bottom
        },
        {
            binding = "Unassigned",
            id = "focusWindowOrWorkspaceDown", -- Focus Window Or Workspace Down
        },
        {
            binding = "Unassigned",
            id = "focusWindowOrWorkspaceUp", -- Focus Window Or Workspace Up
        },

        -- Niri column alignment
        {
            binding = "Unassigned",
            id = "alignColumn.left", -- Align Column: left
        },
        {
            binding = "Unassigned",
            id = "alignColumn.center", -- Align Column: center
        },
        {
            binding = "Unassigned",
            id = "alignColumn.right", -- Align Column: right
        },
        {
            binding = "Unassigned",
            id = "centerVisibleColumns", -- Center Visible Columns
        },

        -- Move windows and columns between workspaces
        {
            binding = `{mainMod}+Shift+Left Arrow`,
            id = "moveWindowToWorkspaceUp", -- Move window to previous workspace
        },
        {
            binding = `{mainMod}+Shift + Right Arrow`,
            id = "moveWindowToWorkspaceDown", -- Move window to next workspace
        },      
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspaceUp", -- Move Column To Workspace Up
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspaceDown", -- Move Column To Workspace Down
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.0", -- Send Niri column to workspace 1
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.1", -- Send Niri column to workspace 2
        },  
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.2", -- Send Niri column to workspace 3
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.3", -- Send Niri column to workspace 4
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.4", -- Send Niri column to workspace 5
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.5", -- Send Niri column to workspace 6
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.6", -- Send Niri column to workspace 7
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.7", -- Send Niri column to workspace 8
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.8", -- Send Niri column to workspace 9
        },

        -- Directional window movement
        {
            binding = `{mainMod}+Shift+H`,
            id = "move.left", -- Move: left
        },
        {
            binding = `{mainMod}+Shift+J`,
            id = "move.down", -- Move: down 
        },
        {
            binding = `{mainMod}+Shift+K`,
            id = "move.up", -- Move: up 
        },
        {
            binding = `{mainMod}+Shift+L`,
            id = "move.right", -- Move: right 
        },
        {
            binding = "Unassigned",
            id = "moveWindowDown", -- Move Window Down
        },
        {
            binding = "Unassigned",
            id = "moveWindowUp", -- Move Window Up
        },
        {
            binding = "Unassigned",
            id = "moveWindowDownOrToWorkspaceDown", -- Move Window Down Or To Workspace Down
        },
        {
            binding = "Unassigned",
            id = "moveWindowUpOrToWorkspaceUp", -- Move Window Up Or To Workspace Up
        },
        {
            binding = "Unassigned",
            id = "consumeWindowIntoColumn", -- Consume Window Into Column
        },
        {
            binding = "Unassigned",
            id = "expelWindowFromColumn", -- Expel Window From Column
        },

        -- Monitor navigation and transfers
        {
            binding = "Unassigned",
            id = "focusMonitorNext", -- Focus Monitor Next
        },
        {
            binding = "Unassigned",
            id = "focusMonitorPrevious", -- Focus Monitor Previous
        },
        {
            binding = "Unassigned",
            id = "focusMonitorLast", -- Focus Monitor Last
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.left", -- Move Workspace To Monitor: left
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.right", -- Move Workspace To Monitor: right
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.up", -- Move Workspace To Monitor: up
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.down", -- Move Workspace To Monitor: down
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.left", -- Move Window To Monitor: left
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.right", -- Move Window To Monitor: right
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.up", -- Move Window To Monitor: up
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.down", -- Move Window To Monitor: down
        },

        -- Fullscreen modes
        {
            binding = `{mainMod}+Shift+F`,
            id = "toggleFullscreen", -- Toggle layout fullscreen
        },
        {
            binding = `{mainMod}+F`,
            id = "toggleNativeFullscreen", -- Toggle native macOS fullscreen
        },

        -- Niri column movement and tabbing
        {
            binding = "Unassigned",
            id = "moveColumn.left", -- Move Column: left 
        },
        {
            binding = "Unassigned",
            id = "moveColumn.right", -- Move Column: right 
        },
        {
            binding = "Unassigned",
            id = "moveColumn.up", -- Move Column: up
        },
        {
            binding = "Unassigned",
            id = "moveColumn.down", -- Move Column: down
        },
        {
            binding = "Unassigned",
            id = "moveColumnToFirst", -- Move Column To First 
        },
        {
            binding = "Unassigned",
            id = "moveColumnToLast", -- Move Column To Last 
        },
        {
            binding = "Unassigned",
            id = "toggleColumnTabbed", -- Toggle tabbed presentation
        },

        -- Niri column and window selection
        {
            binding = "Unassigned",
            id = "focusColumnFirst", -- Focus Column First
        },
        {
            binding = "Unassigned",
            id = "focusColumnLast", -- Focus Column Last
        },
        {
            binding = "Unassigned",
            id = "focusColumn.0", -- Focus Niri column 1
        },
        {
            binding = "Unassigned",
            id = "focusColumn.1", -- Focus Niri column 2
        },
        {
            binding = "Unassigned",
            id = "focusColumn.2", -- Focus Niri column 3
        },
        {
            binding = "Unassigned",
            id = "focusColumn.3", -- Focus Niri column 4
        },
        {
            binding = "Unassigned",
            id = "focusColumn.4", -- Focus Niri column 5
        },
        {
            binding = "Unassigned",
            id = "focusColumn.5", -- Focus Niri column 6
        },
        {
            binding = "Unassigned",
            id = "focusColumn.6", -- Focus Niri column 7
        },
        {
            binding = "Unassigned",
            id = "focusColumn.7", -- Focus Niri column 8
        },
        {
            binding = "Unassigned",
            id = "focusColumn.8", -- Focus Niri column 9
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.1", -- Focus window within Niri column 1
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.2", -- Focus window within Niri column 2
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.3", -- Focus window within Niri column 3
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.4", -- Focus window within Niri column 4
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.5", -- Focus window within Niri column 5
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.6", -- Focus window within Niri column 6
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.7", -- Focus window within Niri column 7
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.8", -- Focus window within Niri column 8
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.9", -- Focus window within Niri column 9
        },

        -- Niri column ordering
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.1", -- Move Niri column to position 1
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.2", -- Move Niri column to position 2
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.3", -- Move Niri column to position 3
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.4", -- Move Niri column to position 4
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.5", -- Move Niri column to position 5
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.6", -- Move Niri column to position 6
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.7", -- Move Niri column to position 7
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.8", -- Move Niri column to position 8
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.9", -- Move Niri column to position 9
        },

        -- Window and container size presets
        {
            binding = "Unassigned",
            id = "cycleSizeForward", -- Cycle to next size preset
        },
        {
            binding = "Unassigned",
            id = "cycleSizeBackward", -- Cycle to previous size preset
        },
        {
            binding = "Unassigned",
            id = "cycleWindowPrimarySpanForward", -- Cycle Window Primary Span Forward
        },
        {
            binding = "Unassigned",
            id = "cycleWindowPrimarySpanBackward", -- Cycle Window Primary Span Backward
        },
        {
            binding = "Unassigned",
            id = "cycleWindowSecondarySpanForward", -- Cycle Window Secondary Span Forward
        },
        {
            binding = "Unassigned",
            id = "cycleWindowSecondarySpanBackward", -- Cycle Window Secondary Span Backward
        },

        -- Container sizing and balancing
        {
            binding = "Unassigned",
            id = "toggleContainerFullPrimarySpan", -- Toggle Container Full Primary Span
        },
        {
            binding = "Unassigned",
            id = "expandContainerToAvailablePrimarySpan", -- Expand Container To Available Primary Span
        },
        {
            binding = "Unassigned",
            id = "resetWindowSecondarySpan", -- Reset Window Secondary Span
        },
        {
            binding = "Unassigned",
            id = "resizeContainerPrimarySpan.shrink", -- Resize Container Primary Span: shrink
        },
        {
            binding = "Unassigned",
            id = "resizeContainerPrimarySpan.grow", -- Resize Container Primary Span: grow
        },
        {
            binding = "Unassigned",
            id = "resizeWindowPrimarySpan.shrink", -- Resize Window Primary Span: shrink
        },
        {
            binding = "Unassigned",
            id = "resizeWindowPrimarySpan.grow", -- Resize Window Primary Span: grow
        },
        {
            binding = "Unassigned",
            id = "resizeWindowSecondarySpan.shrink", -- Shrink window perpendicular to primary axis
        },
        {
            binding = "Unassigned",
            id = "resizeWindowSecondarySpan.grow", -- Grow window perpendicular to primary axis
        },
        {
            binding = "Unassigned",
            id = "balanceSizes", -- Balance sizes in the layout
        },

        -- Dwindle tree and split controls
        {
            binding = `{mainMod}+R`,
            id = "moveToRoot", -- Move focused window to root of tiling tree
        },
        {
            binding = `{mainMod}+S`,
            id = "toggleSplit", -- Toggle horizontal/vertical split
        },
        {
            binding = `{mainMod}+Shift+S`,
            id = "swapSplit", -- Exchange the two branches of a split
        }, 
        {
            binding = "Unassigned",
            id = "setVisibleContainers.2", -- Set visible container preset 2
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.3", -- Set visible container preset 3
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.4", -- Set visible container preset 4
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.5", -- Set visible container preset 5
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.never", -- Set Center Focused Column: never
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.always", -- Set Center Focused Column: always
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.onOverflow", -- Set Center Focused Column: on Overflow
        },

        -- Dwindle window resizing
        {
            binding = "Unassigned",
            id = "resizeGrow.horizontal", -- Resize Grow: horizontal
        },
        {
            binding = "Unassigned",
            id = "resizeGrow.vertical", -- Resize Grow: vertical
        },
        {
            binding = "Unassigned",
            id = "resizeShrink.horizontal", -- Resize Shrink: horizontal
        },
        {
            binding = "Unassigned",
            id = "resizeShrink.vertical", -- Resize Shrink: vertical
        },
        {
            binding = "Unassigned",
            id = "resizeFocusedWindow.grow", -- Resize Focused Window: grow
        },
        {
            binding = "Unassigned",
            id = "resizeFocusedWindow.shrink", -- Resize Focused Window: shrink
        },
        {
            binding = `{mainMod}+Control+H`,
            id = "resizeInDirection.left", -- Resize towards left
        },
        {
            binding = `{mainMod}+Control+J`,
            id = "resizeInDirection.down", -- Resize towards bottom
        },
        {
            binding = `{mainMod}+Control+K`,
            id = "resizeInDirection.up", -- Resize towards top
        },
        {
            binding = `{mainMod}+Control+L`,
            id = "resizeInDirection.right", -- Resize towards right
        },
        -- Manual split direction for the next window
        {
            binding = `{mainMod}+H`,
            id = "preselect.left", -- Preselect: left
        },
        {
            binding = `{mainMod}+L`,
            id = "preselect.right", -- Preselect: right
        },
        {
            binding = `{mainMod}+K`,
            id = "preselect.up", -- Preselect: up
        },
        {
            binding = `{mainMod}+J`,
            id = "preselect.down", -- Preselect: down
        },
        {
            binding = `{mainMod}+0`,
            id = "preselectClear", -- Clear the pending split direction
        },

        -- Audio and media controls
        {
            binding = "Unassigned",
            id = "volumeUp", -- Volume Up
        },
        {
            binding = "Unassigned",
            id = "volumeDown", -- Volume Down
        },
        {
            binding = "Unassigned",
            id = "volumeMute", -- Volume Mute
        },
        {
            binding = "Unassigned",
            id = "mediaPlayPause", -- Media Play Pause
        },
        {
            binding = "Unassigned",
            id = "mediaNext", -- Media Next
        },
        {
            binding = "Unassigned",
            id = "mediaPrevious", -- Media Previous
        },

        -- Keyboard modes and shortcut suspension
        {
            binding = "Unassigned",
            id = "toggleShortcutPause", -- Toggle Shortcut Pause
        },
        {
            binding = "Unassigned",
            id = "beginPrefix", -- Enter one-shot keyboard prefix mode
        },
        {
            binding = "Unassigned",
            id = "toggleWindowMode", -- Toggle persistent window command mode
        },
        {
            binding = "Unassigned",
            id = "exitKeyboardMode", -- Leave the active keyboard mode
        },

        -- Example shell app shortcuts
        {
            binding = "Unassigned",
            id = "openShellApp.example", -- Open the example shell app
        },
        {
            binding = "Unassigned",
            id = "newShellAppWindow.example", -- Open a new example shell app window
        },

        -- Layout undo and redo
        {
            binding = `{mainMod}+Z`,
            id = "undo", -- Undo the last supported layout change
        },
        {
            binding = `{mainMod}+Shift+Z`,
            id = "redo", -- Redo the last undone layout change
        },

        -- Command palette local shortcuts
        {
            binding = "Default",
            id = "palette.mode.windows", -- Palette: mode: windows
        },
        {
            binding = "Default",
            id = "palette.mode.menu", -- Palette: mode: menu
        },
        {
            binding = "Default",
            id = "palette.mode.clipboard", -- Palette: mode: clipboard
        },
        {
            binding = "Default",
            id = "palette.mode.commands", -- Palette: mode: commands
        },
        {
            binding = "Default",
            id = "palette.mode.applications", -- Palette: mode: applications
        },
        {
            binding = "Default",
            id = "palette.mode.files", -- Palette: mode: files
        },
        {
            binding = "Default",
            id = "palette.topHit.1", -- Activate palette top hit 1
        },
        {
            binding = "Default",
            id = "palette.topHit.2", -- Activate palette top hit 2
        },
        {
            binding = "Default",
            id = "palette.topHit.3", -- Activate palette top hit 3
        },
        {
            binding = "Default",
            id = "palette.nextGroup", -- Palette: next Group
        },
        {
            binding = "Default",
            id = "palette.previousGroup", -- Palette: previous Group
        },
        {
            binding = "Default",
            id = "palette.nextResult", -- Palette: next Result
        },
        {
            binding = "Default",
            id = "palette.previousResult", -- Palette: previous Result
        },
        {
            binding = "Default",
            id = "palette.togglePreview", -- Palette: toggle Preview
        },
        {
            binding = "Default",
            id = "palette.quickLook", -- Quick Look at the selected result
        },
        {
            binding = "Default",
            id = "palette.reveal", -- Reveal the selected result
        },
        {
            binding = "Default",
            id = "palette.applicationActions", -- Show actions for the selected application
        },
        {
            binding = "Default",
            id = "palette.alternate", -- Run alternate palette action
        },
        {
            binding = "Default",
            id = "palette.setMark", -- Palette: set Mark
        },
        {
            binding = "Default",
            id = "palette.removeMark", -- Palette: remove Mark
        },

        -- Overview local shortcuts
        {
            binding = "Default",
            id = "overview.nextDisplay", -- Overview: next Display
        },
        {
            binding = "Default",
            id = "overview.previousDisplay", -- Overview: previous Display
        },
        {
            binding = "Default",
            id = "overview.nextSelection", -- Overview: next Selection
        },
        {
            binding = "Default",
            id = "overview.previousSelection", -- Overview: previous Selection
        },
        {
            binding = "Default",
            id = "overview.closeSelection", -- Close the selected window
        },

        -- Global command palette shortcuts
        {
            binding = `{mainMod}+Space`,
            id = "openCommandPalette", -- Open Command Palette
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.windows", -- Open Command Palette: windows
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.menu", -- Open Command Palette: menu
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.clipboard", -- Open Command Palette: clipboard
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.commands", -- Open Command Palette: commands
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.applications", -- Open Command Palette: applications
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.files", -- Open Command Palette: files
        },

        -- Floating windows and window actions
        {
            binding = `{mainMod}+Shift+V`,
            id = "raiseAllFloatingWindows", -- Raise All Floating Windows
        },
        {
            binding = `{mainMod}+Control+V`,
            id = "toggleFloatingFocus", -- Toggle Floating Focus
        },
        {
            binding = "Unassigned",
            id = "rescueOffscreenWindows", -- Bring off-screen windows back into view
        },
        {
            binding = `{mainMod}+V`,
            id = "toggleFocusedWindowFloating", -- Toggle Focused Window Floating
        },
        {
            binding = `{mainMod}+C`,
            id = "closeFocusedWindow", -- Close Focused Window
        },

        -- Menus and utilities
        {
            binding = `{mainMod}+M`,
            id = "openMenuAnywhere", -- Open the focused application menu
        },
        {
            binding = "Unassigned",
            id = "openSettings", -- Open Settings
        },
        {
            binding = "Unassigned",
            id = "openCommunity", -- Open Community
        },

        -- Window marks and desktop tools
        {
            binding = "Unassigned",
            id = "setWindowMark", -- Set Window Mark
        },
        {
            binding = "Unassigned",
            id = "removeWindowMark", -- Remove Window Mark
        },
        {
            binding = "Unassigned",
            id = "toggleInactiveDimming", -- Toggle Inactive Dimming
        },
        {
            binding = `{mainMod}+D`,
            id = "toggleWorkspaceBarVisibility", -- Toggle Workspace Bar Visibility
        },
        {
            binding = "Unassigned",
            id = "toggleHiddenBarPanel", -- Toggle Hidden Bar Panel
        },

        -- Quake terminal, layout and overview
        {
            binding = `{mainMod}+Shift+Q`,
            id = "toggleQuakeTerminal", -- Toggle the drop-down terminal
        },
        {
            binding = "Unassigned",
            id = "toggleWorkspaceLayout", -- Toggle Workspace Layout
        },
        {
            binding = `{mainMod}+O`,
            id = "toggleOverview", -- Toggle Overview
        },
        {
            binding = "Unassigned",
            id = "toggleSystemStats", -- Toggle system statistics
        },
    },
    keyboardModes = {}, -- Use default keyboard mode settings
}

return settings
