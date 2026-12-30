--!strict

local settings: OmniWMSettings = {
    general = {
        animationSpeed = 1,
        animationsEnabled = true,
        defaultLayoutType = "dwindle",
        externalClaimsEnabled = false,
        focusBorderFadeIn = false,
        focusBorderFadeInDuration = 0.12,
        hotkeysEnabled = true,
        hyperKeyModifiers = "Control+Option",
        ipcEnabled = false,
        pausePalettePasteDuringSecureInput = true,
        preventSleepEnabled = false,
        restoreReopenedAppWindows = false,
        showSecureInputExplanation = true,
        slideWorkspaceSwitches = false,
        systemHyperTrigger = "None",
        tileSettingsWindow = false,
        updateChecksEnabled = true,
        workspaceAutoBackAndForth = false,
        workspaceSlideDirection = "swipe",
        workspaceSwitchWrapAround = true,
    },
    shellPermissions = {
        links = {},
        programs = {},
        services = {
            lyrics = true,
            weather = true,
        },
        widgets = {},
    },
}

return settings
