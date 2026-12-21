local UI = require(script.Parent:WaitForChild("Kovarite"))
local Window = UI:CreateWindow({Title = "My UI", Theme = "Lunar"})

local Home = Window:AddTab("Home", "layout-dashboard")
Home:AddHome({
    SupportedExecutors = {
        "Roblox Studio",
        -- "Your client name",
    },
})
