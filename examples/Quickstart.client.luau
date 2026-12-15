local UI = require(script.Parent:WaitForChild("Kovarite"))

local Window = UI:CreateWindow({
    Title = "My UI",
    Theme = "Lunar",
    ConfigKey = "MyUI",
})

local Home = Window:AddTab("Home", "layout-dashboard")
local Box = Home:AddSection({Title = "General", Side = "Full"})

Box:AddButton({
    Title = "Say hello",
    Callback = function()
        UI:Success("Hello!", "Your UI works.", 3)
    end,
})
