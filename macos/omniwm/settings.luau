-- OmniWM Main File
-- Please see config/ to change settings

--!strict
local general = require("./config/general")
local appearance = require("./config/appearance")
local layouts = require("./config/layouts")
local input = require("./config/input")
local keybinds = require("./config/keybinds")
local rules = require("./config/rules")
local workspaces = require("./config/workspaces")
local desktop = require("./config/desktop")
local tools = require("./config/tools")

local settings: OmniWMSettings = {
    general = general.general,
    shellPermissions = general.shellPermissions,
    appTheming = appearance.appTheming,
    appearance = appearance.appearance,
    borders = appearance.borders,
    gaps = appearance.gaps,
    overview = appearance.overview,
    dwindle = layouts.dwindle,
    niri = layouts.niri,
    focus = input.focus,
    gestures = input.gestures,
    mouseWarp = input.mouseWarp,
    hotkeys = keybinds.hotkeys,
    keyboardModes = keybinds.keyboardModes,
    appRules = rules.appRules,
    workspaces = workspaces.workspaces,
    routing = workspaces.routing,
    scratchpads = workspaces.scratchpads,
    monitorBarOverrides = workspaces.monitorBarOverrides,
    monitorBorderOverrides = workspaces.monitorBorderOverrides,
    monitorDwindleOverrides = workspaces.monitorDwindleOverrides,
    monitorGapOverrides = workspaces.monitorGapOverrides,
    monitorNiriOverrides = workspaces.monitorNiriOverrides,
    monitorOrientationOverrides = workspaces.monitorOrientationOverrides,
    hiddenBar = desktop.hiddenBar,
    island = desktop.island,
    statusBar = desktop.statusBar,
    statusMenu = desktop.statusMenu,
    workspaceBar = desktop.workspaceBar,
    clipboard = tools.clipboard,
    commandPalette = tools.commandPalette,
    launcher = tools.launcher,
    quakeTerminal = tools.quakeTerminal,
    windowSwitcher = tools.windowSwitcher,
}

return settings
