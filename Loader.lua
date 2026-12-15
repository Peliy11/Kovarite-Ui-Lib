-- Kovarite UI v2.0.0 | Runs the example with the library pinned to 5e4f04938e570cae15c5948b3fb056316710f2c1.
-- For your own UI, use the first line of Example.lua and build your window there.
local ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/5e4f04938e570cae15c5948b3fb056316710f2c1/Library.lua"))()
-- LOADING SCREEN  |  Edit this block. Enabled=false hides the screen and skips display delays.
local loading = {
    Enabled = false,
    Title = "Kovarite Studio",
    Subtitle = "by Peliy11",
    GameName = game.Name=="Game" and "Roblox" or game.Name, -- set your game title here
    PlaceId = game.PlaceId, -- 0 for an unpublished place
    ShowPlaceId = true,
    -- Details = "Any custom line of text", -- replaces game and ID
    Icon = "kovarite",
    Cover = "theme",
    ShowSidebar = true,
    SidebarTitle = "Startup steps",
    FinishedText = "Ready",
    StepTime = .8, -- minimum seconds per visible step
    Steps = {
        {Title="Prepare interface", Run=function()
            if not game:IsLoaded() then game.Loaded:Wait() end
        end},
        {Title="Load interface icons", Run=function()
            local icons={}
            for _,item in ui.Gui:GetDescendants() do
                if item:IsA("ImageLabel") and item.Image~="" then table.insert(icons,item) end
            end
            game:GetService("ContentProvider"):PreloadAsync(icons)
        end},
        "Apply theme",
    },
}
local window=ui:CreateWindow({
    ConfigKey="KovariteUI_"..tostring(game.PlaceId), Loading=loading, Title="Kovarite", ThemeStatus=true,
    Theme="Lunar", Glass=true, Size=Vector2.new(900,548), TabWidth=192, SearchWidth=211, Stars=false,
    MobileButton=game:GetService("UserInputService").TouchEnabled,
})
-- Add your tabs here. The library creates none by default.
window:AddCategory("Customization")
local style=window:AddTab("Appearance","palette")
local colors=window:AddTab("Colors","droplet")
window:AddCategory("Preferences")
local profiles=window:AddTab("Profiles","folder-open")
local gallery=style:AddAppearance()
colors:AddThemeGrid(true)
profiles:AddSection({Title="Saved configs",Icon="save",Side="Full"}):AddConfigManager()

return window, ui
