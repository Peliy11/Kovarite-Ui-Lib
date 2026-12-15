-- Kovarite UI v1.0.0 | Runs the example with the library pinned to 29d1236447d8c061148016ec0f0b405f57cbca55.
-- For your own UI, use the first line of Example.lua and build your window there.
local ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/29d1236447d8c061148016ec0f0b405f57cbca55/Library.lua"))()
local lighting = game:GetService("Lighting")
local cam = workspace.CurrentCamera
local original = {Fov=cam.FieldOfView,Time=lighting.ClockTime,Exposure=lighting.ExposureCompensation,Shadows=lighting.GlobalShadows}
-- LOADING SCREEN  |  Edit this block. Enabled=false hides the screen and skips display delays.
local loading = {
    Enabled = true,
    Title = "Kovarite Studio",
    Subtitle = "by Peliy11",
    GameName = game.Name, -- set your game title here
    PlaceId = game.PlaceId, -- 0 for an unpublished place
    ShowPlaceId = true,
    -- Details = "Any custom line of text", -- replaces game and ID
    Icon = "aperture",
    ShowSidebar = true,
    SidebarTitle = "Startup steps",
    FinishedText = "Ready",
    StepTime = .8, -- minimum seconds per visible step
    Steps = {
        {Title="Connect to scene", Run=function()
            if not game:IsLoaded() then game.Loaded:Wait() end
        end},
        {Title="Load interface icons", Run=function()
            local icons={}
            for _,item in ui.Gui:GetDescendants() do
                if item:IsA("ImageLabel") and item.Image~="" then table.insert(icons,item) end
            end
            game:GetService("ContentProvider"):PreloadAsync(icons)
        end},
        {Title="Check camera controls", Run=function()
            assert(ui.Options.fov and ui.Options.time,"Missing controls")
        end},
        "Open workspace",
    },
}
local window=ui:CreateWindow({
    ConfigKey="Visuals_"..tostring(game.PlaceId), Loading=loading, Title="Kovarite", SubTitle="Insert   /   Toggle window", Theme="Dusk", Size=Vector2.new(816,582),
    TabWidth=172, SearchWidth=158, Stars=false,
    MobileButton=game:GetService("UserInputService").TouchEnabled,
})
local grade=Instance.new("ColorCorrectionEffect")
grade.Name="KovariteGrade"
grade.Parent=cam
local bloom=Instance.new("BloomEffect")
bloom.Name="KovariteGlow"
bloom.Enabled=false
bloom.Parent=cam
local overlay=Instance.new("ScreenGui")
overlay.IgnoreGuiInset=true
overlay.Name="KovariteGuides"
overlay.ResetOnSpawn=false
overlay.Parent=ui.Gui.Parent
local function restore()
    cam.FieldOfView=original.Fov
    lighting.ClockTime=original.Time
    lighting.ExposureCompensation=original.Exposure
    lighting.GlobalShadows=original.Shadows
end
ui.OnClose=function()
    overlay:Destroy()
    grade:Destroy()
    bloom:Destroy()
    restore()
end

window:AddCategory("Studio")
local scene=window:AddTab("Visuals","aperture")
local frame=window:AddTab("Framing","grid")
window:AddCategory("Preferences")
local style=window:AddTab("Interface","sliders-horizontal")
local profiles=window:AddTab("Profiles","folder-open")

local function section(tab,title,icon,side)
    return tab:AddSection({Title=title,Icon=icon,Side=side,Collapsible=true})
end
local defaults={}
local function slider(card,title,id,min,max,step,value,set,suffix)
    defaults[id]=value
    return card:AddSlider({Title=title,Flag=id,Min=min,Max=max,Increment=step,Default=value,BarWidth=76,Suffix=suffix,Callback=set})
end
local function toggle(card,title,id,value,set)
    defaults[id]=value
    return card:AddToggle({Title=title,Flag=id,Style="Switch",Default=value,Callback=set})
end
local sky,lens
local env=section(scene,"Environment","sun","Left")
toggle(env,"Cast shadows","shadows",original.Shadows,function(v) lighting.GlobalShadows=v end)
slider(env,"Time of day","time",0,24,.1,original.Time,function(v) lighting.ClockTime=v if sky then sky:Set('Manual',true) end end,"h")
slider(env,"Exposure","exposure",-3,3,.1,original.Exposure,function(v) lighting.ExposureCompensation=v end)
sky=env:AddDropdown({Title="Sky preset",Default="Manual",Values={"Manual","Dawn","Noon","Sunset","Midnight"},Callback=function(v)
    local times={Dawn=6.4,Noon=12,Sunset=17.8,Midnight=0}
    if times[v] then ui.Options.time:Set(times[v]) sky:Set(v,true) end
end})
local camera=section(scene,"Camera","camera","Left")
slider(camera,"Field of view","fov",20,120,1,original.Fov,function(v) cam.FieldOfView=v if lens then lens:Set('Manual',true) end end,"°")
lens=camera:AddDropdown({Title="Lens",Default="Manual",Values={"Manual","Wide","Standard","Portrait"},Callback=function(v)
    local lenses={Wide=95,Standard=70,Portrait=38}
    if lenses[v] then ui.Options.fov:Set(lenses[v]) lens:Set(v,true) end
end})
function ui.AfterLoad()
    sky:Set("Manual",true)
    lens:Set("Manual",true)
end
local bars={}
for _,y in {0,.91} do
    local bar=Instance.new("Frame")
    bar.Position=UDim2.fromScale(0,y)
    bar.Size=UDim2.fromScale(1,.09)
    bar.BorderSizePixel=0
    bar.BackgroundColor3=Color3.new()
    bar.Visible=false
    bar.Parent=overlay
    table.insert(bars,bar)
end
toggle(camera,"Letterbox","bars",false,function(v)
    for _,bar in bars do bar.Visible=v end
end)
local function reset()
    ui.AfterLoad()
    ui.Options.tint_rainbow:Set(false)
    ui.Options.tint_alpha:Set(1)
    for k,v in defaults do ui.Options[k]:Set(v) end
    restore()
    ui:Success("Scene restored","Back to the original view.")
end
camera:AddButton({Title="Reset visuals",Callback=reset})
local color=section(scene,"Color grading","palette","Right")
toggle(color,"Color correction","grading",true,function(v) grade.Enabled=v end)
defaults.tint=Color3.new(1,1,1)
color:AddColorPicker({Title="Tint",Flag="tint",Popup=true,Default=defaults.tint,Callback=function(v) grade.TintColor=v end})
slider(color,"Saturation","sat",-1,1,.05,0,function(v) grade.Saturation=v end)
slider(color,"Contrast","contrast",-1,1,.05,0,function(v) grade.Contrast=v end)
local glow=section(scene,"Bloom","sun-moon","Right")
toggle(glow,"Soft glow","glow",false,function(v) bloom.Enabled=v end)
slider(glow,"Intensity","power",0,3,.05,bloom.Intensity,function(v) bloom.Intensity=v end)
slider(glow,"Radius","radius",0,56,1,bloom.Size,function(v) bloom.Size=v end,"px")
slider(glow,"Threshold","threshold",0,3,.05,bloom.Threshold,function(v) bloom.Threshold=v end)

local guides=section(frame,"Composition","focus","Full")
local grid={}
for i=1,2 do
    for _,vertical in {true,false} do
        local line=Instance.new("Frame")
        line.BorderSizePixel=0
        line.BackgroundTransparency=.45
        line.BackgroundColor3=Color3.new(1,1,1)
        line.Size=vertical and UDim2.new(0,1,1,0) or UDim2.new(1,0,0,1)
        line.Position=vertical and UDim2.fromScale(i/3,0) or UDim2.fromScale(0,i/3)
        line.Visible=false
        line.Parent=overlay
        table.insert(grid,line)
    end
end
guides:AddToggle({Title="Rule of thirds",Description="Keep the guides visible while the panel is hidden.",Style="Switch",Flag="grid",Callback=function(v)
    for _,line in grid do line.Visible=v end
end})
guides:AddSlider({Title="Guide opacity",Min=5,Max=100,Default=55,Suffix="%",Flag="opacity",Callback=function(v)
    for _,line in grid do line.BackgroundTransparency=1-v/100 end
end})
guides:AddColorPicker({Title="Guide color",Flag="gridColor",Default=Color3.new(1,1,1),Callback=function(v)
    for _,line in grid do line.BackgroundColor3=v end
end})
guides:AddButton({Title="Hide panel",Description="Press Insert to bring it back.",Callback=function() window:Toggle(false) end})
local design=section(style,"Appearance","palette","Full")
design:AddToggle({Flag="glass",Title="Glass panels",Style="Switch",Callback=function(v) ui:SetGlass(v) end})
design:AddSlider({Title="Background blur",Min=0,Max=32,Default=16,Flag="blur",Callback=function(v) ui:SetBlurSize(v) end})
design:AddToggle({Title="Shooting stars",Flag="stars",Style="Switch",Callback=function(v) window:SetStars(v) end})
design:AddToggle({Title="Animate theme changes",Flag="motion",Style="Switch",Default=true,Callback=function(v) ui.ThemeSweep=v end})
design:AddButton({Title="Restore Dusk theme",Callback=function() ui:SetTheme("Dusk") end})
design:AddButton({Title="Preview loading screen",Callback=function() window:PreviewLoading() end})
local keys=section(style,"Shortcuts","keyboard","Full")
keys:AddKeybind({Title="Show or hide Kovarite",Flag="menuKey",Default=Enum.KeyCode.RightShift,MenuKey=true})
keys:AddKeybind({Title="Reset visuals",Flag="resetKey",Default=Enum.KeyCode.R,Callback=function() reset() end})
local config=section(profiles,"Saved configs","save","Full")
config:AddConfigManager({Title="Config"})

return window, ui
