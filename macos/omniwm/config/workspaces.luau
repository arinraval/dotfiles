-- workspaces.luau

--!strict

local settings: OmniWMSettings = {
    -- Workspace definitions
    workspaces = {
        {
            id = "AD36F001-C57E-41A5-AC1D-DF5249D007F0",
            name = "1",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "454CECD4-5E9D-4ED1-95D7-979D48817F5F",
            name = "2",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "BEB842B5-E894-4791-9FD1-397C3CDD3538",
            name = "3",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "248AA883-2261-4D45-943C-79C0E46A232B",
            name = "4",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "8B8C45D6-CE9E-41D9-BD50-BE4989D5E3DE",
            name = "5",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "5953F2BF-A378-4266-91B2-287174C4FA4D",
            name = "6",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "A7D5E104-6985-4516-8ED5-07F144F2A33D",
            name = "7",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "0E18F6B0-345A-4078-8B21-33641F07A861",
            name = "8",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "8D4D711C-2B2F-4FEC-86BF-FA952037738A",
            name = "9",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
    },

    -- Monitor routing
    routing = {
        arrangements = {}, -- Custom monitor arrangements
        mode = "macOS",    -- Follow macOS display arrangement
    },

    -- Scratchpads
    scratchpads = {
        autoHide = false, -- Hide scratchpad when focus leaves it
        labels = {},      -- Custom scratchpad names
    },

    -- Per-monitor overrides
    monitorBarOverrides = {},         -- Workspace bar
    monitorBorderOverrides = {},      -- Window borders
    monitorDwindleOverrides = {},     -- Dwindle layout
    monitorGapOverrides = {},         -- Window gaps
    monitorNiriOverrides = {},        -- Niri layout
    monitorOrientationOverrides = {}, -- Layout orientation
}

return settings
