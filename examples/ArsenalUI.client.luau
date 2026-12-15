-- Arsenal | Kovarite 2.0 LocalScript. All previews are confined to this window.
local UI = require(script.Parent:WaitForChild("Kovarite"))
local TweenService = game:GetService("TweenService")
local Window = UI:CreateWindow({
    Title = "Arsenal", Theme = "Dusk", Glass = false, Stars = false,
    ConfigKey = "ArsenalPanel", Size = Vector2.new(900,496), TabWidth = 184,
    Status = "Kovarite   /   UI preview", SearchWidth = 212,
    MobileButton = game:GetService("UserInputService").TouchEnabled,
    Loading = {Enabled=false, Title="Arsenal", Subtitle="Kovarite", Cover="theme",
        Steps={"Prepare interface","Load colors","Open dashboard"}},
})
local Home = Window:AddTab("Home","layout-dashboard")
Window:AddCategory("Interface")
local Combat = Window:AddTab("Combat","activity")
local Visuals = Window:AddTab("Visuals","eye")
local Movement = Window:AddTab("Movement","wind")
local Mods = Window:AddTab("Gun Mods","layers")

local function section(tab,name,icon,side)
    return tab:AddSection({Title=name, Icon=icon, Side=side or "Left"})
end
local function button(card,title,icon,fn)
    card:AddButton({Title=title,Icon=icon,Callback=fn})
end
local function add(class,parent,props)
    local obj=Instance.new(class)
    for k,v in pairs(props) do obj[k]=v end
    obj.Parent=parent
    return obj
end
local rgb=Color3.fromRGB
local dim=UDim2.new
local offset=UDim2.fromOffset
local function banner(tab)
    local body=tab:AddSection({Side="Full"}).Body
    local box=add("Frame",body,{Name="Preview",ClipsDescendants=true,Size=dim(1,0,0,134),
        BackgroundColor3=rgb(20,20,36),BorderSizePixel=0})
    add("UICorner",box,{CornerRadius=UDim.new(0,7)})
    return box
end
local function label(parent,x,y,w,h,str,size,color)
    return add("TextLabel",parent,{Position=offset(x,y),Size=dim(1,w,0,h),Text=str,TextColor3=color or rgb(255,255,255),
        Font=Enum.Font.BuilderSansBold,TextSize=size,TextXAlignment=Enum.TextXAlignment.Left,
        BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd})
end
local function gradient(box,a,b,rotation)
    box.BackgroundColor3=rgb(255,255,255)
    return add("UIGradient",box,{Color=ColorSequence.new(a,b),Rotation=rotation or 0})
end
local function strip(parent,pos,size,color)
    return add("Frame",parent,{BackgroundColor3=color,BorderSizePixel=0,Position=pos,Size=size})
end
local function choices(card,title,key,values,default,fn)
    return card:AddDropdown({Title=title,Flag=key,Values=values,Default=default,Callback=fn})
end
local function toggle(card,title,key,default,fn)
    return card:AddToggle({Title=title,Flag=key,Style="Switch",Default=default,Callback=fn})
end

-- Home
local hero=banner(Home)
local art=add("ImageLabel",hero,{BackgroundTransparency=1,Image="rbxassetid://80379644815216",
    ImageRectOffset=Vector2.new(2,258),ImageRectSize=Vector2.new(508,252),
    ScaleType=Enum.ScaleType.Crop,Size=UDim2.fromScale(1,1)})
add("UICorner",art,{CornerRadius=UDim.new(0,7)})
local shade=strip(hero,offset(0,0),UDim2.fromScale(1,1),rgb(18,16,36))
add("UICorner",shade,{CornerRadius=UDim.new(0,7)})
add("UIGradient",shade,{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),
    NumberSequenceKeypoint.new(.38,.13),NumberSequenceKeypoint.new(1,.92)})})
for i=0,2 do
    local bar=strip(hero,dim(1,-122+i*33,0,-45),offset(19,230),rgb(216,205,255))
    bar.Rotation=25
    bar.BackgroundTransparency=.62+i*.1
end
label(hero,19,16,-40,18,"K O V A R I T E   /   0 1",11,rgb(200,184,255))
local title=label(hero,17,34,-34,55,"ARSENAL",42)
title.Font=Enum.Font.BuilderSansExtraBold
label(hero,20,94,-40,21,"Welcome, "..game.Players.LocalPlayer.DisplayName,14,rgb(220,217,240))
local quick=section(Home,"Quick access","grid")
for _,entry in ipairs({{Combat,"Combat","activity"},{Visuals,"Visuals","eye"},{Movement,"Movement","wind"},{Mods,"Gun Mods","layers"}}) do
    button(quick,entry[2],entry[3],function() entry[1]:Select() end)
end
local panel=section(Home,"Window","sliders-horizontal","Right")
toggle(panel,"Show artwork","hero",true,function(v) art.Visible=v end)
button(panel,"Preview startup","play",function() Window:PreviewLoading() end)
button(panel,"Minimize","minus",function() Window:Toggle(false) end)
button(panel,"Close interface","x",function() UI:Destroy() end)
-- Combat is a sample scoreboard with editable team labels.
local score=banner(Combat)
local teamA,teamB=rgb(98,131,255),rgb(251,88,128)
local backdrop=gradient(score,teamA,teamB,9)
local shadow=strip(score,offset(0,0),UDim2.fromScale(1,1),rgb(9,12,32))
shadow.BackgroundTransparency=.63
add("UICorner",shadow,{CornerRadius=UDim.new(0,7)})
local names=label(score,0,15,0,21,"COBALT     /     CORAL",13)
local tally=label(score,0,36,0,59,"08    :    06",42)
local state=label(score,0,99,0,20,"ROUND  01",12)
for _,t in ipairs({names,tally,state}) do t.TextXAlignment=Enum.TextXAlignment.Center end
local teams=section(Combat,"Scoreboard","table")
choices(teams,"Team labels","teams",{"Cobalt / Coral","Blue / Red","A / B"},"Cobalt / Coral",function(v) names.Text=string.upper(v) end)
toggle(teams,"Show round","round",true,function(v) state.Visible=v end)
toggle(teams,"Compact score","small",false,function(v) tally.TextSize=v and 29 or 42 end)
local match=section(Combat,"Sample round","play","Right")
local a,b,round=8,6,1
local function update()
    tally.Text=string.format("%02d    :    %02d",a,b)
    state.Text=string.format("ROUND  %02d",round)
end
button(match,"Next round","play",function() round+=1 if round%2==0 then b+=1 else a+=1 end update() end)
button(match,"Swap sides","refresh-cw",function() a,b=b,a teamA,teamB=teamB,teamA backdrop.Color=ColorSequence.new(teamA,teamB) update() end)
button(match,"Reset sample","rotate-ccw",function() a,b,round=8,6,1 backdrop.Color=ColorSequence.new(rgb(98,131,255),rgb(251,88,128)) teamA,teamB=rgb(98,131,255),rgb(251,88,128) update() end)

-- Visuals
Visuals:AddAppearance()
Visuals:AddThemeGrid(true)

-- Movement animates a sample tile inside the panel.
local track=banner(Movement)
gradient(track,rgb(28,27,60),rgb(42,52,74),25)
label(track,18,12,-36,22,"MOTION STUDY",12,rgb(199,194,255))
for i=0,20 do
    strip(track,dim(i/20,16-i*1.6,0,104),offset(1,i%5==0 and 11 or 5),rgb(138,148,184))
end
strip(track,dim(0,16,0,70),dim(1,-32,0,2),rgb(103,109,150))
local tile=strip(track,offset(16,55),offset(32,32),rgb(192,174,255))
add("UICorner",tile,{CornerRadius=UDim.new(0,9)})
local motion=section(Movement,"Animation","wind")
local duration,ease,spin=1,"Quint",true
local tween
local function rewind()
    if tween then tween:Cancel() end
    tile.Position=offset(16,55)
    tile.Rotation=0
end
local function play()
    rewind()
    tween=TweenService:Create(tile,TweenInfo.new(duration,Enum.EasingStyle[ease],Enum.EasingDirection.Out),
        {Position=dim(1,-48,0,55),Rotation=spin and 360 or 0})
    tween:Play()
end
choices(motion,"Easing","ease",{"Quint","Linear","Elastic","Bounce"},"Quint",function(v) ease=v end)
motion:AddSlider({Title="Duration",Flag="duration",Min=.2,Max=3,Increment=.1,Default=1,Suffix="s",Callback=function(v) duration=v end})
toggle(motion,"Rotate tile","rotate",true,function(v) spin=v end)
local controls=section(Movement,"Playback","play","Right")
button(controls,"Play animation","play",play)
button(controls,"Return to start","rotate-ccw",rewind)
controls:AddColorPicker({Title="Tile color",Default=tile.BackgroundColor3,Popup=true,Flag="tile",Callback=function(v) tile.BackgroundColor3=v end})
UI.OnClose=rewind

-- Gun Mods is a cosmetic swatch designer.
local sample=banner(Mods)
local left,right=rgb(114,70,220),rgb(25,183,202)
local spectrum=gradient(sample,left,right,22)
local bands={}
for i=1,12 do
    local stripe=strip(sample,dim(.24+i*.065,0,0,-60),dim(.035,0,0,250),rgb(255,255,255))
    stripe.Rotation=32
    stripe.BackgroundTransparency=.78
    bands[i]=stripe
end
label(sample,18,17,-36,20,"FINISH PREVIEW",12)
local caption=label(sample,16,49,-32,42,"Prism",32)
local finish=section(Mods,"Finish colors","palette")
local function recolor() spectrum.Color=ColorSequence.new(left,right) end
local colorA=finish:AddColorPicker({Title="Base",Popup=true,Default=left,Flag="base",Callback=function(v) left=v recolor() end})
local colorB=finish:AddColorPicker({Title="Accent",Popup=true,Default=right,Flag="accent",Callback=function(v) right=v recolor() end})
button(finish,"Swap colors","refresh-cw",function() local previous=left colorA:Set(right) colorB:Set(previous) end)
local details=section(Mods,"Pattern","layers","Right")
choices(details,"Style","style",{"Prism","Split","Fade"},"Prism",function(v)
    caption.Text=v
    for i,bar in ipairs(bands) do bar.Visible=v=="Prism" or (v=="Split" and i%3==0) end
end)
details:AddSlider({Title="Angle",Min=0,Max=180,Default=22,Flag="angle",Suffix="°",Callback=function(v) spectrum.Rotation=v end})
toggle(details,"Show name","name",true,function(v) caption.Visible=v end)
