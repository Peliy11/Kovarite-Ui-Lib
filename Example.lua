local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/29d1236447d8c061148016ec0f0b405f57cbca55/Library.lua"))()

local window = UI:CreateWindow({
    Title = "Kovarite",
    ConfigKey = "MyHub",
    Theme = "Dusk",
    Stars = false,
})

local main = window:AddTab("Home", "layout-dashboard")
local panel = main:AddSection({Title = "Preview", Icon = "eye", Side = "Full"})
panel:AddToggle({
    Title = "Shooting stars", Flag = "stars", Style = "Switch", Default = false,
    Callback = function(on) window:SetStars(on) end,
})
panel:AddSlider({
    Title = "Volume", Flag = "volume", Min = 0, Max = 100, Default = 65, Suffix = "%",
    Callback = function(value) print("Volume", value) end,
})
panel:AddButton({
    Title = "Preview notification",
    Callback = function() UI:Success("Kovarite", "Volume is "..UI.Flags.volume.."%") end,
})

local configs = window:AddTab("Profiles", "save")
local manager = configs:AddSection({Title = "Saved configs", Side = "Full"})
manager:AddConfigManager()

return window, UI
