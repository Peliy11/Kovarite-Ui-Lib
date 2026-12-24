-- Kovarite UI v2.2.0 | Runs the example with the library pinned to 3b3f09d2bae9fffbf31af89eba15cb7b4d55838b.
-- For your own UI, use the first line of Example.lua and build your window there.
local ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/3b3f09d2bae9fffbf31af89eba15cb7b4d55838b/Library.lua"))()
-- Edit this list to match the names you support.
local supportedExecutors = {
    "Roblox Studio",
    -- "Your client name",
}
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
local home = window:AddTab("Home", "layout-dashboard")
window:AddCategory("Customization")
local style=window:AddTab("Appearance","palette")
local colors=window:AddTab("Colors","droplet")
window:AddCategory("Preferences")
local profiles=window:AddTab("Profiles","folder-open")
home:AddHome({
    SupportedExecutors = supportedExecutors,
    Shortcuts = {
        {Title="Appearance", Description="Themes and effects", Icon="palette", Callback=function() style:Select() end},
        {Title="Profiles", Description="Saved configs", Icon="folder-open", Callback=function() profiles:Select() end},
    },
})
style:AddAppearance()
colors:AddThemeGrid(true)
profiles:AddSection({Title="Saved configs",Icon="save",Side="Full"}):AddConfigManager()

return window, ui
