local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/5e4f04938e570cae15c5948b3fb056316710f2c1/Library.lua"))()
local window = UI:CreateWindow({
    Title = "My UI",
    ConfigKey = "MyUI",
    Theme = "Lunar",
    Glass = true,
    MobileButton = game:GetService("UserInputService").TouchEnabled,
})

-- Build your own tabs here. All three lines below are optional.
window:AddTab("Appearance", "palette"):AddAppearance()
window:AddTab("Colors", "droplet"):AddThemeGrid(true)
window:AddTab("Profiles", "folder-open"):AddSection({Title = "Saved configs", Side = "Full"}):AddConfigManager()

return window, UI
