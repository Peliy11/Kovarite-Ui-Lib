local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/50312729ec13da505daf8f02793cbf7ca6e6d9fb/Library.lua"))()
local window = UI:CreateWindow({
    Title = "My UI",
    ConfigKey = "MyUI",
    Theme = "Lunar",
    Glass = true,
    MobileButton = game:GetService("UserInputService").TouchEnabled,
})

-- Optional tabs. Edit this list to show which names you support.
local Home = window:AddTab("Home", "layout-dashboard")
Home:AddHome({SupportedExecutors = {"Roblox Studio"}})
window:AddTab("Appearance", "palette"):AddAppearance()
window:AddTab("Colors", "droplet"):AddThemeGrid(true)
window:AddTab("Profiles", "folder-open"):AddSection({Title = "Saved configs", Side = "Full"}):AddConfigManager()

return window, UI
