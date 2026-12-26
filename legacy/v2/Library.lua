--[[
Kovarite UI | Adapted from NextUI v1.3.5 by Len
MIT License

Copyright (c) 2026 Len

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

Lucide asset references from Fluent
MIT License

Copyright (c) 2023 dawid

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

ISC License

Copyright (c) 2026 Lucide Icons and Contributors

Permission to use, copy, modify, and/or distribute this software for any
purpose with or without fee is hereby granted, provided that the above
copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

---

The following Lucide icons are derived from the Feather project:

airplay, alert-circle, alert-octagon, alert-triangle, aperture, arrow-down-circle, arrow-down-left, arrow-down-right, arrow-down, arrow-left-circle, arrow-left, arrow-right-circle, arrow-right, arrow-up-circle, arrow-up-left, arrow-up-right, arrow-up, at-sign, calendar, cast, check, chevron-down, chevron-left, chevron-right, chevron-up, chevrons-down, chevrons-left, chevrons-right, chevrons-up, circle, clipboard, clock, code, columns, command, compass, corner-down-left, corner-down-right, corner-left-down, corner-left-up, corner-right-down, corner-right-up, corner-up-left, corner-up-right, crosshair, database, divide-circle, divide-square, dollar-sign, download, external-link, feather, frown, hash, headphones, help-circle, info, italic, key, layout, life-buoy, link-2, link, loader, lock, log-in, log-out, maximize, meh, minimize, minimize-2, minus-circle, minus-square, minus, monitor, moon, more-horizontal, more-vertical, move, music, navigation-2, navigation, octagon, pause-circle, percent, plus-circle, plus-square, plus, power, radio, rss, search, server, share, shopping-bag, sidebar, smartphone, smile, square, table-2, tablet, target, terminal, trash-2, trash, triangle, tv, type, upload, x-circle, x-octagon, x-square, x, zoom-in, zoom-out

The MIT License (MIT) (for the icons listed above)

Copyright (c) 2013-present Cole Bemis

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

]]

local UIS=game:GetService("UserInputService")
local TS=game:GetService("TweenService")
local Players=game:GetService("Players")

local RunService=game:GetService("RunService")
local TextService=game:GetService("TextService")

local function C(r,g,b) return Color3.fromRGB(r,g,b) end

local DEFAULT_LOGO="kovarite"

local Themes={
	Crimson={ Window=C(19,19,19),Side=C(14,14,14),Panel=C(17,17,17),Card=C(13,13,13),Element=C(27,27,27),Hover=C(38,38,38),Border=C(7,7,7),Accent=C(255,24,24),Text=C(240,240,240),Sub=C(112,112,112),Off=C(34,34,34) },
	Dark={ Window=C(24,24,26),Side=C(19,19,21),Panel=C(28,28,31),Card=C(33,33,37),Element=C(42,42,47),Hover=C(54,54,60),Border=C(10,10,12),Accent=C(96,205,255),Text=C(240,240,244),Sub=C(140,142,152),Off=C(70,70,80) },
	Darker={ Window=C(12,12,14),Side=C(8,8,10),Panel=C(15,15,18),Card=C(20,20,24),Element=C(28,28,33),Hover=C(38,38,44),Border=C(3,3,5),Accent=C(96,205,255),Text=C(240,240,244),Sub=C(130,132,144),Off=C(48,48,58) },
	Light={ Window=C(243,243,246),Side=C(234,234,239),Panel=C(247,247,250),Card=C(255,255,255),Element=C(240,240,244),Hover=C(228,228,234),Border=C(214,214,222),Accent=C(0,120,212),Text=C(24,24,28),Sub=C(100,102,112),Off=C(205,205,214) },
	Aqua={ Window=C(14,24,26),Side=C(11,19,21),Panel=C(16,28,31),Card=C(20,35,39),Element=C(26,46,50),Hover=C(34,60,65),Border=C(5,11,13),Accent=C(60,220,200),Text=C(232,250,248),Sub=C(120,160,158),Off=C(44,74,78) },
	Amethyst={ Window=C(22,18,30),Side=C(17,14,24),Panel=C(25,20,36),Card=C(30,25,43),Element=C(40,33,57),Hover=C(52,44,73),Border=C(8,6,14),Accent=C(176,120,255),Text=C(242,238,252),Sub=C(150,140,176),Off=C(62,52,88) },
	Rose={ Window=C(28,18,22),Side=C(22,14,18),Panel=C(32,21,26),Card=C(38,25,31),Element=C(50,33,41),Hover=C(64,44,54),Border=C(11,6,9),Accent=C(255,120,170),Text=C(252,238,244),Sub=C(176,140,154),Off=C(82,58,70) },
	Onyx={ Window=C(10,10,10),Side=C(5,5,5),Panel=C(8,8,8),Card=C(14,14,14),Element=C(22,22,22),Hover=C(34,34,34),Border=C(0,0,0),Accent=C(255,255,255),Text=C(245,245,245),Sub=C(140,140,140),Off=C(42,42,42),OnAccent=C(10,10,10) },
	Emerald={ Window=C(14,24,19),Side=C(10,18,14),Panel=C(17,29,23),Card=C(21,36,28),Element=C(28,47,37),Hover=C(37,62,49),Border=C(5,11,8),Accent=C(52,211,153),Text=C(232,250,242),Sub=C(122,163,145),Off=C(40,66,54) },
	Toxic={ Window=C(12,18,10),Side=C(8,13,7),Panel=C(14,21,12),Card=C(18,27,15),Element=C(25,38,21),Hover=C(34,52,29),Border=C(3,6,2),Accent=C(166,255,0),Text=C(236,250,225),Sub=C(130,160,110),Off=C(38,58,32),OnAccent=C(10,18,0) },
	Noir={ Window=C(10,8,9),Side=C(5,4,5),Panel=C(8,6,7),Card=C(14,10,12),Element=C(23,17,20),Hover=C(36,26,31),Border=C(0,0,0),Accent=C(255,92,150),Text=C(250,240,245),Sub=C(150,125,136),Off=C(44,32,38) },
	Lagoon={ Window=C(8,20,30),Side=C(5,15,23),Panel=C(10,25,37),Card=C(13,31,45),Element=C(19,43,61),Hover=C(27,58,80),Border=C(2,8,13),Accent=C(34,230,222),Text=C(225,248,252),Sub=C(110,160,175),Off=C(30,60,78),OnAccent=C(4,24,30) },
}

for _,th in pairs(Themes) do
	local card,text=th.Card,th.Text
	local lum=0.299 * card.R + 0.587 * card.G + 0.114 * card.B
	th.Border=card:Lerp(text,lum > 0.5 and 0.3 or 0.38)
end

Themes.Dusk={
	Window=C(16,17,22),Side=C(22,23,31),Panel=C(16,17,22),Card=C(27,29,38),
	Element=C(38,41,53),Hover=C(51,52,61),Border=C(48,51,64),Accent=C(183,165,255),
	Text=C(246,246,250),Sub=C(174,179,198),Off=C(57,61,80),OnAccent=C(23,20,35),
}
for _,spec in ipairs({{"Alpine","131f2d","19293d","89ccff"},{"Ember","271919","352121","ff9364"},{"Lunar","1c192e","27233d","baa4ff"},{"Aurora","102324","163132","62e6c9"},{"Solar","201816","2c211e","ffad61"},{"Frost","101a29","19283b","93d9ff"},{"Sage","161e1b","222f29","a4e4b4"}}) do
	local th=table.clone(Themes.Dusk)
	th.Side=Color3.fromHex(spec[2])
	th.Window=th.Side:Lerp(Color3.new(),.25)
	th.Panel=th.Window
	th.Card=Color3.fromHex(spec[3])
	th.Accent=Color3.fromHex(spec[4])
	th.Element=th.Card:Lerp(th.Accent,.10)
	th.Hover=th.Card:Lerp(th.Accent,.18)
	th.Border=th.Card:Lerp(th.Text,.10)
	Themes[spec[1]]=th
end
local ThemeOrder={ "Dusk","Rose","Crimson","Onyx","Dark","Darker","Light","Aqua","Lagoon","Amethyst","Emerald","Toxic","Noir","Solar","Frost","Sage","Alpine","Ember","Lunar","Aurora" }

local artwork={}
local pictures={}
for i,name in ipairs({"Alpine","Ember","Lunar","Aurora"}) do
	local item={Title=name,Image="rbxassetid://80379644815216",Offset=Vector2.new((i-1)%2*512+2,math.floor((i-1)/2)*256+2),Size=Vector2.new(508,252),Color=Themes[name].Side}
	artwork[name]=item
	pictures[i]=item
end
local Kovarite={
	Version="2.2.2",
	Flags={},
	Options={},
	Toggles={},
	KeybindFrame={Visible=false},
	ThemeName="Dusk",
	ThemeOrder=table.clone(ThemeOrder),
	ToggleKeys={ Enum.KeyCode.Insert,Enum.KeyCode.RightShift },

	Windows={},
	_conns={},_glass={},_glassLayers={},_binds={},_paints={},_drops={},_configLists={},_tips={},_index={},_scrollers={},
	TipLength=16,
	ButtonTipLength=22,
	TitleCase=false,
	TextScale=1.12,
	ThemeSweep=true,
	BlurMode="Screen",
	BlurSize=16,
	_wipes={},
}

-- Obsidian-style percentage scaling used by migrated settings menus.
function Kovarite:SetDPIScale(percent)
	local multiplier=math.clamp((tonumber(percent) or 100)/100,0.5,2)
	for _,window in ipairs(self.Windows) do
		if window._scale then window._scale.Scale=multiplier end
	end
	self.DPIScale=math.round(multiplier*100)
	return self.DPIScale
end

local TitleSmall={
	a=true,an=true,the=true,["and"]=true,but=true,["or"]=true,nor=true,["for"]=true,so=true,yet=true,
	as=true,at=true,by=true,["in"]=true,of=true,off=true,on=true,per=true,to=true,up=true,
	via=true,vs=true,["if"]=true,
}
local function TC(s)
	s=tostring(s == nil and "" or s)
	if Kovarite.TitleCase == false then return s end
	local total=0
	for _ in s:gmatch("%S+") do total=total + 1 end
	local n,force=0,true
	return (s:gsub("%S+",function(w)
		n=n + 1
		local must=force or n == total
		force=w:find("[:?!]$") ~= nil
		if w:find("://",1,true) or w:find("@",1,true) or w:find("%a%.%a") then return w end
		local idx=0
		local slash=w:find("/",1,true) ~= nil
		return (w:gsub("[^%-/]+",function(part)
			idx=idx + 1
			if part:find("%u") then return part end
			local pre,c,rest=part:match("^(%p*)(%l)(.*)$")
			if not pre then return part end
			local core=part:lower():gsub("[^%a]","")
			if TitleSmall[core] and not (slash or (must and idx == 1)) then return part end
			return pre .. c:upper() .. rest
		end))
	end))
end

local T={ Font=Enum.Font.BuilderSansMedium,FontBold=Enum.Font.BuilderSansBold,FontBlack=Enum.Font.BuilderSansExtraBold }
for k,v in pairs(Themes.Dusk) do T[k]=v end
T.OnAccent=Themes.Dusk.OnAccent
Kovarite.Theme=T

local GLASS_KEYS={ Window=true,Side=true,Panel=true,Card=true,Element=true }
local Lighting=game:GetService("Lighting")
local GuiService=game:GetService("GuiService")

local GLASS={ Window=0.16,Side=0.26,Panel=0.34,Card=0.32,Element=0.38,Popup=0.1 }
local glassOn=false

local function glassAlpha(key,base)
	base=base or 0
	local g=T.Glass
	if key == "Hide" then return g and 1 or base end
	if not g or not g[key] then return base end
	return base + (1 - base) * g[key]
end
Kovarite.GlassAlpha=glassAlpha

local blurDOF

local function stopBlur()

	local fx=blurDOF
	blurDOF=nil

	if fx then
		local prop=fx:IsA("BlurEffect") and "Size" or "NearIntensity"
		pcall(function() TS:Create(fx,TweenInfo.new(0.2,Enum.EasingStyle.Quad),{ [prop]=0 }):Play() end)
		task.delay(0.25,function() pcall(function() fx:Destroy() end) end)
	end
end

local function startBlur()
	if blurDOF then return end

		local fx=Instance.new("BlurEffect")
		fx.Name="Kovarite_Blur"
		fx.Size=0
		pcall(function() fx.Parent=Lighting end)
		blurDOF=fx
		TS:Create(fx,TweenInfo.new(0.25,Enum.EasingStyle.Quad),{ Size=Kovarite.BlurSize or 16 }):Play()

end

local function updateBlur()
	local want=false
	if glassOn and Kovarite.GlassBlur == true then
		for _,w in ipairs(Kovarite.Windows) do
			if w.Visible and w._main and w._main.Parent then want=true break end
		end
	end
	if want then startBlur() else stopBlur() end
end
Kovarite.UpdateBlur=updateBlur

function Kovarite:SetBlurSize(v)
	self.BlurSize=math.clamp(tonumber(v) or 16,0,56)
	if blurDOF and blurDOF:IsA("BlurEffect") then blurDOF.Size=self.BlurSize end
end

function Kovarite:SetGlassBlur(v)
	self.GlassBlur=v and true or false
	updateBlur()
end

local IconAssets={
	["kovarite"]="rbxassetid://116061967761553",
	["activity"]="rbxassetid://10709752035",
	["align-justify"]="rbxassetid://10709759610",
	["aperture"]="rbxassetid://10709761813",
	["bell"]="rbxassetid://10709775704",
	["bookmark"]="rbxassetid://10709782154",
	["box"]="rbxassetid://10709782497",
	["camera"]="rbxassetid://10709789686",
	["check"]="rbxassetid://10709790644",
	["check-circle"]="rbxassetid://10709790387",
	["chevron-down"]="rbxassetid://10709790948",
	["chevron-right"]="rbxassetid://10709791437",
	["circle"]="rbxassetid://10709798174",
	["circle-dot"]="rbxassetid://10709797837",
	["clock"]="rbxassetid://10709805144",
	["cloud"]="rbxassetid://10709806740",
	["cloud-sun"]="rbxassetid://10709806631",
	["code"]="rbxassetid://10709810463",
	["compass"]="rbxassetid://10709811445",
	["contrast"]="rbxassetid://10709811939",
	["crosshair"]="rbxassetid://10709818534",
	["droplet"]="rbxassetid://10723344432",
	["eye"]="rbxassetid://10723346959",
	["film"]="rbxassetid://10723374981",
	["fingerprint"]="rbxassetid://10723375250",
	["focus"]="rbxassetid://10723377537",
	["folder-open"]="rbxassetid://10723386277",
	["grid"]="rbxassetid://10723404936",
	["headphones"]="rbxassetid://10723406165",
	["image"]="rbxassetid://10723415040",
	["info"]="rbxassetid://10723415903",
	["keyboard"]="rbxassetid://10723416765",
	["layers"]="rbxassetid://10723424505",
	["layout-dashboard"]="rbxassetid://10723424646",
	["link"]="rbxassetid://10723426722",
	["menu"]="rbxassetid://10734887784",
	["message-square"]="rbxassetid://10734888228",
	["minus"]="rbxassetid://10734896206",
	["monitor"]="rbxassetid://10734896881",
	["moon"]="rbxassetid://10734897102",
	["move"]="rbxassetid://10734900011",
	["music"]="rbxassetid://10734905958",
	["palette"]="rbxassetid://10734910430",
	["pen-tool"]="rbxassetid://10734919503",
	["play"]="rbxassetid://10734923549",
	["refresh-cw"]="rbxassetid://10734933222",
	["rotate-ccw"]="rbxassetid://10734940376",
	["save"]="rbxassetid://10734941499",
	["search"]="rbxassetid://10734943674",
	["settings"]="rbxassetid://10734950309",
	["sidebar"]="rbxassetid://10734954301",
	["sliders"]="rbxassetid://10734963400",
	["sliders-horizontal"]="rbxassetid://10734963191",
	["star"]="rbxassetid://10734966248",
	["sun"]="rbxassetid://10734974297",
	["sun-moon"]="rbxassetid://10734973999",
	["table"]="rbxassetid://10734976230",
	["user"]="rbxassetid://10747373176",
	["volume-2"]="rbxassetid://10747375679",
	["wand-2"]="rbxassetid://10747376349",
	["wind"]="rbxassetid://10747382750",
	["x"]="rbxassetid://10747384394",
	-- Expanded Lucide asset IDs from https://github.com/Snxdfer/Roblox-UI-Libraries/blob/main/rbxassetidIcons.lua
	["accessibility"]="rbxassetid://10709751939",
	["air-vent"]="rbxassetid://10709752131",
	["bell-ring"]="rbxassetid://10709775560",
	["bot"]="rbxassetid://10709782230",
	["building-2"]="rbxassetid://10709782939",
	["calendar"]="rbxassetid://10709789505",
	["calendar-check"]="rbxassetid://10709783474",
	["calendar-clock"]="rbxassetid://10709783577",
	["calendar-days"]="rbxassetid://10709783673",
	["car"]="rbxassetid://10709789810",
	["clipboard-check"]="rbxassetid://10709798443",
	["clipboard-list"]="rbxassetid://10709798792",
	["clock-3"]="rbxassetid://10709803989",
	["code-2"]="rbxassetid://10709807111",
	["copy"]="rbxassetid://10709812159",
	["database"]="rbxassetid://10709818996",
	["download"]="rbxassetid://10723344270",
	["file-check-2"]="rbxassetid://10723356100",
	["file-cog"]="rbxassetid://10723356830",
	["file-plus-2"]="rbxassetid://10723365766",
	["filter"]="rbxassetid://10723375128",
	["flag"]="rbxassetid://10723375890",
	["folder-cog"]="rbxassetid://10723385213",
	["gamepad-2"]="rbxassetid://10723395215",
	["gauge"]="rbxassetid://10723395708",
	["globe"]="rbxassetid://10723404337",
	["globe-2"]="rbxassetid://10723398002",
	["home"]="rbxassetid://10723407389",
	["image-plus"]="rbxassetid://10723414827",
	["landmark"]="rbxassetid://10723417608",
	["list-checks"]="rbxassetid://10734884548",
	["map-pin"]="rbxassetid://10734886004",
	["message-circle"]="rbxassetid://10734888000",
	["mouse-pointer-2"]="rbxassetid://10734898194",
	["network"]="rbxassetid://10734906975",
	["paintbrush"]="rbxassetid://10734910187",
	["rocket"]="rbxassetid://10734934585",
	["scan"]="rbxassetid://10734942565",
	["swords"]="rbxassetid://10734975692",
	["settings-2"]="rbxassetid://10734950020",
	["shield-check"]="rbxassetid://10734951367",
	["tag"]="rbxassetid://10734976528",
	["timer"]="rbxassetid://10734984606",
	["trash-2"]="rbxassetid://10747362241",
	["upload"]="rbxassetid://10747366434",
	["user-check"]="rbxassetid://10747371901",
	["user-cog"]="rbxassetid://10747372167",
	["users"]="rbxassetid://10747373426",
	["wifi"]="rbxassetid://10747382504",
	["wrench"]="rbxassetid://10747383470",
}
Kovarite.Icons=IconAssets
function Kovarite:RegisterIcon(name,asset)
	if type(name)~="string" or name=="" then return false end
	local key=string.lower(name):gsub("^lucide%-",""):gsub("_","-")
	if type(asset)=="number" then asset="rbxassetid://"..tostring(math.floor(asset)) end
	if type(asset)~="string" then return false end
	local valid=asset:match("^rbxassetid://%d+$") or asset:match("^rbxthumb://") or asset:match("^rbxasset://")
	if not valid then return false end
	IconAssets[key]=asset
	return true
end
local function resolveIcon(name)
	if type(name)=="number" then return "rbxassetid://"..name end
	if type(name)~="string" then return end
	if name:match("^rbxasset") or name:match("^rbxthumb:") then return name end
	return IconAssets[name:gsub("^lucide%-","")] or IconAssets["circle"]
end
function Kovarite:GetIcon(name) return resolveIcon(name) end

local function fs(n) return math.floor(n * (Kovarite.TextScale or 1) + 0.5) end

local function New(class,props,kids)
	local o=Instance.new(class)
	local raw=props and props.RawSize
	for k,v in pairs(props or {}) do
		if k == "RawSize" or k == "GlassKey" then
		elseif k == "TextSize" and type(v) == "number" and not raw then
			o[k]=fs(v)
		elseif type(v) == "string" and v:sub(1,1) == "$" and k:find("Color") then
			local key=v:sub(2)
			o[k]=T[key]
			table.insert(Kovarite._binds,{ o,k,key })
		else
			o[k]=v
		end
	end
	for _,c in ipairs(kids or {}) do c.Parent=o end
	local bg=props and props.BackgroundColor3
	if type(bg) == "string" and bg:sub(1,1) == "$" and o:IsA("GuiObject") and o.BackgroundTransparency < 1 then
		local key=props.GlassKey or bg:sub(2)
		if GLASS_KEYS[key] or key == "Popup" or key == "Hide" then
			local base=o.BackgroundTransparency
			table.insert(Kovarite._glass,{ o,base,key })
			if T.Glass then o.BackgroundTransparency=glassAlpha(key,base) end
		end
	end
	return o
end

local function Corner(r) return New("UICorner",{ CornerRadius=UDim.new(0,r <= 2 and r or math.floor(r * 1.5 + 0.5)) }) end
local function Stroke(key,t)
	return New("UIStroke",{ Color="$" .. (key or "Border"),Transparency=t or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border })
end

local function GlassLayer(parent,key,patches)
	local group=New("CanvasGroup",{
		Name="GlassLayer",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,
		ZIndex=0,Visible=T.Glass ~= nil,GroupTransparency=T.Glass and T.Glass[key] or 1,Parent=parent,
	})
	New("Frame",{
		Size=UDim2.fromScale(1,1),BackgroundColor3="$" .. key,GlassKey="Solid",BorderSizePixel=0,Parent=group,
	},{ Corner(8) })
	for _,p in ipairs(patches) do
		p.BackgroundColor3,p.GlassKey,p.BorderSizePixel,p.Parent="$" .. key,"Solid",0,group
		New("Frame",p)
	end
	table.insert(Kovarite._glassLayers,{ group,key })
	return group
end

local function List(pad)
	return New("UIListLayout",{ Padding=UDim.new(0,pad or 0),SortOrder=Enum.SortOrder.LayoutOrder })
end
local function Pad(l,t,r,b)
	return New("UIPadding",{ PaddingLeft=UDim.new(0,l),PaddingTop=UDim.new(0,t),PaddingRight=UDim.new(0,r),PaddingBottom=UDim.new(0,b) })
end

local function Tween(o,props,t)
	local tw=TS:Create(o,TweenInfo.new(Kovarite.ReducedMotion and 0 or t or 0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),props)
	tw:Play()
	return tw
end

local function Text(parent,text,props)
	local p={
		BackgroundTransparency=1,Text=text,Font=T.Font,TextSize=13,
		TextColor3="$Text",TextXAlignment=Enum.TextXAlignment.Left,Parent=parent,
	}
	for k,v in pairs(props or {}) do p[k]=v end
	return New("TextLabel",p)
end

local function Icon(parent,name,size,colorKey,props)
	local img=resolveIcon(name)
	local p={
		BackgroundTransparency=1,Size=UDim2.fromOffset(size,size),Image=img or "",
		ImageColor3="$" .. (colorKey or "Text"),Visible=img ~= nil,Parent=parent,
	}
	for k,v in pairs(props or {}) do p[k]=v end
	return New("ImageLabel",p)
end

local BadgeColors={
	BETA=Color3.fromRGB(255,184,76),
	HOT=Color3.fromRGB(255,92,92),
	FIXED=Color3.fromRGB(96,214,140),
}

local function textWidth(s,size,font)
	local ok,v=pcall(function()
		return TextService:GetTextSize(tostring(s),size,font,Vector2.new(1000,100)).X
	end)
	return ok and v or (#tostring(s) * size * 0.56)
end

local function Badge(parent,spec,solid)
	if not spec or spec == "" then return nil end
	local text,col=spec,nil
	if type(spec) == "table" then text,col=spec.Text or spec.Title or "",spec.Color end
	text=TC(string.lower(tostring(text)))
	if text == "" then return nil end
	col=col or BadgeColors[text:upper()]
	local w=math.ceil(textWidth(text,fs(9),T.FontBold)) + 12
	w=w + w % 2
	local frame=New("Frame",{
		AnchorPoint=Vector2.new(0,8 / 15),Size=UDim2.fromOffset(w,15),
		BackgroundColor3=solid and Color3.new(0,0,0) or (col or "$Accent"),
		BackgroundTransparency=solid and 0.35 or 0.86,Parent=parent,
	},{
		Corner(4),
		New("UIStroke",{ Color=col or "$Accent",Transparency=0.55,ApplyStrokeMode=Enum.ApplyStrokeMode.Border }),
	})
	Text(frame,text,{
		Position=UDim2.fromOffset(0,-1),Size=UDim2.fromScale(1,1),Font=T.FontBold,TextSize=9,TextColor3=col or "$Accent",
		TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,
	})
	return frame,w
end

local function attachBadge(label,badge,x0,cy)
	if not badge then return end
	local function place()
		local tw=textWidth(label.Text,label.TextSize,label.Font)
		badge.Position=UDim2.fromOffset(x0 + math.min(tw,label.AbsoluteSize.X) + 6,cy)
	end
	label:GetPropertyChangedSignal("AbsoluteSize"):Connect(place)
	place()
end

local function imageSrc(v)
	if type(v) == "number" then return "rbxassetid://" .. v end
	if type(v) ~= "string" or v == "" then return "" end
	if v:match("^%d+$") then return "rbxassetid://" .. v end
	return v
end

local function loadIcon(img,id)
	local src=resolveIcon(tonumber(id) or id)
	if not src then return false end
	img.Image=src
	return true
end

local function connect(signal,fn)
	local c=signal:Connect(fn)
	table.insert(Kovarite._conns,c)
	return c
end

local function isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
local function isMove(i) return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch end

local function cutText(s,max)
	s=tostring(s or "")
	max=max or Kovarite.TipLength or 16
	local len=utf8.len(s)
	if not len or len <= max then return s,false end
	return s:sub(1,utf8.offset(s,max + 1) - 1) .. "...",true
end

local function attachTip(label,full,noCut,max)
	local text=tostring(full or "")
	label.Text=text
	if label.TextTruncate == Enum.TextTruncate.None then
		label.TextTruncate=Enum.TextTruncate.AtEnd
	end

	table.insert(Kovarite._tips,{ label=label,text=text,cut=false })
end

local function inside(o,p)
	local a,s=o.AbsolutePosition,o.AbsoluteSize
	return p.X >= a.X and p.X <= a.X + s.X and p.Y >= a.Y and p.Y <= a.Y + s.Y
end

local function hoverable(label,p,ignoreCovered)
	if not inside(label,p) then return false end
	local o=label.Parent
	while o do
		if o:IsA("GuiObject") then
			if not o.Visible or (not ignoreCovered and o:GetAttribute("Covered")) then return false end
			if (o.ClipsDescendants or o:IsA("ScrollingFrame")) and not inside(o,p) then return false end
		elseif o:IsA("ScreenGui") and not o.Enabled then
			return false
		end
		o=o.Parent
	end
	return true
end

local function setupTooltip(gui)
	local tip=New("Frame",{
		Name="Tooltip",Visible=false,ZIndex=1000,AutomaticSize=Enum.AutomaticSize.XY,
		Size=UDim2.fromOffset(0,0),BackgroundColor3="$Element",GlassKey="Popup",BorderSizePixel=0,Parent=gui,
	},{ Corner(5),Stroke("Border",0.1),Pad(8,4,8,4) })
	local txt=Text(tip,"",{
		ZIndex=1001,AutomaticSize=Enum.AutomaticSize.XY,Size=UDim2.fromOffset(0,0),
		TextSize=12,TextWrapped=false,
	})

	local function place(pos)
		local vp=gui.AbsoluteSize
		local s=tip.AbsoluteSize
		local x=math.floor(math.min(pos.X + 14,vp.X - s.X - 4) + 0.5)
		local y=math.floor(pos.Y + 18 + 0.5)
		if y + s.Y > vp.Y - 4 then y=math.floor(pos.Y - s.Y - 8 + 0.5) end
		tip.Position=UDim2.fromOffset(math.max(x,4),math.max(y,4))
	end

	local lastPos=Vector2.zero
	local function update(pos)
		lastPos=pos
		local found
		for i=#Kovarite._tips,1,-1 do
			local t=Kovarite._tips[i]
			if not t.label.Parent then
				table.remove(Kovarite._tips,i)
			elseif not found and t.text ~= "" and (not t.needVisible or t.label.Visible) and hoverable(t.label,pos) and (t.cut or not t.label.TextFits) then
				found=t
			end
		end
		if found then
			if txt.Text ~= found.text then txt.Text=found.text end
			tip.Visible=true
			place(pos)
		else
			tip.Visible=false
		end
	end

	connect(UIS.InputChanged,function(i)
		if i.UserInputType == Enum.UserInputType.MouseMovement then
			lastPos=Vector2.new(i.Position.X,i.Position.Y)
			local now=os.clock()
			if now - (Kovarite._tipMove or 0) >= 0.03 then
				Kovarite._tipMove=now
				update(lastPos)
			end
		end
	end)

	connect(RunService.RenderStepped,function()
		if tip.Visible then
			local now=os.clock()
			if now - (Kovarite._tipLast or 0) >= 0.08 then
				Kovarite._tipLast=now
				update(lastPos)
			end
		end
	end)
end

local function safe(fn,...)
	if fn then
		local ok,err=pcall(fn,...)
		if not ok then warn("[Kovarite] " .. tostring(err)) end
	end
end

local ERROR_RED=Color3.fromRGB(255,92,92)
local function flashError(frame,rest)
	if not frame or not frame.Parent then return end
	frame.BackgroundColor3=ERROR_RED
	Tween(frame,{ BackgroundColor3=rest() },0.5)
end

local function keyName(k)
	if not k then return "None" end
	if k.EnumType == Enum.UserInputType then
		local n=k.Name:match("MouseButton(%d)")
		return n and ("Mouse " .. n) or k.Name
	end
	return k.Name
end

local function bindMatch(i,key)
	if not key then return false end
	if key.EnumType == Enum.KeyCode then return i.KeyCode == key end
	return i.UserInputType == key
end

function Kovarite:SetMenuKey(k)
	local keys={ Enum.KeyCode.Insert }
	if typeof(k) == "EnumItem" and k.EnumType == Enum.KeyCode and k ~= Enum.KeyCode.Insert then
		table.insert(keys,k)
	end
	self.ToggleKeys=keys
end

local THEME_TWEEN=TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)

local function isShown(inst,cache)
	local c=cache[inst]
	if c ~= nil then return c end
	local r
	if inst == game then
		r=true
	elseif not inst.Parent then
		r=false
	elseif inst:IsA("ScreenGui") then
		r=inst.Enabled
	elseif inst:IsA("GuiObject") and not inst.Visible then
		r=false
	else
		r=isShown(inst.Parent,cache)
	end
	cache[inst]=r
	return r
end

function Kovarite:_ApplyGlass()
	T.Glass=glassOn and GLASS or nil

	local gl,gw=self._glass,0
	for i=1,#gl do
		local g=gl[i]
		if g[1]:IsDescendantOf(game) then
			gw=gw + 1
			gl[gw]=g
			local to=glassAlpha(g[3],g[2])
			if g[1].BackgroundTransparency ~= to then
				TS:Create(g[1],THEME_TWEEN,{ BackgroundTransparency=to }):Play()
			end
		end
	end
	for i=#gl,gw + 1,-1 do gl[i]=nil end

	local ly,lw=self._glassLayers,0
	for i=1,#ly do
		local l=ly[i]
		if l[1]:IsDescendantOf(game) then
			lw=lw + 1
			ly[lw]=l
			l[1].Visible=glassOn
			if glassOn then TS:Create(l[1],THEME_TWEEN,{ GroupTransparency=GLASS[l[2]] }):Play() end
		end
	end
	for i=#ly,lw + 1,-1 do ly[i]=nil end

	updateBlur()
	local gt=self.Options._uiGlass or self.Options.glass
	if gt and gt.Set and gt.Get and gt:Get() ~= glassOn then pcall(gt.Set,gt,glassOn,true) end
	if self._glassPaint then pcall(self._glassPaint) end
end

function Kovarite:SetGlass(v)
	glassOn=v and true or false
	if self.OnGlassChanged then pcall(self.OnGlassChanged,glassOn) end
	self:_ApplyGlass()
	return glassOn
end

function Kovarite:GetGlass() return glassOn end

local THEME_SWEEP=0.9
local THEME_SNAP=0.14
local THEME_STEPS=120
local WHITE=Color3.new(1,1,1)

local function guiAnchor(inst)
	local g=inst
	while g and not g:IsA("GuiBase2d") do g=g.Parent end
	return g
end

local function sweepTime(f)
	f=math.clamp(f,0,1)
	return THEME_SWEEP * math.acos(1 - 2 * f) / math.pi
end

local function wipeable(inst,prop,wd)
	if wd < 16 or inst:FindFirstChildOfClass("UIGradient") then return false end
	if prop == "BackgroundColor3" then
		if not inst:IsA("GuiObject") or inst.BackgroundTransparency >= 0.99 then return false end
		if inst:IsA("ImageLabel") or inst:IsA("ImageButton") or inst:IsA("ViewportFrame") or inst:IsA("CanvasGroup") or inst:IsA("ScrollingFrame") or inst:IsA("TextBox") then return false end
		if (inst:IsA("TextLabel") or inst:IsA("TextButton")) and inst.Text ~= "" then return false end
		return true
	end
	return prop == "Color" and inst:IsA("UIStroke")
end

function Kovarite:_CancelWipes()
	local wipes=self._wipes
	for grad,w in pairs(wipes) do
		wipes[grad]=nil
		if grad.Parent then
			grad:Destroy()
			if w[1].Parent then w[1][w[2]]=w[3] end
		end
	end
end

function Kovarite:_RunSweep(gen,list,minX,span)
	if #list == 0 then return end
	local t0=os.clock()
	local conn
	conn=RunService.Heartbeat:Connect(function()
		if Kovarite._themeGen ~= gen then
			conn:Disconnect()
			return
		end
		local t=os.clock() - t0
		local f=t >= THEME_SWEEP and 1 or (1 - math.cos(math.pi * t / THEME_SWEEP)) / 2
		local bx=minX + span * f
		local pending=0
		for i=1,#list do
			local w=list[i]
			if not w.done then
				local inst=w.inst
				if not inst.Parent then
					w.done=true
				elseif bx >= w.x or f >= 1 then
					if not w.grad then
						local from=inst[w.prop]
						local grad=Instance.new("UIGradient")
						grad.Color=ColorSequence.new({
							ColorSequenceKeypoint.new(0,w.to),
							ColorSequenceKeypoint.new(0.499,w.to),
							ColorSequenceKeypoint.new(0.501,from),
							ColorSequenceKeypoint.new(1,from),
						})
						grad.Offset=Vector2.new(-0.5,0)
						inst[w.prop]=WHITE
						grad.Parent=inst
						w.grad=grad
						Kovarite._wipes[grad]={ inst,w.prop,from }
					end
					local o=math.clamp((bx - w.x) / w.wd,0,1)
					if o >= 1 or f >= 1 then
						Kovarite._wipes[w.grad]=nil
						w.grad:Destroy()
						inst[w.prop]=w.to
						w.done=true
					else
						w.grad.Offset=Vector2.new(o - 0.5,0)
						pending=pending + 1
					end
				else
					pending=pending + 1
				end
			end
		end
		if pending == 0 then conn:Disconnect() end
	end)
end

local function spawnBand(win)
	local main=win._main
	if win._band then win._band:Destroy() win._band=nil end
	local group=New("CanvasGroup",{
		Name="ThemeBand",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,
		GroupTransparency=1,ZIndex=500,Parent=main,
	},{ New("UICorner",{ CornerRadius=UDim.new(0,12) }) })
	local glow=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0,0),Size=UDim2.new(0,200,1,0),
		BackgroundColor3=T.Accent,BackgroundTransparency=0,BorderSizePixel=0,Parent=group,
	},{
		New("UIGradient",{
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,1),
				NumberSequenceKeypoint.new(0.3,0.94),
				NumberSequenceKeypoint.new(0.5,0.78),
				NumberSequenceKeypoint.new(0.7,0.97),
				NumberSequenceKeypoint.new(1,1),
			}),
		}),
	})
	New("Frame",{
		AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),Size=UDim2.new(0,2,1,0),
		BackgroundColor3=T.Accent,BackgroundTransparency=0,BorderSizePixel=0,Parent=glow,
	},{
		New("UIGradient",{
			Rotation=90,
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,1),
				NumberSequenceKeypoint.new(0.5,0.15),
				NumberSequenceKeypoint.new(1,1),
			}),
		}),
	})
	win._band=group
	TS:Create(group,TweenInfo.new(0.15,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{ GroupTransparency=0 }):Play()
	TS:Create(glow,TweenInfo.new(THEME_SWEEP,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{ Position=UDim2.fromScale(1,0) }):Play()
	task.delay(math.max(0,THEME_SWEEP - 0.1),function()
		if group.Parent then
			TS:Create(group,TweenInfo.new(0.3,Enum.EasingStyle.Sine,Enum.EasingDirection.In),{ GroupTransparency=1 }):Play()
		end
	end)
	task.delay(THEME_SWEEP + 0.45,function()
		if win._band == group then win._band=nil end
		if group.Parent then group:Destroy() end
	end)
end

function Kovarite:_AddPaint(fn,inst)
	table.insert(self._paints,{ fn,inst })
end

function Kovarite:SetTheme(name,instant)
	local th=type(name) == "string" and Themes[name]
	if not th then return false end
	self.ThemeName=name
	for _,w in ipairs(self.Windows) do
		if w._wall then w:_wall(name) end
	end
	for k,v in pairs(th) do T[k]=v end
	T.OnAccent=th.OnAccent or Color3.new(1,1,1)
	self:_ApplyGlass()

	self._themeGen=(self._themeGen or 0) + 1
	local gen=self._themeGen
	self._wipes=self._wipes or {}
	self:_CancelWipes()
	local animate=not instant and self.ThemeSweep ~= false and not self.ReducedMotion

	local minX,maxX,fixed=math.huge,-math.huge,false
	if animate then
		for _,win in ipairs(self.Windows) do
			local m=win._main
			if win.Visible and m and m.Parent and m.Visible then
				minX,maxX,fixed=m.AbsolutePosition.X,m.AbsolutePosition.X + m.AbsoluteSize.X,true
				break
			end
		end
	end

	local binds,cache,w=self._binds,{},0
	local jobs,paintJobs={},{}

	local function place(inst)
		local g=guiAnchor(inst)
		if not g then return nil,0 end
		local x,wd=g.AbsolutePosition.X,g.AbsoluteSize.X
		if not fixed then
			if x < minX then minX=x end
			if x + wd > maxX then maxX=x + wd end
		end
		return x,wd
	end

	for i=1,#binds do
		local b=binds[i]
		local inst=b[1]
		if inst:IsDescendantOf(game) then
			w=w + 1
			binds[w]=b
			local prop,to=b[2],T[b[3]]
			if inst[prop] ~= to then
				if animate and isShown(inst,cache) then
					local x,wd=place(inst)
					jobs[#jobs + 1]={ inst,prop,to,x,wd }
				elseif isShown(inst,cache) then
					TS:Create(inst,THEME_TWEEN,{ [prop]=to }):Play()
				else
					inst[prop]=to
				end
			end
		end
	end
	for i=#binds,w + 1,-1 do binds[i]=nil end

	local paints,pw=self._paints,0
	for i=1,#paints do
		local p=paints[i]
		if not p[2] or p[2]:IsDescendantOf(game) then
			pw=pw + 1
			paints[pw]=p
			if animate and p[2] and isShown(p[2],cache) then
				local x,wd=place(p[2])
				paintJobs[#paintJobs + 1]={ p[1],(x or 0) + wd * 0.5 }
			else
				pcall(p[1])
			end
		end
	end
	for i=#paints,pw + 1,-1 do paints[i]=nil end

	if animate and (#jobs > 0 or #paintJobs > 0) then
		local span=maxX - minX
		if span < 1 then span=1 end
		local buckets,order={},{}

		local function frac(x)
			if not x or x ~= x then return 0 end
			return math.clamp((x - minX) / span,0,1)
		end

		local function bucket(f)
			local step=math.floor(f * THEME_STEPS + 0.5)
			local bk=buckets[step]
			if not bk then
				bk={ jobs={},paints={} }
				buckets[step]=bk
				order[#order + 1]=step
			end
			return bk
		end

		local wipeList={}
		for i=1,#jobs do
			local j=jobs[i]
			local x,wd=j[4],j[5]
			local wiped=false
			if x and wipeable(j[1],j[2],wd) and sweepTime(frac(x + wd)) - sweepTime(frac(x)) >= 0.06 then
				wiped=true
				wipeList[#wipeList + 1]={ inst=j[1],prop=j[2],to=j[3],x=x,wd=wd }
			end
			if not wiped then
				local bk=bucket(frac((x or minX) + wd * 0.5))
				bk.jobs[#bk.jobs + 1]=j
			end
		end
		for i=1,#paintJobs do
			local bk=bucket(frac(paintJobs[i][2]))
			bk.paints[#bk.paints + 1]=paintJobs[i][1]
		end

		local snap=TweenInfo.new(THEME_SNAP,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
		for _,step in ipairs(order) do
			local bk=buckets[step]
			local function run()
				if Kovarite._themeGen ~= gen then return end
				for _,j in ipairs(bk.jobs) do
					if j[1].Parent then
						TS:Create(j[1],snap,{ [j[2]]=j[3] }):Play()
					end
				end
				for _,fn in ipairs(bk.paints) do pcall(fn) end
			end
			if step <= 0 then run() else task.delay(sweepTime(step / THEME_STEPS),run) end
		end

		self:_RunSweep(gen,wipeList,minX,span)

		for _,win in ipairs(self.Windows) do
			if win.Visible and win._main and win._main.Parent and win._main.Visible then
				pcall(spawnBand,win)
			end
		end
	end

	local dd=self.Options.theme
	if dd and dd.Set then pcall(dd.Set,dd,name,true) end
	return true
end

do
	local KEYS={ "Window","Side","Panel","Card","Element","Hover","Accent","Text","Sub","Off" }
	Kovarite.CustomOrder={}

	function Kovarite:AddTheme(name,def)
		if type(name) ~= "string" or name == "" or type(def) ~= "table" then return false end
		local order=self.CustomOrder
		local known=table.find(order,name) ~= nil
		if Themes[name] and not known then
			warn("[Kovarite] \"" .. name .. "\" is a built-in theme, pick another name.")
			return false
		end
		if not known and #order >= 7 then
			warn("[Kovarite] You can add a maximum of 7 custom themes. \"" .. name .. "\" was skipped.")
			return false
		end
		local th={}
		for _,k in ipairs(KEYS) do
			local v=def[k]
			th[k]=typeof(v) == "Color3" and v or Themes.Dark[k]
		end
		if typeof(def.OnAccent) == "Color3" then th.OnAccent=def.OnAccent end
		if typeof(def.Border) == "Color3" then
			th.Border=def.Border
		else
			local lum=0.299 * th.Card.R + 0.587 * th.Card.G + 0.114 * th.Card.B
			th.Border=th.Card:Lerp(th.Text,lum > 0.5 and 0.3 or 0.38)
		end
		Themes[name]=th
		if not known then order[#order + 1]=name end
		if not table.find(self.ThemeOrder,name) then table.insert(self.ThemeOrder,name) end
		if self.ThemeName == name or self._wantTheme == name then self:SetTheme(name,true) end
		return true
	end

	function Kovarite:AddThemes(map)
		if type(map) ~= "table" then return end
		local names={}
		for n in pairs(map) do names[#names + 1]=tostring(n) end
		table.sort(names)
		for _,n in ipairs(names) do self:AddTheme(n,map[n]) end
	end

	function Kovarite:_CustomPanel(ov,closeFn,items)
		local order=self.CustomOrder
		if #order == 0 then return end
		local panel=New("Frame",{
			Name="CustomPopup",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-372,0,58),Size=UDim2.fromOffset(200,0),
			AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",GlassKey="Popup",ZIndex=31,Parent=ov,
		},{ Corner(8),Stroke("Border",0),Pad(6,6,6,6),List(2) })
		local sc=New("UIScale",{ Scale=0.9,Parent=panel })
		Tween(sc,{ Scale=1 },0.14)
		local title=Text(panel,"Custom",{ Size=UDim2.new(1,0,0,24),Font=T.FontBold,TextSize=12,TextColor3="$Sub",ZIndex=32 })
		Pad(8,0,0,0).Parent=title
		for i,name in ipairs(order) do
			local th=Themes[name]
			if th then
				local active=Kovarite.ThemeName == name
				local item=New("TextButton",{
					Size=UDim2.new(1,0,0,34),BackgroundColor3="$Hover",BackgroundTransparency=active and 0.35 or 1,
					AutoButtonColor=false,Text="",ZIndex=32,LayoutOrder=i,Parent=panel,
				},{ Corner(6) })
				local chips=New("Frame",{
					AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,10,0.5,0),Size=UDim2.fromOffset(36,16),
					BackgroundTransparency=1,ZIndex=33,Parent=item,
				},{
					New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder }),
				})
				for _,c in ipairs({ th.Window,th.Hover,th.Accent }) do
					New("Frame",{
						Size=UDim2.fromOffset(10,16),BackgroundColor3=c,BorderSizePixel=0,ZIndex=33,Parent=chips,
					},{ Corner(3),New("UIStroke",{ Color=th.Border,Thickness=1 }) })
				end
				Text(item,name,{ Position=UDim2.fromOffset(58,0),Size=UDim2.new(1,-80,1,0),ZIndex=33 })
				local check=Icon(item,"check",14,"Accent",{
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),ZIndex=33,
					ImageTransparency=active and 0 or 1,
				})
				if items then items[name]={ btn=item,check=check } end
				item.MouseEnter:Connect(function() if Kovarite.ThemeName ~= name then Tween(item,{ BackgroundTransparency=0.6 }) end end)
				item.MouseLeave:Connect(function() if Kovarite.ThemeName ~= name then Tween(item,{ BackgroundTransparency=1 }) end end)
				item.MouseButton1Click:Connect(function()
					Kovarite:SetTheme(name)
					if closeFn then closeFn() end
				end)
			end
		end
	end
end

function Kovarite:Notify(o,duration)
	if not self.Gui or self._dead then return end
	if type(o)=="string" and type(duration)=="string" then o={Title=o,Content=duration,Duration=3}
	elseif type(o)=="string" then o={Title="Kovarite",Content=o,Duration=duration}
	else o=table.clone(o or {}) o.Content=o.Content or o.Description o.Duration=o.Duration or o.Time end
	if self._toast then self._toast:Destroy() end
	local w=math.min(322,self.Gui.AbsoluteSize.X-28)
	local f=New("Frame",{Name="Toast",AnchorPoint=Vector2.new(1,1),Size=UDim2.fromOffset(w,76),Position=UDim2.new(1,-16,1,90),
		ZIndex=200,BackgroundColor3=T.Card,ClipsDescendants=true,Parent=self.Gui},{Corner(8),Stroke("Border",0)})
	self._toast=f
	local accent=({Success=Color3.fromRGB(77,213,175),Error=Color3.fromRGB(255,114,136),Warning=Color3.fromRGB(244,175,68)})[o.Kind] or T.Accent
	local dot=New("Frame",{Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(30,30),BackgroundColor3=accent,BackgroundTransparency=.86,Parent=f},{Corner(8)})
	Icon(dot,o.Kind=="Success" and "check" or "bell",17,"Accent",{Position=UDim2.fromOffset(6,6),ImageColor3=accent})
	local titleLabel=Text(f,o.Title or "Kovarite",{Font=T.FontBold,Position=UDim2.fromOffset(52,8),Size=UDim2.new(1,-84,0,23),TextTruncate=Enum.TextTruncate.AtEnd})
	local contentLabel=Text(f,o.Content or "",{TextColor3=T.Sub,TextSize=12,TextWrapped=true,Position=UDim2.fromOffset(52,30),Size=UDim2.new(1,-62,0,34),TextYAlignment=Enum.TextYAlignment.Top})
	local x=New("TextButton",{Text="×",TextSize=20,BackgroundTransparency=1,TextColor3=T.Sub,Size=UDim2.fromOffset(28,30),Position=UDim2.new(1,-31,0,3),Parent=f})
	local progress=New("Frame",{Size=UDim2.new(1,0,0,2),Position=UDim2.new(0,0,1,-2),BackgroundColor3=accent,BorderSizePixel=0,Parent=f})
	local duration=math.max(.25,o.Duration or 3)
	Tween(f,{Position=UDim2.new(1,-16,1,-18)},.2)
	TS:Create(progress,TweenInfo.new(duration,Enum.EasingStyle.Linear),{Size=UDim2.fromOffset(0,2)}):Play()
	local function close()
		if not f.Parent then return end
		Tween(f,{Position=UDim2.new(1,-16,1,90)},.18)
		task.delay(.2,function() f:Destroy() end)
	end
	x.Activated:Connect(close)
	task.delay(duration,close)
	return {Destroy=close,ChangeTitle=function(_,v) titleLabel.Text=tostring(v) end,ChangeDescription=function(_,v) contentLabel.Text=tostring(v) end}
end
for _,method in {"Success","Info","Warning","Error"} do
	Kovarite[method]=function(self,title,content,duration)
		self:Notify({Title=title,Content=content,Duration=duration,Kind=method})
	end
end

local function uiScaleOf(o)
	local s=1
	while o do
		local u=o:FindFirstChildOfClass("UIScale")
		if u then s=s * u.Scale end
		o=o.Parent
	end
	return s
end

local function ensureScrollHook()
	if Kovarite._scrollHooked then return end
	Kovarite._scrollHooked=true
	connect(UIS.InputChanged,function(i)
		if not isMove(i) then return end
		local d=Kovarite._scrollDrag
		if d then
			d.dragTo(i.Position.Y)
			return
		end
		if i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local pos=Vector2.new(i.Position.X,i.Position.Y)
		for idx=#Kovarite._scrollers,1,-1 do
			local s=Kovarite._scrollers[idx]
			if not s.holder.Parent then
				table.remove(Kovarite._scrollers,idx)
			else
				local over=s.thumb.Visible and hoverable(s.sf,pos,s.ignoreCovered) or false
				if over ~= s.hover then
					s.hover=over
					s.refresh()
				end
			end
		end
	end)
	connect(UIS.InputEnded,function(i)
		local d=Kovarite._scrollDrag
		if d and isPress(i) then
			Kovarite._scrollDrag=nil
			d.drag=false
			d.refresh()
		end
	end)
end

local function Scroller(sf,ignoreCovered)
	sf.ScrollBarThickness=0
	local z=sf.ZIndex + 5
	local holder=New("Frame",{
		Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,
		AnchorPoint=sf.AnchorPoint,Position=sf.Position,Size=sf.Size,Visible=sf.Visible,
		ZIndex=z,Parent=sf.Parent,
	})
	local thumb=New("TextButton",{
		AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-3,0,0),Size=UDim2.new(0,4,0.2,0),
		BackgroundColor3="$Accent",BackgroundTransparency=1,Text="",AutoButtonColor=false,
		BorderSizePixel=0,Visible=false,ZIndex=z,Parent=holder,
	},{ Corner(2) })
	local s={
		sf=sf,holder=holder,thumb=thumb,hover=false,thumbHover=false,drag=false,
		last=0,token=0,cur=1,ignoreCovered=ignoreCovered,
	}

	local function metrics()
		local k=uiScaleOf(sf)
		return sf.AbsoluteWindowSize.Y / k,sf.AbsoluteCanvasSize.Y / k
	end

	function s.refresh()
		local win,canvas=metrics()
		local can=win > 0 and canvas > win + 1
		thumb.Visible=can
		if not can then return end
		local ratio=math.clamp(win / canvas,0.08,1)
		local frac=math.clamp(sf.CanvasPosition.Y / (canvas - win),0,1)
		thumb.Size=UDim2.new(0,4,ratio,0)
		thumb.Position=UDim2.new(1,-3,frac * (1 - ratio),0)
		local shown=s.hover or s.drag or s.thumbHover or (os.clock() - s.last) < 0.9
		local target=1
		if shown then target=(s.drag or s.thumbHover) and 0.1 or 0.45 end
		if s.cur ~= target then
			s.cur=target
			Tween(thumb,{ BackgroundTransparency=target },0.15)
		end
	end

	function s.dragTo(y)
		local win,canvas=metrics()
		local ratio=math.clamp(win / canvas,0.08,1)
		local free=holder.AbsoluteSize.Y * (1 - ratio)
		if free <= 0 or canvas <= win then return end
		local v=s.startPos + (y - s.startY) / free * (canvas - win)
		sf.CanvasPosition=Vector2.new(sf.CanvasPosition.X,math.clamp(v,0,canvas - win))
	end

	thumb.InputBegan:Connect(function(i)
		if isPress(i) then
			s.drag,s.startY,s.startPos=true,i.Position.Y,sf.CanvasPosition.Y
			Kovarite._scrollDrag=s
			s.refresh()
		end
	end)
	thumb.MouseEnter:Connect(function() s.thumbHover=true s.refresh() end)
	thumb.MouseLeave:Connect(function() s.thumbHover=false s.refresh() end)

	sf:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		s.last=os.clock()
		s.token=s.token + 1
		local mine=s.token
		s.refresh()
		task.delay(1,function() if s.token == mine then s.refresh() end end)
	end)
	sf:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(s.refresh)
	sf:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(s.refresh)
	for _,prop in ipairs({ "Position","Size","AnchorPoint","Visible" }) do
		sf:GetPropertyChangedSignal(prop):Connect(function() holder[prop]=sf[prop] end)
	end

	table.insert(Kovarite._scrollers,s)
	ensureScrollHook()
	task.defer(s.refresh)
	return s
end

local function Spinner(parent,size,props)
	local ring=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(size,size),BackgroundTransparency=1,
		Visible=false,Parent=parent,
	},{ Corner(math.ceil(size / 2)) })
	for k,v in pairs(props or {}) do ring[k]=v end
	local st=New("UIStroke",{ Color="$Accent",Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=ring })
	local grad=New("UIGradient",{
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.5,0.4),NumberSequenceKeypoint.new(1,1),
		}),
		Parent=st,
	})
	local conn
	local function spin(on)
		ring.Visible=on and true or false
		if on and not conn then
			conn=RunService.RenderStepped:Connect(function(dt) grad.Rotation=(grad.Rotation + 420 * dt) % 360 end)
			table.insert(Kovarite._conns,conn)
		elseif not on and conn then
			conn:Disconnect()
			conn=nil
		end
	end
	return ring,spin
end

local function Keycap(parent,props)
	local st=Stroke("Border",0.2)
	local frame=New("Frame",{
		AnchorPoint=Vector2.new(1,0.5),Size=UDim2.fromOffset(28,22),BackgroundColor3="$Element",Parent=parent,
	},{ Corner(5),st })
	for k,v in pairs(props or {}) do frame[k]=v end
	local label=Text(frame,"",{
		Size=UDim2.fromScale(1,1),Font=T.FontBold,TextSize=11,TextColor3="$Sub",
		TextXAlignment=Enum.TextXAlignment.Center,
	})
	local pulse=0
	local api={ Frame=frame }
	function api.set(text,listening)
		pulse=pulse + 1
		local mine=pulse
		label.Text=text
		local w=math.max(28,math.ceil(textWidth(text,fs(11),T.FontBold)) + 18)
		Tween(frame,{ Size=UDim2.fromOffset(w,22) },0.12)
		Tween(st,{ Color=listening and T.Accent or T.Border,Transparency=listening and 0 or 0.2 })
		Tween(label,{ TextColor3=listening and T.Accent or T.Sub,TextTransparency=0 },0.1)
		if listening then
			task.spawn(function()
				local dim=true
				while pulse == mine and frame.Parent do
					Tween(label,{ TextTransparency=dim and 0.6 or 0 },0.5)
					dim=not dim
					task.wait(0.5)
				end
			end)
		end
	end
	return api
end

local function lockable(host,o,obj,dropKey,onChange)
	local locked=false
	local shield=New("TextButton",{
		Name="Locked",Size=UDim2.fromScale(1,1),BackgroundColor3="$Card",BackgroundTransparency=1,
		Text="",AutoButtonColor=false,Active=true,Visible=false,ZIndex=9,Parent=host,
	},{ Corner(5) })

	local reason={ label=shield,text=tostring(o.LockedReason or ""),cut=true,needVisible=true }
	table.insert(Kovarite._tips,reason)
	function obj:SetLockedReason(text) reason.text=text ~= nil and tostring(text) or "" end

	function obj:SetLocked(v,why)
		if why ~= nil then reason.text=tostring(why) end
		locked=v and true or false
		if locked then
			local d=Kovarite._drops[dropKey or host]
			if d then pcall(d,false) end
			shield.Visible=true
			Tween(shield,{ BackgroundTransparency=0.45 },0.15)
		else
			shield.Visible=false
			shield.BackgroundTransparency=1
		end
		if onChange then onChange(locked) end
	end
	function obj:IsLocked() return locked end
	if o.Locked == true then obj:SetLocked(true) end
end

function Kovarite._toggleDrop(frame)
	for f,fn in pairs(Kovarite._drops) do
		if f == frame then fn() else fn(false) end
	end
end

local function makeDrop(f,h,bodyH)
	local open=false
	local function set(force)
		if force == nil then open=not open else open=force end
		Tween(f,{ Size=UDim2.new(1,0,0,open and (h + bodyH()) or h) },0.18)
		return open
	end
	Kovarite._drops[f]=set
	return set
end

local function Switch(props)
	props.BackgroundColor3=T.Off
	local st=Stroke("Border",0.4)
	local sw=New("Frame",props,{ Corner(10),st })
	local knob=New("Frame",{
		AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),Size=UDim2.fromOffset(14,14),
		BackgroundColor3=Color3.new(1,1,1),Parent=sw,
	},{ Corner(7) })
	return function(on)
		Tween(sw,{ BackgroundColor3=on and T.Accent or T.Off })
		Tween(knob,{ BackgroundColor3=on and T.OnAccent or Color3.new(1,1,1) })
		Tween(st,{ Color=on and T.Accent or T.Border })
		Tween(knob,{ Position=on and UDim2.new(1,-17,0.5,0) or UDim2.new(0,3,0.5,0) })
	end
end

local function Checkbox(props)
	if props.BackgroundColor3=="$Off" then props.BackgroundColor3=T.Off end
	local st=Stroke("Sub",0.5)
	local box=New("Frame",props,{ Corner(4),st })
	local mark=New("ImageLabel",{
		AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(14,14),
		BackgroundTransparency=1,Image=resolveIcon("check") or "",ImageColor3="$OnAccent",
		ImageTransparency=1,Parent=box,
	})
	return function(on)
		Tween(box,{ BackgroundColor3=on and T.Accent or T.Card })
		Tween(st,{ Transparency=on and 1 or 0.5 })
		Tween(mark,{ ImageTransparency=on and 0 or 1 })
	end
end

local function Elements(self,getParent)
	local function hgt(o) return (o.Description and o.Description ~= "") and 58 or 34 end

	local function row(h)
		return New("Frame",{
			Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,ClipsDescendants=true,Parent=getParent(),
		})
	end

	local function index(title,desc,frame)
		local ctx=self._ctx
		if ctx and title and title ~= "" then
			table.insert(Kovarite._index,{ title=TC(title),desc=desc,frame=frame,ctx=ctx })
		end
	end

	local function head(f,o,rpad,h,static)
		local d=h > 40
		local badge,bw=Badge(f,o.Badge)
		local label=Text(f,TC(o.Title or o.Name or ""),{
			Position=UDim2.fromOffset(0,d and 6 or 0),Size=UDim2.new(1,-(rpad + (bw and (bw + 6) or 0)),0,d and 28 or 34),
			TextColor3=static and T.Sub or "$Sub",TextTruncate=Enum.TextTruncate.AtEnd,
		})
		attachTip(label,TC(o.Title or o.Name or ""))
		attachBadge(label,badge,0,20)
		index(o.Title or o.Name,o.Description,f)
		if d then
			attachTip(Text(f,o.Description,{
				Position=UDim2.fromOffset(0,36),Size=UDim2.new(1,-rpad,0,14),TextSize=11,
				TextColor3="$Sub",TextTransparency=0.05,TextTruncate=Enum.TextTruncate.AtEnd,
			}),o.Description,true)
		end
		return label
	end

	local function right(f,w,ht,props)
		local p={ AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-1,0,17),Size=UDim2.fromOffset(w,ht),Parent=f }
		for k,v in pairs(props or {}) do p[k]=v end
		return p
	end

	local function register(flag,obj,value)
		if flag then
			Kovarite.Flags[flag]=value
			Kovarite.Options[flag]=obj
		end
	end

	local function inlinePopup(f,width)
		local api={ open=false }
		local menu={}
		local holder=New("Frame",{
			Name="InlinePopup",Size=UDim2.fromOffset(width,0),AutomaticSize=Enum.AutomaticSize.Y,
			BackgroundColor3="$Card",GlassKey="Popup",Visible=false,Active=true,ZIndex=31,Parent=f,
		},{ Corner(6),Stroke("Border",0),Pad(8,8,8,8),List(6) })
		local pscale=New("UIScale",{ Scale=1,Parent=holder })
		menu._inline=true
		Elements(menu,function() return holder end)
		api.Menu,api.Holder=menu,holder

		local conns,catcher={},nil
		local function close()
			if not api.open then return end
			api.open=false
			for _,c in ipairs(conns) do c:Disconnect() end
			conns={}
			Kovarite._toggleDrop(nil)
			if catcher then catcher:Destroy() catcher=nil end
			Tween(pscale,{ Scale=0.96 },0.1)
			task.delay(0.1,function()
				if not api.open then
					holder.Visible=false
					holder.Parent=f
				end
			end)
			if api.onToggle then api.onToggle(false) end
		end
		api.close=close

		function api.toggle(anchor)
			if api.open then close() return end
			local root=f
			while root.Parent and not root.Parent:IsA("ScreenGui") do root=root.Parent end
			local sc=root:FindFirstChildOfClass("UIScale")
			if not (root.Parent and sc) then return end
			Kovarite._toggleDrop(nil)
			api.open=true
			holder.Parent=root
			pscale.Scale=0.96
			holder.Visible=true
			catcher=New("TextButton",{
				Name="InlineCatcher",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),
				BackgroundTransparency=1,BorderSizePixel=0,Text="",AutoButtonColor=false,ZIndex=30,Parent=root,
			})
			Tween(catcher,{ BackgroundTransparency=0.4 },0.15)
			catcher.InputBegan:Connect(function(i)
				if not isPress(i) then return end
				if inside(holder,Vector2.new(i.Position.X,i.Position.Y)) then return end
				close()
			end)

			local function place()
				if not api.open then return end
				holder.AnchorPoint=Vector2.new(0.5,0.5)
				holder.Position=UDim2.fromScale(0.5,0.5)
			end
			table.insert(conns,root:GetPropertyChangedSignal("Visible"):Connect(function()
				if not root.Visible then close() end
			end))
			place()
			task.defer(place)
			Tween(pscale,{ Scale=1 },0.14)
			if api.onToggle then api.onToggle(true) end
		end
		return api
	end

	local function inlineExtras(f,o,obj,boxW)
		local slot=0
		local function button(bg)
			local rightX=4 + boxW + 8 + slot * 28
			slot=slot + 1
			return New("TextButton",{
				AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-rightX,0,17),Size=UDim2.fromOffset(22,22),
				BackgroundColor3=bg or "$Element",Text="",AutoButtonColor=false,ZIndex=2,Parent=f,
			},{ Corner(5),Stroke("Border",0.3) })
		end

		if o.Options ~= nil then
			local pop=inlinePopup(f,tonumber(o.OptionsWidth) or 340)
			Text(pop.Holder,TC(o.OptionsTitle or ((o.Title or o.Name or "Options") .. " Options")),{
				Size=UDim2.new(1,0,0,20),Font=T.FontBold,TextSize=12,TextColor3="$Sub",
				TextTruncate=Enum.TextTruncate.AtEnd,
			})
			if type(o.Options) == "function" then
				safe(o.Options,pop.Menu)
			elseif type(o.Options) == "table" then
				for _,e in ipairs(o.Options) do
					local kind=e.Type or "Toggle"
					local fn=pop.Menu["Add" .. kind]
					if fn then fn(pop.Menu,e) else warn("[Kovarite] Unknown options element type \"" .. tostring(kind) .. "\"") end
				end
			end

			local b=button()
			local mark=Icon(b,"settings",14,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3 })
			if not mark.Visible then
				mark:Destroy()
				mark=Text(b,"...",{
					Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,Font=T.FontBold,
					TextColor3="$Sub",ZIndex=3,
				})
			end
			local prop=mark:IsA("ImageLabel") and "ImageColor3" or "TextColor3"
			local isOpen,hover=false,false
			local function paint()
				Tween(b,{ BackgroundColor3=(hover or isOpen) and T.Hover or T.Element },0.1)
				Tween(mark,{ [prop]=isOpen and T.Accent or (hover and T.Text or T.Sub) },0.1)
			end
			b.MouseEnter:Connect(function() hover=true paint() end)
			b.MouseLeave:Connect(function() hover=false paint() end)
			pop.onToggle=function(v) isOpen=v hover=false paint() end
			b.MouseButton1Click:Connect(function() pop.toggle(b) end)
			Kovarite:_AddPaint(paint,f)
			obj.Menu=pop.Menu
		end

		if o.Color ~= nil then
			local cs=type(o.Color) == "table" and o.Color or { Default=typeof(o.Color) == "Color3" and o.Color or nil }
			local pop=inlinePopup(f,tonumber(cs.Width) or 260)
			local sw=button(cs.Default or T.Accent)
			local picker=pop.Menu:AddColorPicker({
				Title=cs.Title or "Color",Flag=cs.Flag,Default=cs.Default,DefaultAlpha=cs.DefaultAlpha,Popup=false,
				Rainbow=cs.Rainbow,RainbowSpeed=cs.RainbowSpeed,RainbowCallback=cs.RainbowCallback,
				Callback=function(c,a)
					sw.BackgroundColor3=c
					safe(cs.Callback,c,a)
				end,
			})
			sw.BackgroundColor3=picker:Get()
			sw.MouseButton1Click:Connect(function()
				pop.toggle(sw)
				if pop.open then picker:Expand(true) end
			end)
			obj.ColorPicker=picker
		end
	end

	function self:AddTitle(text)
		local l=Text(getParent(),TC(text),{ Size=UDim2.new(1,0,0,26),Font=T.FontBold,TextSize=15 })
		return { Set=function(_,s) l.Text=TC(s) end }
	end

	function self:AddDivider()
		New("Frame",{ Size=UDim2.new(1,0,0,1),BackgroundColor3="$Border",BackgroundTransparency=0.3,BorderSizePixel=0,Parent=getParent() })
	end

	function self:AddLabel(text)
		local l=Text(getParent(),text,{ Size=UDim2.new(1,0,0,20),TextColor3="$Sub",TextSize=12 })
		return { Set=function(_,s) l.Text=s end }
	end

	function self:AddParagraph(o)
		local f=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Element",Parent=getParent(),
		},{ Corner(5),Stroke("Border",0.3),Pad(12,10,12,12),List(4) })
		local title=Text(f,TC(o.Title or ""),{ Size=UDim2.new(1,0,0,18),Font=T.FontBold })
		local body=Text(f,o.Content or "",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
			TextColor3="$Sub",TextSize=12,TextYAlignment=Enum.TextYAlignment.Top,
		})
		return { Set=function(_,t,c) title.Text=t and TC(t) or title.Text body.Text=c or body.Text end }
	end

	function self:AddButton(o)
		local d=o.Description and o.Description ~= ""
		local h=d and 60 or 34
		local holdTime=o.HoldTime or (type(o.Hold) == "number" and o.Hold) or (o.Hold and 1.2) or nil
		if holdTime then holdTime=math.max(holdTime,0.2) end
		local f=New("Frame",{
			Size=UDim2.new(1,0,0,h),BackgroundColor3="$Element",ClipsDescendants=true,Parent=getParent(),
		},{ Corner(5),Stroke("Border",0.3) })
		local fill
		if holdTime then
			fill=New("Frame",{
				Name="HoldFill",Size=UDim2.new(0,0,1,0),BackgroundColor3="$Accent",BackgroundTransparency=0.72,
				BorderSizePixel=0,ZIndex=0,Parent=f,
			},{ Corner(5) })
		end
		local badge,bw=Badge(f,o.Badge)
		local btnLabel=Text(f,TC(o.Title or o.Name or ""),{
			Position=UDim2.fromOffset(12,d and 10 or 0),Size=UDim2.new(1,-(40 + (bw and (bw + 6) or 0)),0,d and 18 or h),
			TextTruncate=Enum.TextTruncate.AtEnd,
		})
		attachTip(btnLabel,TC(o.Title or o.Name or ""),false,Kovarite.ButtonTipLength)
		attachBadge(btnLabel,badge,12,d and 19 or h / 2)
		index(o.Title or o.Name,o.Description,f)
		if d then
			attachTip(Text(f,o.Description,{
				Position=UDim2.fromOffset(12,32),Size=UDim2.new(1,-44,0,16),TextSize=12,
				TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,
			}),o.Description,true)
		end
		local chevron=Icon(f,o.Icon or (holdTime and "fingerprint" or "chevron-right"),14,"Sub",{ AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0) })
		local ring,spin=Spinner(f,14,{ Position=UDim2.new(1,-17,0.5,0) })
		local b=New("TextButton",{ Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",Parent=f })

		local obj,loading,auto={},false,false
		function obj:SetLoading(v)
			loading=v and true or false
			spin(loading)
			Tween(chevron,{ ImageTransparency=loading and 1 or 0 },0.12)
			Tween(btnLabel,{ TextTransparency=loading and 0.45 or 0 },0.12)
			Tween(f,{ BackgroundColor3=T.Element },0.12)
		end
		function obj:IsLoading() return loading end

		local hovered=false
		b.MouseEnter:Connect(function() hovered=true if not loading then Tween(f,{ BackgroundColor3=T.Hover }) end end)
		b.MouseLeave:Connect(function() hovered=false Tween(f,{ BackgroundColor3=T.Element }) end)
		local function activate()
			f.BackgroundColor3=T.Accent
			Tween(f,{ BackgroundColor3=T.Hover },0.35)
			if not o.Callback then return end
			local done=false
			task.spawn(function()
				local ok,err=pcall(o.Callback)
				if not ok then warn("[Kovarite] " .. tostring(err)) end
				done=true
				if auto then
					auto=false
					obj:SetLoading(false)
				end
				if not ok then flashError(f,function() return hovered and T.Hover or T.Element end) end
			end)
			task.delay(0.15,function()
				if not done and not loading then
					auto=true
					obj:SetLoading(true)
				end
			end)
		end

		if holdTime then
			local holding,holdId,holdTween=false,0,nil
			local function cancelHold()
				if not holding then return end
				holding=false
				holdId=holdId + 1
				if holdTween then holdTween:Cancel() holdTween=nil end
				Tween(fill,{ Size=UDim2.new(0,0,1,0) },0.25)
			end
			b.InputBegan:Connect(function(i)
				if not isPress(i) or holding or loading or (obj.IsLocked and obj:IsLocked()) then return end
				holding=true
				holdId=holdId + 1
				local id=holdId
				fill.BackgroundTransparency=0.72
				fill.Size=UDim2.new(0,0,1,0)
				local tw=TS:Create(fill,TweenInfo.new(holdTime,Enum.EasingStyle.Linear),{ Size=UDim2.new(1,0,1,0) })
				holdTween=tw
				tw.Completed:Connect(function(state)
					if state ~= Enum.PlaybackState.Completed or not holding or holdId ~= id then return end
					holding=false
					holdTween=nil
					Tween(fill,{ BackgroundTransparency=1 },0.3)
					task.delay(0.35,function()
						if holdId == id and not holding then
							fill.Size=UDim2.new(0,0,1,0)
							fill.BackgroundTransparency=0.72
						end
					end)
					activate()
				end)
				tw:Play()
			end)
			b.InputEnded:Connect(function(i) if isPress(i) then cancelHold() end end)
			b.MouseLeave:Connect(cancelHold)
		else
			b.MouseButton1Click:Connect(function()
				if loading or (obj.IsLocked and obj:IsLocked()) then return end
				activate()
			end)
		end
		if o.Loading then obj:SetLoading(true) end
		lockable(f,o,obj)
		return obj
	end

	function self:AddToggle(o)
		local h=hgt(o)
		local f=row(h)
		local hasBind=o.Keybind ~= nil or o.Bind == true
		local boxW=o.Style == "Switch" and 34 or 20
		local extraW=(o.Options ~= nil and 28 or 0) + (o.Color ~= nil and 28 or 0)
		local label=head(f,o,boxW + 14 + extraW + (hasBind and 100 or 0),h,true)
		local paintBox
		if o.Style == "Switch" then
			paintBox=Switch(right(f,34,18,{ BackgroundColor3="$Off" }))
		else
			paintBox=Checkbox(right(f,20,20,{ BackgroundColor3="$Card" }))
		end
		local obj,state={},false
		local function paint()
			paintBox(state)
			Tween(label,{ TextColor3=state and T.Text or T.Sub })
		end
		function obj:Set(v,silent)
			state=v and true or false
			paint()
			if o.Flag then Kovarite.Flags[o.Flag]=state end
			if not silent then safe(o.Callback,state) end
		end
		function obj:Get() return state end
		New("TextButton",{ Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",Parent=f }).MouseButton1Click:Connect(function()
			obj:Set(not state)
		end)

		if hasBind then
			local key,listening=o.Keybind,false
			local mode=o.KeyMode or "Toggle"
			local cap=Keycap(f,{ Position=UDim2.new(1,-(4 + boxW + 10 + extraW),0,17) })
			local btn=New("TextButton",{
				AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(4 + boxW + 10 + extraW),0,17),Size=UDim2.fromOffset(92,26),
				BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=2,Parent=f,
			})
			local function paintKey()
				cap.set(listening and "Press a key..." or keyName(key),listening)
			end
			local function setKey(k)
				key,listening=k,false
				Kovarite._listening=false
				paintKey()
				if o.Flag then Kovarite.Flags[o.Flag .. "_key"]=k end
			end
			function obj:SetKey(k) setKey(k) end
			function obj:GetKey() return key end
			btn.MouseButton1Click:Connect(function() listening=not listening Kovarite._listening=listening paintKey() end)
			connect(UIS.InputBegan,function(i,gp)
				if listening then
					local t=i.UserInputType
					if t == Enum.UserInputType.Keyboard then
						setKey(i.KeyCode ~= Enum.KeyCode.Escape and i.KeyCode or nil)
					elseif t == Enum.UserInputType.MouseButton2 or t == Enum.UserInputType.MouseButton3 then
						setKey(t)
					end
					return
				end
				if gp or obj:IsLocked() or not bindMatch(i,key) then return end
				if mode == "Hold" then obj:Set(true) else obj:Set(not state) end
			end)
			connect(UIS.InputEnded,function(i)
				if mode == "Hold" and state and bindMatch(i,key) then obj:Set(false) end
			end)
			Kovarite._keybinds=Kovarite._keybinds or {}
			table.insert(Kovarite._keybinds,{ name=TC(o.Title or o.Name or ""),frame=f,key=function() return key end,mode=function() return mode end,state=function() return state end })
			Kovarite:_AddPaint(paintKey,f)
			if o.Flag then
				register(o.Flag .. "_key",{ Set=function(_,k) setKey(k) end,Get=function() return key end },key)
			end
			paintKey()
		end

		Kovarite:_AddPaint(paint,f)
		register(o.Flag,obj,false)
		obj:Set(o.Default or false,true)
		if o.Color ~= nil or o.Options ~= nil then inlineExtras(f,o,obj,boxW) end
		lockable(f,o,obj)
		return obj
	end

	function self:AddSlider(o)
		local min,max,inc=o.Min or 0,o.Max or 100,o.Increment or 1
		local h=hgt(o)
		local f=row(h)
		local hasToggle=o.Toggle == true

		local barW=math.max(30,tonumber(o.BarWidth) or (hasToggle and 52 or 96))
		local barX=hasToggle and 48 or 8
		local label=head(f,o,barX + barW + 14 + 44 + 8,h)

		local val=New("TextBox",right(f,44,20,{
			Position=UDim2.new(1,-(barX + barW + 14),0,17),BackgroundTransparency=1,Text="",Font=T.Font,TextSize=12,
			TextColor3="$Text",TextXAlignment=Enum.TextXAlignment.Right,ClearTextOnFocus=false,ClipsDescendants=true,
		}))
		local bar=New("Frame",right(f,barW,5,{ BackgroundColor3="$Off",Position=UDim2.new(1,-barX,0,17) }),{ Corner(3) })
		local fill=New("Frame",{ Size=UDim2.fromScale(0,1),BackgroundColor3="$Accent",BorderSizePixel=0,Parent=bar },{ Corner(4) })
		local thumb=New("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(1,.5),Size=UDim2.fromOffset(12,12),BackgroundColor3="$Text",Parent=fill},{Corner(8)})
		local obj,value,dragging={},min,false
		function obj:Set(v,silent)
			v=math.clamp(math.floor(v / inc + 0.5) * inc,min,max)
			v=math.floor(v * 10000 + 0.5) / 10000
			value=v
			local a=(max == min) and 0 or (v - min) / (max - min)
			Tween(fill,{ Size=UDim2.fromScale(a,1) },0.06)
			val.Text=tostring(v) .. (o.Suffix or "")
			if o.Flag then Kovarite.Flags[o.Flag]=v end
			if not silent then safe(o.Callback,v) end
		end
		function obj:Get() return value end

		local toggled=o.ToggleDefault == true
		local paintSw
		local function paintToggle()
			if not hasToggle then return end
			paintSw(toggled)
			Tween(fill,{ BackgroundTransparency=toggled and 0 or 0.65 })
			Tween(val,{ TextTransparency=toggled and 0 or 0.4 })
		end
		local tflag=o.ToggleFlag or (o.Flag and (o.Flag .. "_enabled"))
		function obj:SetToggle(v,silent)
			toggled=v and true or false
			paintToggle()
			if tflag then Kovarite.Flags[tflag]=toggled end
			if not silent then safe(o.ToggleCallback,toggled) end
		end
		function obj:GetToggle() return toggled end
		if hasToggle then
			paintSw=Switch(right(f,34,18,{ BackgroundColor3="$Off" }))
			New("TextButton",{
				AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-2,0,17),Size=UDim2.fromOffset(42,28),
				BackgroundTransparency=1,Text="",Parent=f,
			}).MouseButton1Click:Connect(function() obj:SetToggle(not toggled) end)
			Kovarite:_AddPaint(paintToggle,f)
			if tflag then
				register(tflag,{ Set=function(_,v,silent) obj:SetToggle(v,silent) end,Get=function() return toggled end },toggled)
			end
		end

		local fineF=o.FineFactor or 0.1
		local fine,anchorX,anchorV=false,0,0
		local function fromMouse(x)
			if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl) then
				if not fine then fine,anchorX,anchorV=true,x,value end
				obj:Set(anchorV + (x - anchorX) / bar.AbsoluteSize.X * (max - min) * fineF)
			else
				fine=false
				obj:Set(min + (max - min) * math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,0,1))
			end
		end
		local resetTo=o.Default or min
		local hit=New("TextButton",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(barX - 2),0,17),Size=UDim2.fromOffset(barW + 12,28),
			BackgroundTransparency=1,Text="",Parent=f,
		})
		local preferred=barW
		local function fitBar()
			local width=f.AbsoluteSize.X
			barW=math.max(32,math.min(preferred,width-150-barX))
			bar.Size=UDim2.fromOffset(barW,5)
			hit.Size=UDim2.fromOffset(barW+10,28)
			label.Size=UDim2.new(1,-(barX+barW+60),0,label.Size.Y.Offset)
			val.Position=UDim2.new(1,-(barX+barW+12),0,17)
		end
		f:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitBar)
		fitBar()
		hit.MouseEnter:Connect(function() Tween(thumb,{Size=UDim2.fromOffset(15,15)},.1) end)
		hit.MouseLeave:Connect(function() Tween(thumb,{Size=UDim2.fromOffset(12,12)},.1) end)
		hit.InputBegan:Connect(function(i) if isPress(i) then dragging,fine=true,false fromMouse(i.Position.X) end end)

		hit.MouseButton2Click:Connect(function() obj:Set(resetTo) end)
		val.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton2 then val:ReleaseFocus() obj:Set(resetTo) end
		end)
		val.Focused:Connect(function()
			val.Text=tostring(value)
			Tween(val,{ TextColor3=T.Text },0.1)
			task.defer(function() val.SelectionStart=1 val.CursorPosition=#val.Text + 1 end)
		end)
		val.FocusLost:Connect(function()
			Tween(val,{ TextColor3=T.Sub },0.1)
			local n=tonumber(val.Text:gsub(",","."):match("-?%d+%.?%d*"))
			if n then obj:Set(n) else obj:Set(value,true) end
		end)
		connect(UIS.InputChanged,function(i) if dragging and (i==dragging or i.UserInputType==Enum.UserInputType.MouseMovement and dragging.UserInputType==Enum.UserInputType.MouseButton1) then fromMouse(i.Position.X) end end)
		connect(UIS.InputEnded,function(i) if isPress(i) then dragging=false end end)
		register(o.Flag,obj,min)
		obj:Set(o.Default or min,true)
		obj:SetToggle(toggled,true)
		lockable(f,o,obj,nil,function(l) val.TextEditable=not l end)
		return obj
	end

	function self:AddNumberInput(o)
		local min,max,inc=o.Min or 0,o.Max or 100,o.Increment or 1
		local h=hgt(o)
		local f=row(h)
		head(f,o,150,h)
		local frame=New("Frame",right(f,132,26,{ BackgroundColor3="$Element" }),{ Corner(4),Stroke("Border",0.3) })
		local function stepper(text,pos)
			local b=New("TextButton",{
				Position=pos,Size=UDim2.fromOffset(26,26),BackgroundTransparency=1,Text=text,
				Font=T.FontBold,TextSize=15,TextColor3="$Sub",AutoButtonColor=false,Parent=frame,
			})
			b.MouseEnter:Connect(function() Tween(b,{ TextColor3=T.Accent },0.1) end)
			b.MouseLeave:Connect(function() Tween(b,{ TextColor3=T.Sub },0.1) end)
			return b
		end
		local minus=stepper("-",UDim2.fromOffset(0,0))
		local plus=stepper("+",UDim2.new(1,-26,0,0))
		local box=New("TextBox",{
			Position=UDim2.fromOffset(26,0),Size=UDim2.new(1,-52,1,0),BackgroundTransparency=1,Text="",
			Font=T.Font,TextSize=11,TextColor3="$Text",ClearTextOnFocus=false,ClipsDescendants=true,Parent=frame,
		})
		local obj,value,gen={},min,0
		function obj:Set(v,silent)
			v=math.clamp(math.floor((tonumber(v) or min) / inc + 0.5) * inc,min,max)
			v=math.floor(v * 10000 + 0.5) / 10000
			value=v
			box.Text=tostring(v) .. (o.Suffix or "")
			if o.Flag then Kovarite.Flags[o.Flag]=v end
			if not silent then safe(o.Callback,v) end
		end
		function obj:Get() return value end
		local function stepSize()
			return inc * (UIS:IsKeyDown(Enum.KeyCode.LeftShift) and 10 or 1)
		end
		local function press(dir)
			if obj:IsLocked() then return end
			gen=gen + 1
			local my=gen
			obj:Set(value + dir * stepSize())
			task.spawn(function()
				task.wait(0.4)
				while gen == my and f.Parent do
					obj:Set(value + dir * stepSize())
					task.wait(0.06)
				end
			end)
		end
		minus.InputBegan:Connect(function(i) if isPress(i) then press(-1) end end)
		plus.InputBegan:Connect(function(i) if isPress(i) then press(1) end end)
		connect(UIS.InputEnded,function(i) if isPress(i) then gen=gen + 1 end end)
		box.Focused:Connect(function() box.Text=tostring(value) end)
		box.FocusLost:Connect(function()
			local n=tonumber((box.Text:gsub(",","."):match("-?%d+%.?%d*")))
			if n then obj:Set(n) else obj:Set(value,true) end
		end)
		register(o.Flag,obj,min)
		obj:Set(o.Default or min,true)
		lockable(f,o,obj,nil,function(l) box.TextEditable=not l end)
		return obj
	end

	function self:AddDropdown(o)
		local values,multi=o.Values or {},o.Multi == true
		local h=hgt(o)
		local f=row(h)
		head(f,o,126,h)
		local boxStroke=Stroke("Border",0.3)
		local box=New("Frame",right(f,112,26,{ BackgroundColor3="$Element" }),{ Corner(4),boxStroke })
		local shown=Text(box,"",{
			Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-26,1,0),TextSize=11,
			TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,
		})
		local arrow=Icon(box,"chevron-down",12,"Sub",{ AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0) })

		local win=(self._ctx and self._ctx.win) or Kovarite.Windows[#Kovarite.Windows]
		local obj,sel,cur,items={},{},nil,{}
		local popup,open=nil,false
		local ROW,MAXV=28,6

		local function useSearch()
			if o.Search ~= nil then return o.Search == true end
			return #values >= 8
		end
		local function popHeight(n,withSearch)
			return 12 + (withSearch and 32 or 0) + math.max(1,math.min(n,MAXV)) * ROW
		end
		local function result()
			if not multi then return cur end
			local t={}
			for _,v in ipairs(values) do if sel[v] then table.insert(t,v) end end
			return t
		end
		local function paint()
			for v,it in pairs(items) do
				local on=multi and sel[v] or (cur == v)
				Tween(it.btn,{ BackgroundColor3=on and T.Hover or T.Element })
				Tween(it.label,{ TextColor3=on and T.Accent or T.Text })
				Tween(it.mark,{ ImageTransparency=on and 0 or 1 })
			end
			if multi then
				local r=result()
				shown.Text=#r > 0 and table.concat(r,", ") or "None"
			else
				shown.Text=cur and tostring(cur) or "None"
			end
		end
		local function fire(silent)
			if o.Flag then Kovarite.Flags[o.Flag]=result() end
			if not silent then safe(o.Callback,result()) end
		end

		local function close()
			if not open then return end
			open=false
			Tween(arrow,{ Rotation=0 })
			Tween(boxStroke,{ Color=T.Border,Transparency=0.3 })
			local p=popup
			popup,items=nil,{}
			if p then
				p.catcher:Destroy()
				Tween(p.group,{ GroupTransparency=1 },0.1)
				Tween(p.scale,{ Scale=0.96 },0.1)
				Tween(p.shadow,{ GroupTransparency=1 },0.1)
				task.delay(0.12,function() p.holder:Destroy() end)
			end
			paint()
		end
		local function choose(v)
			if multi then
				sel[v]=not sel[v] or nil
			else
				cur=v
			end
			paint()
			fire()
			if not multi then close() end
		end

		local function openPop()
			local main,sc=win and win._main,win and win._scale
			if not main then return end
			open=true
			local k=sc.Scale
			local rel=(box.AbsolutePosition - main.AbsolutePosition) / k
			local bw,bh=box.AbsoluteSize.X / k,box.AbsoluteSize.Y / k
			local mainW,mainH=main.AbsoluteSize.X / k,main.AbsoluteSize.Y / k
			local withSearch=useSearch()
			local popW=math.max(bw,170)
			local popH=popHeight(#values,withSearch)
			local below=rel.Y + bh + 4
			local flip=below + popH > mainH - 28 and rel.Y - 4 - popH > 8
			local px=math.clamp(rel.X + bw,math.min(popW + 8,mainW - 8),mainW - 8)
			local py=flip and (rel.Y - 4) or below

			local catcher=New("TextButton",{
				Name="DropCatcher",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",
				AutoButtonColor=false,ZIndex=39,Parent=main,
			})
			local holder=New("Frame",{
				Name="DropPopup",AnchorPoint=Vector2.new(1,flip and 1 or 0),Position=UDim2.fromOffset(px,py),
				Size=UDim2.fromOffset(popW,popH),BackgroundTransparency=1,ZIndex=40,Parent=main,
			})
			local pscale=New("UIScale",{ Scale=0.96,Parent=holder })
			local shadow=New("CanvasGroup",{
				Name="Shadow",Position=UDim2.fromOffset(-16,-10),Size=UDim2.new(1,32,1,32),
				BackgroundTransparency=1,GroupTransparency=1,ZIndex=40,Parent=holder,
			})
			for n=1,6 do
				local inset=(n - 1) * 3
				New("Frame",{
					AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
					Size=UDim2.new(1,-inset * 2,1,-inset * 2),BackgroundColor3=Color3.new(0,0,0),
					BackgroundTransparency=0.92,BorderSizePixel=0,ZIndex=40,Parent=shadow,
				},{ New("UICorner",{ CornerRadius=UDim.new(0,6 + (7 - n) * 3) }) })
			end
			local group=New("CanvasGroup",{
				Size=UDim2.fromScale(1,1),BackgroundColor3="$Card",GlassKey="Popup",GroupTransparency=1,ZIndex=41,Parent=holder,
			},{ Corner(6),Stroke("Border",0) })

			local searchBox
			if withSearch then
				local sbox=New("Frame",{
					Position=UDim2.fromOffset(6,6),Size=UDim2.new(1,-12,0,28),BackgroundColor3="$Element",Parent=group,
				},{ Corner(4),Stroke("Border",0.3) })
				Icon(sbox,"search",12,"Sub",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0) })
				searchBox=New("TextBox",{
					Position=UDim2.fromOffset(26,0),Size=UDim2.new(1,-32,1,0),BackgroundTransparency=1,Text="",
					PlaceholderText="Search...",PlaceholderColor3="$Sub",Font=T.Font,TextSize=11,TextColor3="$Text",
					TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,Parent=sbox,
				})
			end
			local listY=6 + (withSearch and 32 or 0)
			local list=New("ScrollingFrame",{
				Position=UDim2.fromOffset(6,listY),Size=UDim2.new(1,-12,0,popH - listY - 6),BackgroundTransparency=1,
				BorderSizePixel=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=group,
			},{ List(2),Pad(0,0,8,0) })
			Scroller(list)

			local newItems,order={},{}
			for idx,v in ipairs(values) do
				local b=New("TextButton",{
					Size=UDim2.new(1,0,0,26),BackgroundColor3="$Element",AutoButtonColor=false,Text="",
					LayoutOrder=idx,Parent=list,
				},{ Corner(4) })
				local lbl=Text(b,tostring(v),{
					Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-34,1,0),TextSize=12,
					TextTruncate=Enum.TextTruncate.AtEnd,
				})
				local mark=Icon(b,"check",14,"Accent",{
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),ImageTransparency=1,
				})
				local it={ btn=b,label=lbl,mark=mark,value=v }
				newItems[v]=it
				table.insert(order,it)
				b.MouseEnter:Connect(function()
					local on=multi and sel[v] or (cur == v)
					if not on then Tween(b,{ BackgroundColor3=T.Element:Lerp(T.Hover,0.6) },0.08) end
				end)
				b.MouseLeave:Connect(function()
					local on=multi and sel[v] or (cur == v)
					Tween(b,{ BackgroundColor3=on and T.Hover or T.Element },0.08)
				end)
				b.MouseButton1Click:Connect(function() choose(v) end)
			end
			local empty=Text(list,#values == 0 and "No items" or "No matches",{
				Size=UDim2.new(1,0,0,26),TextColor3="$Sub",TextSize=12,LayoutOrder=99999,Visible=#values == 0,
			})
			Pad(10,0,0,0).Parent=empty

			local function applyFilter(q)
				q=q:lower():match("^%s*(.-)%s*$")
				local n=0
				for _,it in ipairs(order) do
					local show=q == "" or tostring(it.value):lower():find(q,1,true) ~= nil
					it.btn.Visible=show
					if show then n=n + 1 end
				end
				empty.Visible=n == 0
				list.CanvasPosition=Vector2.zero
				local newH=popHeight(n,withSearch)
				Tween(holder,{ Size=UDim2.fromOffset(popW,newH) },0.12)
				Tween(list,{ Size=UDim2.new(1,-12,0,newH - listY - 6) },0.12)
			end
			if searchBox then
				searchBox:GetPropertyChangedSignal("Text"):Connect(function() applyFilter(searchBox.Text) end)
				searchBox.FocusLost:Connect(function(enter)
					if not enter then return end
					for _,it in ipairs(order) do
						if it.btn.Visible then
							choose(it.value)
							break
						end
					end
				end)
			end

			popup={ holder=holder,catcher=catcher,group=group,scale=pscale,shadow=shadow }
			items=newItems
			paint()
			catcher.MouseButton1Click:Connect(close)
			Tween(group,{ GroupTransparency=0 },0.14)
			Tween(pscale,{ Scale=1 },0.14)
			Tween(shadow,{ GroupTransparency=0 },0.14)
			Tween(arrow,{ Rotation=180 })
			Tween(boxStroke,{ Color=T.Accent,Transparency=0 })
			if searchBox then
				task.defer(function() if searchBox.Parent then searchBox:CaptureFocus() end end)
			end
		end

		local function toggle(force)
			local want
			if force == nil then want=not open else want=force end
			if want == open then return open end
			if want then openPop() else close() end
			return open
		end
		Kovarite._drops[f]=toggle

		function obj:Set(v,silent)
			sel,cur={},nil
			if multi then
				for _,x in ipairs(type(v) == "table" and v or {}) do sel[x]=true end
			else
				cur=v
			end
			paint()
			fire(silent)
		end
		function obj:Get() return result() end
		function obj:Refresh(newValues)
			values,sel,cur=newValues or {},{},nil
			close()
			paint()
			fire(true)
		end

		New("TextButton",{ Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,Text="",Parent=f }).MouseButton1Click:Connect(function()
			Kovarite._toggleDrop(f)
		end)
		Kovarite:_AddPaint(paint,f)
		paint()
		register(o.Flag,obj,multi and {} or nil)
		if o.Default ~= nil then obj:Set(o.Default,true) end
		lockable(f,o,obj)
		return obj
	end

	function self:AddTextbox(o)
		local h=hgt(o)
		local f=row(h)
		head(f,o,126,h)

		local st=Stroke("Border",0.3)
		local frame=New("Frame",right(f,112,26,{ BackgroundColor3="$Element" }),{ Corner(4),st })
		local box=New("TextBox",{
			Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-16,1,0),BackgroundTransparency=1,
			Text=o.Default or "",PlaceholderText=o.Placeholder or "Type here",PlaceholderColor3="$Sub",
			TextColor3="$Text",Font=T.Font,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
			ClearTextOnFocus=false,ClipsDescendants=true,TextWrapped=false,Parent=frame,
		})
		box.Focused:Connect(function() Tween(st,{ Color=T.Accent,Transparency=0 }) end)
		box.FocusLost:Connect(function(enter)
			Tween(st,{ Color=T.Border,Transparency=0.3 })
			if o.Numeric then box.Text=tostring(tonumber(box.Text) or "") end
			if o.Flag then Kovarite.Flags[o.Flag]=box.Text end
			if o.Finished == false or enter then safe(o.Callback,box.Text,enter) end
		end)
		local obj={}
		function obj:Set(s,silent) box.Text=s if o.Flag then Kovarite.Flags[o.Flag]=s end if not silent then safe(o.Callback,s,false) end end
		function obj:Get() return box.Text end
		register(o.Flag,obj,box.Text)
		lockable(f,o,obj,nil,function(l) box.TextEditable=not l end)
		return obj
	end
	self.AddInput=self.AddTextbox

	function self:AddKeybind(o)
		local h=hgt(o)
		local f=row(h)
		head(f,o,108,h)
		local mode=o.Mode or "Press"
		local key,listening,state=o.Default,false,false
		local cap=Keycap(f,{ Position=UDim2.new(1,-4,0,17) })
		local btn=New("TextButton",right(f,100,26,{
			BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=2,
		}))
		local obj={}
		local function paint()
			cap.set(listening and "Press a key..." or keyName(key),listening)
		end

		function obj:Set(k)
			key=k listening=false Kovarite._listening=false paint()
			if o.Flag then Kovarite.Flags[o.Flag]=k end
			if o.MenuKey then Kovarite:SetMenuKey(k) end
		end
		function obj:Get() return key end
		function obj:GetState() return state end
		btn.MouseButton1Click:Connect(function()
			listening=not listening
			Kovarite._listening=listening
			paint()
		end)
		connect(UIS.InputBegan,function(i,gp)
			if listening then
				local t=i.UserInputType
				if t == Enum.UserInputType.Keyboard then
					obj:Set(i.KeyCode ~= Enum.KeyCode.Escape and i.KeyCode or nil)
					safe(o.ChangedCallback,key)
				elseif o.MenuKey then

				elseif t == Enum.UserInputType.MouseButton2 or t == Enum.UserInputType.MouseButton3 then
					obj:Set(t)
					safe(o.ChangedCallback,key)
				end
				return
			end
			if gp or o.MenuKey or obj:IsLocked() or not bindMatch(i,key) then return end
			if mode == "Hold" then
				state=true safe(o.Callback,true)
			elseif mode == "Toggle" then
				state=not state safe(o.Callback,state)
			else
				safe(o.Callback,key)
			end
		end)
		connect(UIS.InputEnded,function(i)
			if mode == "Hold" and state and bindMatch(i,key) then state=false safe(o.Callback,false) end
		end)
		Kovarite:_AddPaint(paint,f)
		if not o.MenuKey then
			Kovarite._keybinds=Kovarite._keybinds or {}
			table.insert(Kovarite._keybinds,{ name=TC(o.Title or o.Name or ""),frame=f,key=function() return key end,mode=function() return mode end,state=function() return state end })
		end
		register(o.Flag,obj,key)
		paint()
		if o.MenuKey then Kovarite:SetMenuKey(key) end
		lockable(f,o,obj)
		return obj
	end

	function self:AddColorPicker(o)
		local h=hgt(o)
		local f=row(h)
		head(f,o,36,h)
		local preview=New("Frame",right(f,20,20,{}),{ Corner(10),Stroke("Border",0.2) })
		local hh,ss,vv=(o.Default or T.Accent):ToHSV()
		local aa=math.clamp(tonumber(o.DefaultAlpha) or 1,0,1)
		local rainbow,speed=false,o.RainbowSpeed or 0.25
		local sv=New("Frame",{
			Position=UDim2.fromOffset(0,h + 8),Size=UDim2.new(1,-34,0,96),
			BackgroundColor3=Color3.fromHSV(hh,1,1),BorderSizePixel=0,Parent=f,
		},{ Corner(5) })
		New("Frame",{ Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Parent=sv },
			{ Corner(5),New("UIGradient",{ Transparency=NumberSequence.new(0,1) }) })
		New("Frame",{ Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,Parent=sv },
			{ Corner(5),New("UIGradient",{ Rotation=90,Transparency=NumberSequence.new(1,0) }) })
		local cur=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(10,10),BackgroundTransparency=1,Parent=sv,
		},{ Corner(5),New("UIStroke",{ Color=Color3.new(1,1,1),Thickness=2 }) })
		local keys={}
		for i=0,6 do table.insert(keys,ColorSequenceKeypoint.new(i / 6,Color3.fromHSV(i / 6,1,1))) end
		local hue=New("Frame",{
			AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-4,0,h + 8),Size=UDim2.fromOffset(20,96),
			BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Parent=f,
		},{ Corner(5),New("UIGradient",{ Rotation=90,Color=ColorSequence.new(keys) }) })
		local hcur=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.new(1,4,0,4),BackgroundColor3=Color3.new(1,1,1),Parent=hue,
		},{ Corner(2),New("UIStroke",{ Color=Color3.new(0,0,0),Transparency=0.5 }) })

		local abar=New("Frame",{
			Position=UDim2.fromOffset(0,h + 112),Size=UDim2.new(1,-4,0,12),BackgroundColor3="$Off",
			BorderSizePixel=0,ClipsDescendants=true,Parent=f,
		},{ Corner(6) })
		local afill=New("Frame",{
			Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Parent=abar,
		},{ New("UIGradient",{ Transparency=NumberSequence.new(1,0) }) })
		local acur=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.new(0,4,1,0),BackgroundColor3=Color3.new(1,1,1),
			BorderSizePixel=0,ZIndex=2,Parent=abar,
		},{ Corner(2),New("UIStroke",{ Color=Color3.new(0,0,0),Transparency=0.5 }) })

		local hexFrame=New("Frame",{
			Position=UDim2.fromOffset(2,h + 132),Size=UDim2.fromOffset(100,24),BackgroundColor3="$Element",Parent=f,
		},{ Corner(4),Stroke("Border",0.3) })
		local hexBox=New("TextBox",{
			Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-16,1,0),BackgroundTransparency=1,Text="",
			PlaceholderText="#FFFFFF",PlaceholderColor3="$Sub",Font=T.Font,TextSize=11,TextColor3="$Text",
			TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,Parent=hexFrame,
		})
		Text(f,"Rainbow",{
			AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-46,0,h + 135),Size=UDim2.fromOffset(70,18),
			TextSize=12,TextColor3="$Sub",TextXAlignment=Enum.TextXAlignment.Right,
		})
		local paintRb=Switch({
			AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-4,0,h + 135),Size=UDim2.fromOffset(34,18),
			BackgroundColor3="$Off",Parent=f,
		})
		local rbHit=New("TextButton",{
			AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,h + 132),Size=UDim2.fromOffset(120,24),
			BackgroundTransparency=1,Text="",Parent=f,
		})

		Kovarite.SavedColors=Kovarite.SavedColors or {}
		local savedRow=New("Frame",{
			Position=UDim2.fromOffset(2,h + 168),Size=UDim2.new(1,-8,0,24),BackgroundTransparency=1,Parent=f,
		},{
			New("UIListLayout",{
				FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,
				VerticalAlignment=Enum.VerticalAlignment.Center,
			}),
		})
		local addBtn=New("TextButton",{
			Size=UDim2.fromOffset(20,20),BackgroundColor3="$Element",Text="+",Font=T.FontBold,TextSize=14,
			TextColor3="$Sub",AutoButtonColor=false,LayoutOrder=0,Parent=savedRow,
		},{ Corner(5),Stroke("Border",0.3) })

		local obj,color,mode,rbConn={},nil,nil,nil
		local saved={}
		local apply

		local function refreshSaved()
			for _,c in ipairs(saved) do c:Destroy() end
			saved={}
			for i,c in ipairs(Kovarite.SavedColors) do
				local b=New("TextButton",{
					Size=UDim2.fromOffset(20,20),BackgroundColor3=c,Text="",AutoButtonColor=false,
					LayoutOrder=i,Parent=savedRow,
				},{ Corner(5),Stroke("Border",0.3) })
				b.MouseButton1Click:Connect(function() hh,ss,vv=c:ToHSV() apply() end)
				b.MouseButton2Click:Connect(function()
					local at=table.find(Kovarite.SavedColors,c)
					if at then table.remove(Kovarite.SavedColors,at) end
					refreshSaved()
				end)
				table.insert(saved,b)
			end
		end
		addBtn.MouseButton1Click:Connect(function()
			table.insert(Kovarite.SavedColors,1,color)
			while #Kovarite.SavedColors > 8 do table.remove(Kovarite.SavedColors) end
			refreshSaved()
		end)

		apply=function(silent)
			color=Color3.fromHSV(hh,ss,vv)
			sv.BackgroundColor3=Color3.fromHSV(hh,1,1)
			afill.BackgroundColor3=color
			cur.Position=UDim2.fromScale(ss,1 - vv)
			hcur.Position=UDim2.new(0.5,0,hh,0)
			acur.Position=UDim2.new(aa,0,0.5,0)
			preview.BackgroundColor3=color
			preview.BackgroundTransparency=math.min(1 - aa,0.85)
			if not hexBox:IsFocused() then
				local hx="#" .. color:ToHex():upper()
				if hexBox.Text ~= hx then hexBox.Text=hx end
			end
			if o.Flag then
				Kovarite.Flags[o.Flag]=color
				Kovarite.Flags[o.Flag .. "_alpha"]=aa
			end
			if not silent then safe(o.Callback,color,aa) end
		end

		local function setRainbow(v,silent)
			rainbow=v and true or false
			paintRb(rainbow)
			if o.Flag then Kovarite.Flags[o.Flag .. "_rainbow"]=rainbow end
			if rbConn then rbConn:Disconnect() rbConn=nil end
			if rainbow then
				rbConn=connect(RunService.RenderStepped,function()
					if not f.Parent then return end
					hh=(os.clock() * speed) % 1
					local isOpen=obj._open or f.Size.Y.Offset > h + 20
					if not isOpen then
						if os.clock() - (obj._lastRb or 0) < 0.05 then return end
						obj._lastRb=os.clock()
					end
					apply()
				end)
			end
			if not silent then safe(o.RainbowCallback,rainbow) end
		end
		rbHit.MouseButton1Click:Connect(function()
			if obj:IsLocked() then return end
			setRainbow(not rainbow)
		end)
		Kovarite:_AddPaint(function() paintRb(rainbow) end,f)

		hexBox.FocusLost:Connect(function()
			local s=hexBox.Text:gsub("[^%x]","")
			if #s == 3 then s=s:gsub("(%x)","%1%1") end
			if #s == 6 then
				local ok,c=pcall(Color3.fromHex,s)
				if ok then
					hh,ss,vv=c:ToHSV()
					apply()
					return
				end
			end
			apply(true)
		end)

		local function drag(pos)
			if mode == "sv" then
				ss=math.clamp((pos.X - sv.AbsolutePosition.X) / sv.AbsoluteSize.X,0,1)
				vv=1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / sv.AbsoluteSize.Y,0,1)
			elseif mode == "hue" then
				if rainbow then return end
				hh=math.clamp((pos.Y - hue.AbsolutePosition.Y) / hue.AbsoluteSize.Y,0,1)
			elseif mode == "alpha" then
				aa=math.clamp((pos.X - abar.AbsolutePosition.X) / abar.AbsoluteSize.X,0,1)
			end
			apply()
		end
		sv.InputBegan:Connect(function(i) if isPress(i) then mode="sv" drag(i.Position) end end)
		hue.InputBegan:Connect(function(i) if isPress(i) then mode="hue" drag(i.Position) end end)
		abar.InputBegan:Connect(function(i) if isPress(i) then mode="alpha" drag(i.Position) end end)
		connect(UIS.InputChanged,function(i) if mode and isMove(i) then drag(i.Position) end end)
		connect(UIS.InputEnded,function(i) if isPress(i) then mode=nil end end)

		local asPopup=o.Popup == true
		if asPopup then
			local PW,PH=244,198
			local inner=New("Frame",{
				Name="PickerBody",Visible=false,Position=UDim2.fromOffset(0,-h),Size=UDim2.new(1,0,0,h + PH),
				BackgroundTransparency=1,Parent=f,
			})
			for _,c in ipairs(f:GetChildren()) do
				if c ~= inner and c:IsA("GuiObject") and c.Position.Y.Offset >= h then c.Parent=inner end
			end

			local win=(self._ctx and self._ctx.win) or Kovarite.Windows[#Kovarite.Windows]
			local holder,pscale,catcher
			local open=false

			local function build(main)
				holder=New("Frame",{
					Name="ColorPopup",AnchorPoint=Vector2.new(1,0),Size=UDim2.fromOffset(PW,PH + 16),
					BackgroundTransparency=1,Visible=false,ZIndex=45,Parent=main,
				})
				pscale=New("UIScale",{ Scale=0.96,Parent=holder })
				local card=New("Frame",{
					Size=UDim2.fromScale(1,1),BackgroundColor3="$Card",GlassKey="Popup",Active=true,
					ZIndex=46,Parent=holder,
				},{ Corner(6),Stroke("Border",0) })
				local pc=New("Frame",{
					Position=UDim2.fromOffset(8,8),Size=UDim2.fromOffset(PW - 16,PH),BackgroundTransparency=1,
					ClipsDescendants=true,ZIndex=46,Parent=card,
				})
				inner.Parent=pc
				inner.Visible=true
			end

			local function close()
				if not open then return end
				open=false
				obj._open=false
				mode=nil
				if catcher then catcher:Destroy() catcher=nil end
				Tween(pscale,{ Scale=0.96 },0.1)
				task.delay(0.1,function()
					if not open and holder then holder.Visible=false end
				end)
			end

			local function openPop()
				local main,sc=win and win._main,win and win._scale
				if not main then return end
				if not holder then build(main) end
				open=true
				obj._open=true
				refreshSaved()
				local k=sc.Scale
				local rel=(f.AbsolutePosition - main.AbsolutePosition) / k
				local fw,fh=f.AbsoluteSize.X / k,f.AbsoluteSize.Y / k
				local mw,mh=main.AbsoluteSize.X / k,main.AbsoluteSize.Y / k
				local ph=PH + 16
				local below=rel.Y + fh + 4
				local py=below
				if below + ph > mh - 28 then py=rel.Y - 4 - ph end
				py=math.clamp(py,8,math.max(8,mh - 32 - ph))
				local px=math.clamp(rel.X + fw,math.min(PW + 8,mw - 8),mw - 8)
				holder.Position=UDim2.fromOffset(math.floor(px + 0.5),math.floor(py + 0.5))
				catcher=New("TextButton",{
					Name="ColorCatcher",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",
					AutoButtonColor=false,ZIndex=44,Parent=main,
				})
				catcher.MouseButton1Click:Connect(close)
				pscale.Scale=0.96
				holder.Visible=true
				Tween(pscale,{ Scale=1 },0.14)
			end

			Kovarite._drops[f]=function(force)
				local want
				if force == nil then want=not open else want=force end
				if want == open then return open end
				if want then openPop() else close() end
				return open
			end

			New("TextButton",{ Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,Text="",Parent=f }).MouseButton1Click:Connect(function()
				Kovarite._toggleDrop(f)
			end)
		else
			makeDrop(f,h,function() return 228 end)
			New("TextButton",{ Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,Text="",Parent=f }).MouseButton1Click:Connect(function()
				refreshSaved()
				Kovarite._toggleDrop(f)
			end)
		end

		function obj:Set(c,silent) hh,ss,vv=c:ToHSV() apply(silent) end
		function obj:Get() return color end
		function obj:SetAlpha(a,silent) aa=math.clamp(tonumber(a) or 1,0,1) apply(silent) end
		function obj:GetAlpha() return aa end
		function obj:SetRainbow(v,silent) setRainbow(v,silent) end
		function obj:GetRainbow() return rainbow end
		function obj:Expand(v)
			local d=Kovarite._drops[f]
			if not d then return end
			if v == false then
				d(false)
			else
				refreshSaved()
				d(true)
			end
		end

		apply(true)
		setRainbow(o.Rainbow == true,true)
		register(o.Flag,obj,color)
		if o.Flag then
			register(o.Flag .. "_alpha",{ Set=function(_,v,s) obj:SetAlpha(v,s) end,Get=function() return aa end },aa)
			register(o.Flag .. "_rainbow",{ Set=function(_,v,s) setRainbow(v,s) end,Get=function() return rainbow end },rainbow)
		end
		lockable(f,o,obj)
		return obj
	end

	function self:AddRangeSlider(o)
		local min,max,inc=o.Min or 0,o.Max or 100,o.Increment or 1
		local base=hgt(o)
		local f=row(base + 22)
		head(f,o,124,base)
		local suffix=o.Suffix or ""
		local val=Text(f,"",right(f,112,20,{
			TextSize=11,TextColor3="$Sub",TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.AtEnd,
		}))
		local bar=New("Frame",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromOffset(8,base + 8),Size=UDim2.new(1,-16,0,6),
			BackgroundColor3="$Off",Parent=f,
		},{ Corner(3),Stroke("Border",0.3) })
		local fill=New("Frame",{ BackgroundColor3="$Accent",BorderSizePixel=0,Parent=bar },{ Corner(3) })
		local function knob()
			return New("Frame",{
				AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(14,14),BackgroundColor3=Color3.new(1,1,1),
				BorderSizePixel=0,ZIndex=3,Parent=bar,
			},{ Corner(7),New("UIStroke",{ Color="$Accent",Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border }) })
		end
		local kLo,kHi=knob(),knob()
		local obj,lo,hi,dragging={},min,max,nil

		local function snap(v)
			v=math.clamp(math.floor(v / inc + 0.5) * inc,min,max)
			return math.floor(v * 10000 + 0.5) / 10000
		end
		local function paint()
			local span=(max == min) and 1 or (max - min)
			local a,b=(lo - min) / span,(hi - min) / span
			Tween(fill,{ Position=UDim2.fromScale(a,0),Size=UDim2.fromScale(b - a,1) },0.06)
			Tween(kLo,{ Position=UDim2.new(a,0,0.5,0) },0.06)
			Tween(kHi,{ Position=UDim2.new(b,0,0.5,0) },0.06)
			val.Text=tostring(lo) .. suffix .. " to " .. tostring(hi) .. suffix
		end
		local function apply(a,b,silent)
			a,b=snap(tonumber(a) or min),snap(tonumber(b) or max)
			if a > b then a,b=b,a end
			lo,hi=a,b
			paint()
			if o.Flag then Kovarite.Flags[o.Flag]={ lo,hi } end
			if not silent then safe(o.Callback,lo,hi) end
		end
		function obj:Set(v,silent)
			if type(v) == "table" then apply(v[1] or v.Min,v[2] or v.Max,silent) end
		end
		function obj:SetRange(a,b,silent) apply(a,b,silent) end
		function obj:SetMin(v,silent) apply(math.min(tonumber(v) or min,hi),hi,silent) end
		function obj:SetMax(v,silent) apply(lo,math.max(tonumber(v) or max,lo),silent) end
		function obj:Get() return lo,hi end

		local function valueAt(x)
			local w=math.max(bar.AbsoluteSize.X,1)
			return min + (max - min) * math.clamp((x - bar.AbsolutePosition.X) / w,0,1)
		end
		local function drag(x)
			local v=snap(valueAt(x))
			if dragging == "lo" then apply(math.min(v,hi),hi) else apply(lo,math.max(v,lo)) end
		end
		local function grow(k,big) Tween(k,{ Size=UDim2.fromOffset(big and 17 or 14,big and 17 or 14) },0.08) end

		local hit=New("TextButton",{
			Position=UDim2.fromOffset(0,base - 4),Size=UDim2.new(1,0,0,24),BackgroundTransparency=1,Text="",Parent=f,
		})
		hit.InputBegan:Connect(function(i)
			if not isPress(i) then return end
			local v=valueAt(i.Position.X)
			if lo == hi then
				dragging=(v < lo or (v <= lo and lo >= max)) and "lo" or "hi"
			else
				dragging=math.abs(v - lo) <= math.abs(v - hi) and "lo" or "hi"
			end
			grow(dragging == "lo" and kLo or kHi,true)
			drag(i.Position.X)
		end)
		connect(UIS.InputChanged,function(i) if dragging and isMove(i) then drag(i.Position.X) end end)
		connect(UIS.InputEnded,function(i)
			if dragging and isPress(i) then
				dragging=nil
				grow(kLo,false)
				grow(kHi,false)
			end
		end)

		local d=o.Default
		local defLo=(type(d) == "table" and (d[1] or d.Min)) or o.DefaultMin or min
		local defHi=(type(d) == "table" and (d[2] or d.Max)) or o.DefaultMax or max
		hit.MouseButton2Click:Connect(function() apply(defLo,defHi) end)
		register(o.Flag,obj,{ defLo,defHi })
		apply(defLo,defHi,true)
		lockable(f,o,obj)
		return obj
	end

	function self:AddMultiSelect(o)
		local values=o.Values or {}
		local limit=o.Limit
		local base=hgt(o)
		local outer=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=getParent(),
		})
		local f=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=outer,
		},{ List(6) })
		local top=New("Frame",{
			Size=UDim2.new(1,0,0,base),BackgroundTransparency=1,ClipsDescendants=true,LayoutOrder=1,Parent=f,
		})
		head(top,o,4,base)
		local box=New("Frame",{
			Size=UDim2.new(1,0,0,36),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Element",
			LayoutOrder=2,Parent=f,
		},{ Corner(5),Stroke("Border",0.3),Pad(8,5,8,5) })
		local boxBtn=New("TextButton",{
			Position=UDim2.fromOffset(-8,-5),Size=UDim2.new(1,16,1,10),BackgroundTransparency=1,Text="",ZIndex=1,Parent=box,
		})
		local placeholder=Text(box,o.Placeholder or "Select...",{
			Size=UDim2.new(1,-24,0,26),TextColor3="$Sub",TextSize=12,ZIndex=2,
		})
		local arrow=Icon(box,"chevron-down",12,"Sub",{
			AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,7),ZIndex=2,
		})
		local chipHost=New("Frame",{
			Size=UDim2.new(1,-22,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,ZIndex=2,Parent=box,
		},{ New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,Wraps=true,SortOrder=Enum.SortOrder.LayoutOrder }) })
		local listWrap=New("Frame",{
			Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,ClipsDescendants=true,Visible=false,LayoutOrder=3,Parent=f,
		})
		local list=New("ScrollingFrame",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,
			ScrollBarImageColor3="$Accent",AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=listWrap,
		},{ List(2) })
		Scroller(list)

		local sel,items,chips,paintAll,fire={},{},{},nil,nil
		local open=false
		local function listH() return math.min(#values * 28,140) end
		local function toggle(force)
			if force == nil then open=not open else open=force end
			Tween(arrow,{ Rotation=open and 180 or 0 })
			if open then
				listWrap.Visible=true
				Tween(listWrap,{ Size=UDim2.new(1,0,0,listH()) },0.18)
			else
				Tween(listWrap,{ Size=UDim2.new(1,0,0,0) },0.18)
				task.delay(0.18,function() if not open then listWrap.Visible=false end end)
			end
			return open
		end
		Kovarite._drops[f]=toggle

		local function count()
			local n=0
			for _ in pairs(sel) do n=n + 1 end
			return n
		end
		local function result()
			local t={}
			for _,v in ipairs(values) do if sel[v] then table.insert(t,v) end end
			return t
		end
		local function chip(v)
			local label=tostring(v)
			local w=math.min(math.ceil(textWidth(label,fs(11),T.Font)) + 34,200)
			local slot=New("Frame",{ Size=UDim2.fromOffset(w + 6,26),BackgroundTransparency=1,Parent=chipHost })
			local c=New("Frame",{
				AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.new(1,-6,0,22),
				BackgroundColor3="$Accent",BackgroundTransparency=0.82,Parent=slot,
			},{ Corner(11),New("UIStroke",{ Color="$Accent",Transparency=0.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border }) })
			Text(c,label,{
				Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-30,1,0),TextSize=11,TextColor3="$Accent",
				TextTruncate=Enum.TextTruncate.AtEnd,
			})
			Icon(c,"x",10,"Accent",{ AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0) })
			New("TextButton",{
				AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.fromOffset(24,22),
				BackgroundTransparency=1,Text="",Parent=c,
			}).MouseButton1Click:Connect(function()
				sel[v]=nil
				paintAll()
				fire()
			end)
			return slot
		end
		paintAll=function()
			for _,c in ipairs(chips) do c:Destroy() end
			chips={}
			for i,v in ipairs(values) do
				if sel[v] then
					local c=chip(v)
					c.LayoutOrder=i
					table.insert(chips,c)
				end
			end
			placeholder.Visible=#chips == 0
			for v,it in pairs(items) do
				local on=sel[v] == true
				Tween(it.btn,{ BackgroundColor3=on and T.Hover or T.Element,TextColor3=on and T.Accent or T.Text })
				Tween(it.mark,{ ImageTransparency=on and 0 or 1 })
			end
		end
		fire=function(silent)
			local r=result()
			if o.Flag then Kovarite.Flags[o.Flag]=r end
			if not silent then safe(o.Callback,r) end
		end
		local function build()
			for _,it in pairs(items) do it.btn:Destroy() end
			items={}
			for i,v in ipairs(values) do
				local b=New("TextButton",{
					Size=UDim2.new(1,0,0,26),BackgroundColor3="$Element",AutoButtonColor=false,Text="  " .. tostring(v),
					Font=T.Font,TextSize=12,TextColor3="$Text",TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=i,Parent=list,
				},{ Corner(4) })
				local mark=Icon(b,"check",14,"Accent",{
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),ImageTransparency=1,
				})
				b.MouseButton1Click:Connect(function()
					if sel[v] then
						sel[v]=nil
					else
						if limit and count() >= limit then return end
						sel[v]=true
					end
					paintAll()
					fire()
				end)
				items[v]={ btn=b,mark=mark }
			end
		end

		local obj={}
		function obj:Set(v,silent)
			sel={}
			for _,x in ipairs(type(v) == "table" and v or {}) do sel[x]=true end
			paintAll()
			fire(silent)
		end
		function obj:Get() return result() end
		function obj:Refresh(newValues)
			values,sel=newValues or {},{}
			build()
			paintAll()
			toggle(false)
			fire(true)
		end

		boxBtn.MouseButton1Click:Connect(function() Kovarite._toggleDrop(f) end)
		Kovarite:_AddPaint(paintAll,f)
		register(o.Flag,obj,{})
		build()
		if o.Default ~= nil then obj:Set(o.Default,true) else paintAll() end
		lockable(outer,o,obj,f)
		return obj
	end

	function self:AddProgress(o)
		local min,max=o.Min or 0,o.Max or 100
		local base=hgt(o)
		local f=row(base + 20)
		head(f,o,74,base)
		local val=Text(f,"",right(f,66,20,{
			TextSize=11,TextColor3="$Sub",TextXAlignment=Enum.TextXAlignment.Right,
		}))
		local bar=New("Frame",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromOffset(4,base + 6),Size=UDim2.new(1,-8,0,8),
			BackgroundColor3="$Off",ClipsDescendants=true,Parent=f,
		},{ Corner(4),Stroke("Border",0.3) })
		local fill=New("Frame",{
			Size=UDim2.fromScale(0,1),BackgroundColor3=o.Color or "$Accent",BorderSizePixel=0,Parent=bar,
		},{ Corner(4) })
		local obj,value={},min
		function obj:Set(v,silent)
			value=math.clamp(tonumber(v) or min,min,max)
			local a=(max == min) and 0 or (value - min) / (max - min)
			Tween(fill,{ Size=UDim2.fromScale(a,1) },o.Smooth == false and 0 or 0.3)
			if o.Suffix then
				val.Text=tostring(math.floor(value * 100 + 0.5) / 100) .. o.Suffix
			else
				val.Text=tostring(math.floor(a * 100 + 0.5)) .. "%"
			end
			if o.Flag then Kovarite.Flags[o.Flag]=value end
			if not silent then safe(o.Callback,value) end
		end
		function obj:Get() return value end
		register(o.Flag,obj,min)
		obj:Set(o.Default or o.Value or min,true)
		return obj
	end

	function self:AddImage(o)
		local h=o.Height or 130
		local title=TC(o.Title or o.Name or "")
		local f=New("Frame",{
			Size=UDim2.new(1,0,0,h),BackgroundColor3="$Element",ClipsDescendants=true,Parent=getParent(),
		},{ Corner(6),Stroke("Border",0.3) })
		local scaleType=Enum.ScaleType.Crop
		if o.Fit == "Fit" then scaleType=Enum.ScaleType.Fit elseif o.Fit == "Stretch" then scaleType=Enum.ScaleType.Stretch end
		local img=New("ImageLabel",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image="",ImageTransparency=1,ScaleType=scaleType,
			ZIndex=1,Parent=f,
		},{ Corner(6) })
		New("Frame",{
			AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,66),
			BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,ZIndex=2,Parent=f,
		},{
			Corner(6),
			New("UIGradient",{
				Rotation=90,
				Transparency=NumberSequence.new({ NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0.2) }),
			}),
		})
		local titleL=Text(f,title,{
			Size=UDim2.new(1,-24,0,18),Font=T.FontBold,TextSize=14,TextColor3=Color3.new(1,1,1),
			TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=3,
		})
		local descL=Text(f,o.Description or "",{
			Size=UDim2.new(1,-24,0,14),TextSize=11,TextColor3=Color3.new(1,1,1),TextTransparency=0.25,
			TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=3,
		})
		local function layout()
			local hasDesc=descL.Text ~= ""
			titleL.Position=UDim2.new(0,12,1,hasDesc and -40 or -28)
			descL.Position=UDim2.new(0,12,1,-22)
			titleL.Visible=titleL.Text ~= ""
		end
		layout()
		index(title,o.Description,f)
		local badge=Badge(f,o.Badge,true)
		if badge then
			badge.Position=UDim2.fromOffset(10,18)
			badge.ZIndex=4
		end
		if o.Callback then
			local b=New("TextButton",{ Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",ZIndex=5,Parent=f })
			b.MouseEnter:Connect(function() Tween(img,{ ImageTransparency=0.15 }) end)
			b.MouseLeave:Connect(function() Tween(img,{ ImageTransparency=0 }) end)
			b.MouseButton1Click:Connect(function() safe(o.Callback) end)
		end
		local obj={}
		local function setImage(v)
			if v == nil or v == "" then return end
			task.spawn(function()
				img.ImageTransparency=1
				if loadIcon(img,v) then
					Tween(img,{ ImageTransparency=0 },0.25)
				else
					warn("[Kovarite] Image could not be loaded: " .. tostring(v))
				end
			end)
		end
		setImage(o.Image)
		function obj:SetImage(v) setImage(v) end
		function obj:SetVisible(v) f.Visible=v and true or false end
		function obj:Set(t,d)
			if t ~= nil then titleL.Text=tostring(t) end
			if d ~= nil then descL.Text=tostring(d) end
			layout()
		end
		return obj
	end

	function self:AddTabs(o)
		local names,opts={},{}
		if type(o) == "table" then
			if o.Tabs then names,opts=o.Tabs,o elseif o[1] then names=o else opts=o end
		end
		local ctx=self._ctx
		local holder=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=getParent(),
		},{ List(8) })
		local bar=New("Frame",{
			Size=UDim2.new(1,0,0,34),BackgroundColor3="$Element",LayoutOrder=1,Parent=holder,
		},{ Corner(6),Stroke("Border",0.3),Pad(3,3,3,3) })
		local slider=New("Frame",{ BackgroundColor3="$Hover",BorderSizePixel=0,ZIndex=1,Parent=bar },{ Corner(4) })
		local buttons=New("Frame",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2,Parent=bar,
		},{ New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder }) })

		local tabs={ Pages={},_list={},_by={} }
		local current
		local function choose(t,instant)
			if not t then return end
			Kovarite._toggleDrop(nil)
			current=t
			for _,x in ipairs(tabs._list) do
				x.page.Visible=x == t
				Tween(x.label,{ TextColor3=x == t and T.Accent or T.Sub })
			end
			Tween(slider,{ Position=UDim2.new((t.index - 1) / #tabs._list,0,0,0) },instant and 0 or 0.18)
		end
		local function relayout()
			local n=#tabs._list
			for _,t in ipairs(tabs._list) do
				t.button.Size=UDim2.new(1 / n,0,1,0)
			end
			slider.Size=UDim2.new(1 / n,0,1,0)
			if current then slider.Position=UDim2.new((current.index - 1) / n,0,0,0) end
		end
		Kovarite:_AddPaint(function()
			for _,t in ipairs(tabs._list) do t.label.TextColor3=t == current and T.Accent or T.Sub end
		end,bar)

		function tabs:AddTab(name)
			name=tostring(name)
			local page={}
			local btn=New("TextButton",{
				Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,
				LayoutOrder=#tabs._list + 1,Parent=buttons,
			})
			local label=Text(btn,TC(name),{
				Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,TextSize=12,Font=T.FontBold,
				TextColor3=T.Sub,TextTruncate=Enum.TextTruncate.AtEnd,
			})
			local pf=New("Frame",{
				Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
				Visible=false,LayoutOrder=2,Parent=holder,
			},{ List(6) })
			local t={ button=btn,label=label,page=pf,index=#tabs._list + 1,name=name }
			if ctx then
				page._ctx={
					win=ctx.win,tab=ctx.tab,tabName=ctx.tabName,
					section=(ctx.section and (ctx.section .. " > ") or "") .. name,
					reveal=function()
						local changed=ctx.reveal and ctx.reveal()
						choose(t)
						return changed
					end,
				}
			end
			page.Frame=pf
			Elements(page,function() return pf end)
			table.insert(tabs._list,t)
			tabs._by[name]=t
			tabs.Pages[name]=page
			btn.MouseButton1Click:Connect(function() choose(t) end)
			relayout()
			if not current or opts.Default == name then choose(t,true) end
			return page
		end

		function tabs:Select(x)
			choose(type(x) == "number" and tabs._list[x] or tabs._by[x])
		end
		function tabs:Get() return current and current.name or nil end

		for _,n in ipairs(names) do tabs:AddTab(n) end
		return tabs
	end

	function self:AddConfigManager(o)
		o=o or {}
		local lib=Kovarite
		if self.Body then
			local layout=self.Body:FindFirstChildOfClass('UIListLayout')
			if layout then layout.Padding=UDim.new(0,5) end
		end
		local list=self:AddDropdown({Title=o.Title or "Config",Values=lib:ListConfigs()})
		local nameBox=self:AddTextbox({Title="New config",Placeholder="Profile name"})
		local status=self:AddLabel("")
		table.insert(lib._configLists,{list=list,status=status})
		lib:RefreshConfigs(lib:GetAutoload())
		local function result(ok,msg)
			if ok then lib:Success(msg,lib:StorageLabel())
			else lib:Error("Config action failed","Check the file and available storage.") end
		end
		local function action(title,fn)
			self:AddButton({Title=title,Icon=({["Load config"]="folder-open",["Update config"]="refresh-cw",["Set as autoload"]="star",["Delete config"]="x"})[title],Callback=function()
				local name=list:Get()
				if not name then lib:Warning("Select a config","Choose a saved profile first.") return end
				fn(name)
			end})
		end
		self:AddButton({Title="Save config",Icon="save",Callback=function()
			local name=lib:CreateConfig(nameBox:Get())
			if name then nameBox:Set("") end
			result(name,"Saved "..(name or ""))
		end})
		action("Load config",function(name) result(lib:LoadConfig(name),"Loaded "..name) end)
		action("Update config",function(name) result(lib:UpdateConfig(name),"Updated "..name) end)
		action("Set as autoload",function(name) result(lib:SetAutoload(name),"Autoload set to "..name) end)
		self:AddButton({Title="Clear autoload",Icon="minus",Callback=function()
			result(lib:SetAutoload(nil),"Autoload off")
		end})
		action("Delete config",function(name)
			self._ctx.win:Dialog({
				Title="Delete config?",Content="Remove "..name.." and its saved settings?",
				Buttons={{Title="Delete",Primary=true,Callback=function()
					result(lib:DeleteConfig(name),"Deleted "..name)
				end},{Title="Cancel"}},
			})
		end)
		return list
	end
	-- Obsidian controls accept either (flag, options) or an options table.
	if not self._obsidianCompat then
		self._obsidianCompat=true
		self.AddKeyPicker=self.AddKeybind
		local names={"AddToggle","AddSlider","AddDropdown","AddTextbox","AddInput","AddColorPicker","AddKeybind","AddKeyPicker","AddButton","AddLabel","AddTitle","AddParagraph","AddImage"}
		for _,methodName in ipairs(names) do
			local base=self[methodName]
			if base then
				self[methodName]=function(host,key,spec,...)
					local options
					if type(key)=="table" then
						options=table.clone(key)
					elseif type(key)=="string" and type(spec)=="table" then
						options=table.clone(spec)
						options.Flag=options.Flag or key
					elseif type(key)=="string" then
						options={Title=key,Callback=type(spec)=="function" and spec or nil}
					else
						options=type(spec)=="table" and table.clone(spec) or {}
					end
					options.Title=options.Title or options.Text or options.Name
					options.Callback=options.Callback or options.Func
					options.Description=options.Description or options.Tooltip
					if (methodName=="AddKeybind" or methodName=="AddKeyPicker") and type(options.Default)=="string" then
						options.Default=Enum.KeyCode[options.Default] or Enum.UserInputType[options.Default]
					end
					if methodName=="AddImage" then
						options.Title=options.Title or (type(key)=="string" and key)
						if options.Height==nil and typeof(options.Size)=="UDim2" then options.Height=options.Size.Y.Offset end
						if options.Fit==nil and options.ScaleType==Enum.ScaleType.Fit then options.Fit="Fit" end
						if options.Fit==nil and options.ScaleType==Enum.ScaleType.Stretch then options.Fit="Stretch" end
					end
					if methodName=="AddSlider" and options.Increment==nil and type(options.Rounding)=="number" then
						options.Increment=10^(-options.Rounding)
					end
					if methodName=="AddParagraph" and type(key)=="string" and type(spec)=="string" then
						options.Title=key
						options.Content=spec
					end
					local compat=options
					if methodName=="AddLabel" or methodName=="AddTitle" then options=options.Title or "" end
					local result=base(host,options,...)
					if type(result)=="table" then
						if type(compat)=="table" and result.Set and not result.SetValue then
							result.SetValue=function(item,value,silent) return item:Set(value,silent) end
							if result.Get then result.GetValue=function(item) return item:Get() end end
						end
						if methodName=="AddLabel" or methodName=="AddTitle" or methodName=="AddParagraph" then
							if result.Set and not result.SetText then
								result.SetText=function(item,...) return item:Set(...) end
							end
						end
						if methodName=="AddButton" then
							result.AddButton=function(_,buttonSpec,...)
								return host:AddButton(buttonSpec,...)
							end
						end
						if methodName=="AddToggle" or methodName=="AddButton" or methodName=="AddLabel" then
							result.AddKeyPicker=function(item,flag,pickerSpec)
								local pick=type(flag)=="table" and table.clone(flag) or type(pickerSpec)=="table" and table.clone(pickerSpec) or {}
								if type(flag)=="string" then pick.Flag=pick.Flag or flag end
								pick.Title=pick.Title or pick.Text or pick.Name or "Keybind"
								pick.Callback=pick.Callback or pick.Func
								if type(pick.Default)=="string" then pick.Default=Enum.KeyCode[pick.Default] or Enum.UserInputType[pick.Default] end
								if methodName=="AddToggle" and pick.SyncToggleState then
									local callback=pick.Callback
									pick.Callback=function(value,...)
										item:Set(value,true)
										if callback then callback(value,...) end
									end
								end
								if pick.NoUI then
									if pick.Default then Kovarite:SetMenuKey(pick.Default) end
									local hidden={Value=pick.Default}
									function hidden:Set(value)
										self.Value=value
										if type(value)=="string" then self.Value=Enum.KeyCode[value] or Enum.UserInputType[value] end
										Kovarite:SetMenuKey(self.Value)
									end
									function hidden:Get() return self.Value end
									function hidden:SetValue(value) return self:Set(value) end
									return hidden
								end
								return host:AddKeyPicker(pick.Flag or "Keybind",pick)
							end
						end
						if type(compat)=="table" and result.Set then
							function result:OnChanged(callback)
								local callbackField=(methodName=="AddKeybind" or methodName=="AddKeyPicker") and "ChangedCallback" or "Callback"
								local previous=compat[callbackField]
								compat[callbackField]=function(...)
									if previous then previous(...) end
									if callback then callback(...) end
								end
							end
						end
						if compat.Flag and methodName=="AddToggle" then Kovarite.Toggles[compat.Flag]=result end
						local previous=getmetatable(result)
						local previousIndex=previous and previous.__index
						setmetatable(result,{__index=function(item,key)
							if key=="Value" and item.Get then return item:Get() end
							if type(previousIndex)=="function" then return previousIndex(item,key) end
							if type(previousIndex)=="table" then return previousIndex[key] end
						end})
					end
					return result
				end
			end
		end
	end
end

function Kovarite:_Prune()
	local function keep(list,get)
		local w=0
		for i=1,#list do
			local e=list[i]
			local inst=get(e)
			if inst and inst:IsDescendantOf(game) then
				w=w + 1
				list[w]=e
			end
		end
		for i=#list,w + 1,-1 do list[i]=nil end
	end
	keep(self._binds,function(e) return e[1] end)
	keep(self._glass,function(e) return e[1] end)
	keep(self._glassLayers,function(e) return e[1] end)
	keep(self._tips,function(e) return e.label end)
	keep(self._index,function(e) return e.frame end)
	keep(self._scrollers,function(e) return e.holder end)
	local ps,pw=self._paints,0
	for i=1,#ps do
		local p=ps[i]
		if not p[2] or p[2]:IsDescendantOf(game) then
			pw=pw + 1
			ps[pw]=p
		end
	end
	for i=#ps,pw + 1,-1 do ps[i]=nil end
end

-- Optional startup flow. Preview uses the same labels without executing callbacks.
-- The K's upper flourish sits between two diagonal gaps in the transparent
-- artwork. Tint that region independently of the two overlapping body masks.
local function BrandIcon(parent,mark,size,props)
	if mark~=DEFAULT_LOGO then return Icon(parent,mark,size,"Accent",props) end
	-- Compensate for the lavender pixels in the source so Dusk isn't tinted twice.
	local function accent()
		local c=T.Accent
		return Color3.new(c.R*1.57,c.G*1.79,c.B*1.02)
	end
	props.ImageColor3=accent()
	local root=Icon(parent,mark,size,"Accent",props)
	Kovarite:_AddPaint(function() root.ImageColor3=accent() end,root)
	local function body(angle,offset)
		local part=Icon(root,mark,size,"Text",{Size=UDim2.fromScale(1,1),ScaleType=Enum.ScaleType.Fit})
		New("UIGradient",{
			Rotation=angle,Offset=offset,Parent=part,
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(.497,0),
				NumberSequenceKeypoint.new(.503,1),NumberSequenceKeypoint.new(1,1),
			}),
		})
	end
	body(28.81,Vector2.new(-.126,0))
	body(-112.78,Vector2.new(0,-.111))
	return root
end

local function runLoading(gui,title,cfg,preview,logo)
	cfg=type(cfg)=="table" and cfg or {Enabled=cfg==true}
	if cfg.Cover=="theme" then
		local art=artwork[Kovarite.ThemeName]
		cfg=table.clone(cfg)
		cfg.Cover=art and art.Image
		cfg.CoverSize=art and art.Size
		cfg.CoverOffset=art and art.Offset
	end
	local shown=preview or cfg.Enabled~=false
	local steps=cfg.Steps or {}
	if #steps==0 then steps={"Preparing interface"} end
	local minimum=shown and math.max(0,tonumber(cfg.StepTime) or .55) or 0
	local layer,spin,rows,count,fill,status,scroll
	local px,u=UDim2.fromOffset,UDim2.new
	local function nameOf(step)
		return tostring(type(step)=="table" and (step.Title or step.Name or "Loading") or step)
	end
	if shown then
		layer=New("Frame",{Name="Loading",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(6,7,12),
			BackgroundTransparency=.57,BorderSizePixel=0,ZIndex=150,Parent=gui})
		local function box(p,x,y,w,h,c,r)
			return New("Frame",{Position=px(x,y),Size=px(w,h),BackgroundColor3=c or T.Card,
				BackgroundTransparency=c and 0 or 1,BorderSizePixel=0,Parent=p},r and {Corner(r)} or nil)
		end
		local function caption(p,str,x,y,w,h,size,color,center,bold)
			return Text(p,tostring(str),{Position=px(x,y),Size=px(w,h),TextSize=size,TextColor3=color,
				TextXAlignment=center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
				Font=bold and T.FontBold or T.Font,TextTruncate=Enum.TextTruncate.AtEnd})
		end
		local sideOn=cfg.ShowSidebar~=false
		local root=box(layer,0,0,1,1)
		root.AnchorPoint=Vector2.new(.5,.5)
		root.Position=UDim2.fromScale(.5,.5)
		local scale=New("UIScale",{Parent=root})
		local left=box(root,0,0,304,244,T.Side,9)
		local right=box(root,316,0,304,244,T.Card,9)
		right.Visible=sideOn
		for _,p in {left,right} do
			New("UIStroke",{Color=T.Border,Parent=p})
		end
		local function fit()
			local v=gui.AbsoluteSize
			local stack=sideOn and v.X<v.Y
			local w=if stack or not sideOn then 304 else 620
			local h=if stack then 500 else 244
			root.Size=px(w,h)
			right.Position=stack and px(0,256) or px(316,0)
			scale.Scale=math.clamp(math.min((v.X-24)/w,(v.Y-24)/h),.1,1)
		end
		layer:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
		fit()
		New("UIGradient",{Rotation=78,Color=ColorSequence.new(T.Side:Lerp(T.Accent,.21),T.Side),Parent=left})
		left.BackgroundColor3=Color3.new(1,1,1)
		if cfg.Cover then
			local cover=New("ImageLabel",{Name="Cover",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
				Image=resolveIcon(cfg.Cover),ImageRectOffset=cfg.CoverOffset or Vector2.zero,
				ImageRectSize=cfg.CoverSize or Vector2.zero,ScaleType=Enum.ScaleType.Crop,Parent=left},{Corner(9)})
			New("UIGradient",{Rotation=90,Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,.26),NumberSequenceKeypoint.new(.36,.73),
				NumberSequenceKeypoint.new(.78,.94),NumberSequenceKeypoint.new(1,1)}),Parent=cover})
		end
		local mark=cfg.Icon or logo or DEFAULT_LOGO
		BrandIcon(left,mark,64,{Position=px(120,4),ScaleType=Enum.ScaleType.Fit})
		caption(left,cfg.Title or title,12,62,280,36,24,T.Text,true,true)
		caption(left,cfg.Subtitle or "",12,100,280,22,13,T.Text,true,false)
		local details=cfg.Details
		if details==nil then
			local gameTitle=cfg.GameName or game.Name
			local place=cfg.PlaceId or game.PlaceId
			details=gameTitle..(cfg.ShowPlaceId==false and "" or "   ·   Place ID "..tostring(place))
		end
		caption(left,details,10,124,284,20,11,T.Sub,true,false)
		local ring
		ring,spin=Spinner(left,26,{Position=px(152,177)})
		spin(true)
		status=caption(left,"",14,202,276,22,12,T.Accent,true,true)
		caption(right,cfg.SidebarTitle or "Startup",20,13,205,28,15,T.Text,false,true)
		count=caption(right,"",227,13,56,28,12,T.Accent,false,true)
		count.TextXAlignment=Enum.TextXAlignment.Right
		local track=box(right,20,49,264,4,T.Off,2)
		fill=box(track,0,0,0,4,T.Accent,2)
		scroll=New("ScrollingFrame",{Name="Steps",Size=px(272,164),Position=px(16,66),CanvasSize=px(0,#steps*40),
			ScrollingDirection=Enum.ScrollingDirection.Y,BackgroundTransparency=1,BorderSizePixel=0,
			ScrollBarThickness=2,ScrollBarImageColor3=T.Accent,Parent=right})
		rows={}
		for i,step in ipairs(steps) do
			local row=box(scroll,0,(i-1)*40,266,36,T.Accent,5)
			row.BackgroundTransparency=1
			local num=caption(row,string.format("%02d",i),6,0,31,36,11,T.Sub,true,true)
			local check=Icon(row,"check",16,"Accent",{Position=px(13,10),Visible=false})
			local name=caption(row,nameOf(step),43,0,214,36,13,T.Sub,false,false)
			rows[i]=function(done)
				row.BackgroundTransparency=done and 1 or .88
				num.Visible=not done
				check.Visible=done
				num.TextColor3=T.Accent
				name.TextColor3=done and T.Sub or T.Text
			end
		end
	end
	for i,step in ipairs(steps) do
		if not gui.Parent then return end
		if shown then
			rows[i](false)
			status.Text=nameOf(step)
			count.Text=i.." / "..#steps
			scroll.CanvasPosition=Vector2.new(0,math.max(0,i*40-164))
		end
		local started=os.clock()
		local ok,err=true,nil
		if not preview and type(step)=="table" and step.Run then
			ok,err=pcall(step.Run,i,#steps)
		end
		if not gui.Parent then return end
		if not ok then
			warn("Startup step failed: "..nameOf(step),err)
			if shown then
				spin(false)
				status.Text="Failed: "..nameOf(step)
				status.TextColor3=Color3.fromRGB(255,132,141)
				task.wait(2)
				layer:Destroy()
			end
			return false
		end
		local remaining=minimum-(os.clock()-started)
		if remaining>0 then task.wait(remaining) end
		if not gui.Parent then return end
		if shown then
			rows[i](true)
			Tween(fill,{Size=u(i/#steps,0,1,0)},.15)
		end
	end
	if shown then
		spin(false)
		status.Text=cfg.FinishedText or "Ready"
		Icon(status.Parent,"check",24,"Accent",{Position=px(140,165)})
		task.wait(.33)
		if not gui.Parent then return end
		Tween(layer,{BackgroundTransparency=1},.18)
		for _,part in layer:GetDescendants() do
			if part:IsA("TextLabel") then Tween(part,{TextTransparency=1},.18)
			elseif part:IsA("ImageLabel") then Tween(part,{ImageTransparency=1},.18)
			elseif part:IsA("UIStroke") then Tween(part,{Transparency=1},.18) end
			if part:IsA("GuiObject") and part.BackgroundTransparency<1 then
				Tween(part,{BackgroundTransparency=1},.18)
			end
		end
		task.wait(.21)
		layer:Destroy()
	end
	return true
end

-- Illustrated preset switcher. A gallery can use full images or atlas regions.
-- Optional Home dashboard. Reported names are for display only.
local function homePage(tab,parent,opts)
	local player=Players.LocalPlayer
	local function clean(v)
		return type(v)=="string" and v:match("^%s*(.-)%s*$") or ""
	end
	local name=""
	if RunService:IsStudio() then
		name="Roblox Studio"
	else
		local report=identifyexecutor or getexecutorname
		if type(report)=="function" then
			local ok,result=pcall(report)
			if ok then name=clean(result) end
		end
	end
	local known=name~=""
	local pass=false
	for _,entry in ipairs(opts.SupportedExecutors or {}) do
		if known and clean(entry):lower()==name:lower() then pass=true break end
	end
	local status=not known and "Unknown" or pass and "Supported" or "Unsupported"
	local tone=Color3.fromHex(not known and "ffcf76" or pass and "61edbc" or "ff899b")
	local dark=Color3.fromHex("171923")
	local white=Color3.new(1,1,1)
	local dim=UDim2.new
	local px=UDim2.fromOffset
	local root=New("Frame",{Name="Home",BackgroundTransparency=1,Size=dim(1,0,0,310),Parent=parent})
	local function card(id,button)
		local f=New(button and "TextButton" or "Frame",{Name=id,BackgroundColor3=id=="Compatibility" and dark or "$Card",GlassKey="Solid",Parent=root},{Corner(8),Stroke("Border",.1)})
		if button then f.Text="" f.AutoButtonColor=false end
		return f
	end
	local function tint(f,color)
		New("Frame",{Size=dim(1,0,1,0),BackgroundColor3=color,BorderSizePixel=0,Parent=f},{Corner(8),
			New("UIGradient",{Rotation=25,Transparency=NumberSequence.new(.77,1)})})
	end
	local function label(f,x,y,width,str,size,color,bold)
		return Text(f,str,{Position=px(x,y),Size=dim(1,-width,0,26),TextSize=size,TextColor3=color or "$Text",Font=bold and T.FontBold or T.Font,TextTruncate=Enum.TextTruncate.AtEnd})
	end
	local hero=card("Profile")
	local art=New("ImageLabel",{Size=dim(1,0,1,0),BackgroundColor3=dark,ScaleType=Enum.ScaleType.Crop,Parent=hero},{Corner(8)})
	local function paint()
		local pic=artwork[Kovarite.ThemeName] or artwork.Lunar
		art.Image=pic.Image art.ImageRectOffset=pic.Offset art.ImageRectSize=pic.Size
	end
	paint()
	Kovarite:_AddPaint(paint,art)
	New("Frame",{Size=dim(1,0,1,0),BackgroundColor3=dark,Parent=hero},{Corner(8),New("UIGradient",{Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,.02),NumberSequenceKeypoint.new(.47,.13),NumberSequenceKeypoint.new(1,.9)})})})
	local avatar=New("ImageLabel",{Name="Headshot",BackgroundColor3=dark,Image="rbxthumb://type=AvatarHeadShot&id="..player.UserId.."&w=150&h=150",Parent=hero},{Corner(11),Stroke("Accent",.15)})
	local greet=label(hero,0,0,0,"Hello, "..player.DisplayName,22,white,true)
	local handle=label(hero,0,0,0,"@"..player.Name,13,Color3.fromHex("d9dbea"))
	local server=card("Server")
	tint(server,"$Accent")
	local function title(f,icon,str)
		Icon(f,icon,17,"Accent",{Position=px(18,18)})
		label(f,44,13,55,str,14,nil,true)
	end
	title(server,"monitor","Server")
	local count=label(server,18,50,30,"",13)
	local fill=New("Frame",{BackgroundColor3="$Accent",Parent=New("Frame",{Position=px(18,83),Size=dim(1,-36,0,5),BackgroundColor3="$Off",Parent=server},{Corner(3)})},{Corner(3)})
	local function metric(x,icon,caption)
		Icon(server,icon,15,"Sub",{Position=dim(x,17,0,105)})
		local title=label(server,0,0,0,caption,11,"$Sub")
		title.Position=dim(x,38,0,99) title.Size=dim(.5,-40,0,26)
		local v=label(server,0,0,0,"",12,nil,true)
		v.Position=dim(x,18,0,121) v.Size=dim(.5,-22,0,26)
		return v
	end
	local ping,elapsed=metric(0,"activity","Ping"),metric(.5,"clock","Session")
	local start=os.clock()
	local function tickStats()
		local n,m=#Players:GetPlayers(),Players.MaxPlayers
		count.Text="Players    "..n.." / "..m
		fill.Size=dim(math.clamp(n/math.max(m,1),0,1),0,1,0)
		local secs=math.floor(os.clock()-start)
		elapsed.Text=string.format("%02d:%02d:%02d",secs//3600,secs//60%60,secs%60)
		local ok,v=pcall(player.GetNetworkPing,player)
		ping.Text=ok and v>0 and math.round(v*1000).." ms" or "Local"
	end
	tickStats()
	task.spawn(function()
		while root:IsDescendantOf(game) and not Kovarite._dead do
			task.wait(1)
			if root:IsDescendantOf(game) and tab._page.Visible and tab._ctx.win.Visible then tickStats() end
		end
	end)
	local client=card("Compatibility")
	tint(client,tone)
	Icon(client,"box",17,"Text",{Position=px(18,18),ImageColor3=tone})
	label(client,44,13,55,"Compatibility",14,white,true)
	label(client,18,54,34,known and name or "Unidentified client",19,white,true).Name="ClientName"
	local badge=New("Frame",{Position=px(18,105),Size=px(textWidth(status,fs(12),T.FontBold)+49,31),BackgroundColor3=tone,BackgroundTransparency=.84,Parent=client},{Corner(11)})
	Icon(badge,not known and "info" or pass and "check-circle" or "x",15,"Text",{Position=px(11,8),ImageColor3=tone})
	label(badge,32,2,35,status,12,tone,true).Name="Status"
	local links={}
	for i,opt in ipairs(opts.Shortcuts or {}) do
		local btn=card("Shortcut",true)
		local icon=New("Frame",{Position=px(15,17),Size=px(40,40),BackgroundColor3="$Accent",BackgroundTransparency=.84,Parent=btn},{Corner(7)})
		Icon(icon,opt.Icon or "grid",20,"Accent",{Position=px(10,10)})
		label(btn,68,11,98,opt.Title,14,nil,true)
		label(btn,68,35,98,opt.Description or "",11,"$Sub")
		Icon(btn,"chevron-right",16,"Sub",{Position=dim(1,-30,0,29)})
		btn.MouseEnter:Connect(function() Tween(icon,{BackgroundTransparency=.6}) end)
		btn.MouseLeave:Connect(function() Tween(icon,{BackgroundTransparency=.84}) end)
		btn.Activated:Connect(function() safe(opt.Callback) end)
		links[i]=btn
	end
	local function layout()
		local width=root.AbsoluteSize.X
		local narrow=width<535
		local small=width<380
		local pad=small and 15 or 23
		local side=small and 57 or 82
		local x=pad+side+pad
		hero.Size=dim(1,0,0,side+pad*2)
		avatar.Position=px(pad,pad) avatar.Size=px(side,side)
		greet.TextSize=fs(small and 16 or 22)
		greet.Position=px(x,pad+side/2-27) handle.Position=px(x,pad+side/2+2)
		greet.Size=dim(1,-x-12,0,29) handle.Size=greet.Size
		local y=side+pad*2+14
		local function place(f,i,h,one)
			local col=one and 0 or (i-1)%2
			f.Position=dim(col*.5,7*col,0,y+(narrow and i-1 or (i-1)//2)*(h+14))
			f.Size=dim(one and 1 or .5,one and 0 or -7,0,h)
		end
		place(server,narrow and 2 or 1,160,narrow)
		place(client,narrow and 1 or 2,160,narrow)
		y+=narrow and 348 or 174
		for i,btn in ipairs(links) do place(btn,i,74,narrow or i==#links and i%2==1) end
		root.Size=dim(1,0,0,y-14+88*math.ceil(#links/(narrow and 1 or 2)))
	end
	root:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
	layout()
	return {Name=name,Status=status,Supported=pass,Frame=root,Artwork=art}
end

local function gallery(tab,parent,spec)
	local options=spec.Items
	assert(type(options)=="table" and #options>0,"AddGallery requires Items")
	local holder=New("Frame",{Name="Gallery",Size=UDim2.new(1,0,0,86),BackgroundTransparency=1,Parent=parent})
	local buttons,selected={},nil
	local picker={}
	function picker:Get() return selected end
	function picker:Set(value,silent)
		if value~=nil and not buttons[value] then return false end
		selected=value
		for key,b in buttons do
			local on=value==key
			b.check.Visible=on
			b.stroke.Thickness=on and 2 or 1
			Tween(b.stroke,{Transparency=on and 0 or .87},.12)
		end
		if spec.Flag then Kovarite.Flags[spec.Flag]=value end
		if not silent then safe(spec.Callback,value) end
		return true
	end
	local function flow()
		local cols=math.max(1,math.min(#options,math.floor((holder.AbsoluteSize.X+12)/129)))
		if cols==3 and #options==4 then cols=2 end
		local height=cols<3 and 70 or (holder.AbsoluteSize.X<625 and 76 or 86)
		holder.Size=UDim2.new(1,0,0,math.ceil(#options/cols)*(height+10)-10)
		for i,item in ipairs(options) do
			local tile=buttons[item.Title].tile
			local j=(i-1)%cols
			tile.Size=UDim2.new(1/cols,-12+12/cols,0,height)
			tile.Position=UDim2.new(j/cols,j*12/cols,0,math.floor((i-1)/cols)*(height+10))
		end
	end
	for _,item in ipairs(options) do
		local title=item.Title
		assert(title and not buttons[title],"Gallery titles must be unique")
		local tile=New("ImageButton",{
			Name=title,BackgroundColor3=item.Color or T.Element,AutoButtonColor=false,BorderSizePixel=0,
			Image=resolveIcon(item.Image) or "",ImageRectOffset=item.Offset or Vector2.zero,
			ImageRectSize=item.Size or Vector2.zero,ScaleType=Enum.ScaleType.Crop,Parent=holder,
		},{Corner(7)})
		local edge=New("UIStroke",{Color="$Accent",Transparency=.87,Parent=tile})
		local shade=New("Frame",{BackgroundColor3=Color3.fromRGB(7,8,17),BorderSizePixel=0,
			Size=UDim2.fromScale(1,1),Parent=tile},{Corner(7),New("UIGradient",{Rotation=90,Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,.99),NumberSequenceKeypoint.new(.42,.86),NumberSequenceKeypoint.new(1,.12)})})})
		Text(tile,title,{Font=T.FontBold,TextSize=14,TextColor3=Color3.new(1,1,1),TextTruncate=Enum.TextTruncate.AtEnd,
			Position=UDim2.new(0,12,1,-32),Size=UDim2.new(1,-20,0,23)})
		local check=New("Frame",{Position=UDim2.new(1,-31,0,9),Size=UDim2.fromOffset(21,21),
			BackgroundColor3="$Accent",Visible=false,Parent=tile},{Corner(10)})
		Icon(check,"check",15,"OnAccent",{Position=UDim2.fromOffset(3,3)})
		buttons[title]={tile=tile,stroke=edge,check=check}
		tile.MouseEnter:Connect(function()
			if selected~=title then Tween(edge,{Transparency=.27}) end
			Tween(shade,{BackgroundTransparency=.17})
		end)
		tile.MouseLeave:Connect(function()
			if selected~=title then Tween(edge,{Transparency=.87}) end
			Tween(shade,{BackgroundTransparency=0})
		end)
		tile.Activated:Connect(function() picker:Set(title) end)
		table.insert(Kovarite._index,{title=title,desc=spec.Title or "Preset",frame=tile,ctx=tab._ctx})
	end
	holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(flow)
	flow()
	if spec.Flag then Kovarite.Options[spec.Flag]=picker end
	picker:Set(spec.Default,true)
	return picker
end

function Kovarite:CreateWindow(o)
	o=o or {}
	local normalDisplayOrder=o.DisplayOrder or 2147483647
	-- Accept the most-used Obsidian/Linoria window options without changing
	-- Kovarite's native configuration format.
	o.SubTitle=o.SubTitle or o.Footer
	o.ToggleKey=o.ToggleKey or o.ToggleKeybind
	if typeof(o.Size)=="UDim2" then
		o.Size=Vector2.new(o.Size.X.Offset,o.Size.Y.Offset)
	end
	if o.AlwaysOnTop then o.DisplayOrder=2147483647 end
	self:_OpenConfigs(o.ConfigKey)
	if o.ToggleKey then self.ToggleKeys={ o.ToggleKey } end
	if o.ToggleKeys then self.ToggleKeys=o.ToggleKeys end
	if type(o.Themes) == "table" then self:AddThemes(o.Themes) end
	if o.Theme then
		self._wantTheme=o.Theme
		self:SetTheme(o.Theme)
	end
	if o.Glass ~= nil then self:SetGlass(o.Glass) end

	local parent=Players.LocalPlayer:WaitForChild("PlayerGui")
	local gui=New("ScreenGui",{
		Name="Kovarite",ResetOnSpawn=false,DisplayOrder=o.DisplayOrder or 2147483647,
		ZIndexBehavior=Enum.ZIndexBehavior.Sibling,IgnoreGuiInset=true,
	})

	gui.Parent=parent
	self.Gui=gui
	gui.Destroying:Connect(function() if not self._dead then self:Destroy() end end)
	task.spawn(function()
		while gui.Parent do
			task.wait(6)
			pcall(Kovarite._Prune,Kovarite)
		end
	end)
	setupTooltip(gui)

	local size=o.Size or Vector2.new(900,632)
	local tabW=o.TabWidth or 192
	local fullW,miniW=tabW,o.CollapsedWidth or 60
	local collapsed=false
	local collapseHooks={}
	local setCollapsed
	local main=New("Frame",{
		Size=UDim2.fromOffset(size.X,size.Y),Position=UDim2.new(0.5,-size.X / 2,0.5,-size.Y / 2),
		BackgroundColor3="$Window",ClipsDescendants=false,Parent=gui,
	},{ Corner(10),Stroke("Border",0.1) })
	local scale=New("UIScale",{ Parent=main })
	local function maxFit()
		local vp=gui.AbsoluteSize
		if vp.X <= 0 or vp.Y <= 0 then
			local cam=workspace.CurrentCamera
			vp=cam and cam.ViewportSize or Vector2.new(1280,720)
		end
		return Vector2.new(math.clamp(vp.X - 24,300,math.max(300,size.X)),math.clamp(vp.Y - 24,240,math.max(240,size.Y)))
	end
	if not game:IsLoaded() then game.Loaded:Wait() end
	local startFit=maxFit()
	main.Size=UDim2.fromOffset(startFit.X,startFit.Y)
	main.AnchorPoint=Vector2.new(.5,.5)
	main.Position=UDim2.fromScale(.5,.5)
	local manualSize=false
	local function bound(pos)
		if not o.KeepOnScreen then return pos end
		local cap=(gui.AbsoluteSize-Vector2.new(main.Size.X.Offset,main.Size.Y.Offset))/2
		local dx,dy=math.max(0,cap.X),math.max(0,cap.Y)
		return UDim2.new(.5,math.clamp(pos.X.Offset,-dx,dx),.5,math.clamp(pos.Y.Offset,-dy,dy))
	end
	local function fit()
		if not gui.Parent then return end
		local m=maxFit()
		local cur=main.Size
		if manualSize then
			main.Size=UDim2.fromOffset(math.min(cur.X.Offset,m.X),math.min(cur.Y.Offset,m.Y))
		else
			main.Size=UDim2.fromOffset(m.X,m.Y)
		end
		main.Position=bound(main.Position)
		if setCollapsed and o.Collapsible~=false then
			setCollapsed(o.Collapsed==true or main.Size.X.Offset<755,true)
		end
	end
	connect(gui:GetPropertyChangedSignal("AbsoluteSize"),fit)
	local function snapMain()
		if scale.Scale ~= 1 then return end
		local a=main.AbsolutePosition
		local dx,dy=math.floor(a.X + 0.5) - a.X,math.floor(a.Y + 0.5) - a.Y
		if math.abs(dx) < 0.01 and math.abs(dy) < 0.01 then return end
		local p=main.Position
		main.Position=UDim2.new(p.X.Scale,p.X.Offset + dx,p.Y.Scale,p.Y.Offset + dy)
	end

	local sidebar=New("Frame",{
		Size=UDim2.new(0,tabW,1,0),BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=main,
	},{ Corner(10) })
	GlassLayer(sidebar,"Side",{
		{ AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,12,1,0) },

	})
	New("Frame",{
		AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,12,1,0),
		BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=sidebar,
	})

	New("Frame",{
		AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,1,1,0),
		BackgroundColor3="$Border",BorderSizePixel=0,Parent=sidebar,
	})
	local logoClip=New("Frame",{
		Size=UDim2.new(1,0,0,64),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Parent=sidebar,
	})
	local logo=New("Frame",{
		Size=UDim2.new(1,12,1,0),BackgroundColor3="$Accent",BorderSizePixel=0,Parent=logoClip,
	},{
		Corner(8),
		New("UIGradient",{
			Rotation=90,
			Transparency=NumberSequence.new({ NumberSequenceKeypoint.new(0,0.95),NumberSequenceKeypoint.new(1,1) }),
		}),
	})
	local logoText=Text(logoClip,TC(o.Title or o.Name or "Kovarite"),{
		Position=UDim2.fromOffset(18,0),Size=UDim2.new(1,-18,1,0),Font=o.LogoFont or T.FontBold,
		TextSize=22,TextColor3="$Text",
	})
	local logoFull=TC(o.Title or o.Name or "Kovarite")
	local mark=o.Logo or DEFAULT_LOGO
	local brand=BrandIcon(logoClip,mark,46,{
		Name="Brand",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(31,32),ScaleType=Enum.ScaleType.Fit,
	})
	local function applyLogo()
		brand.Position=collapsed and UDim2.fromScale(.5,.5) or UDim2.fromOffset(31,32)
		brand.Size=collapsed and UDim2.fromOffset(48,48) or UDim2.fromOffset(46,46)
		logoText.Visible=not collapsed
	end

	local profileH=o.Profile ~= false and 74 or 0
	local profileInfo
	local side=New("ScrollingFrame",{
		Position=UDim2.fromOffset(0,64),Size=UDim2.new(1,0,1,-(64 + profileH)),BackgroundTransparency=1,BorderSizePixel=0,
		ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=sidebar,
	},{ List(4),Pad(12,6,12,12) })
	if profileH > 0 then
		local lp=Players.LocalPlayer
		local pf=New("Frame",{
			AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,profileH),
			BackgroundTransparency=1,Parent=sidebar,
		})
		New("Frame",{
			Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,0,1),BackgroundColor3="$Border",
			BackgroundTransparency=0.3,BorderSizePixel=0,Parent=pf,
		})
		local av=New("ImageLabel",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,16,0.5,0),Size=UDim2.fromOffset(36,36),
			BackgroundColor3="$Element",Image="",Parent=pf,
		},{ Corner(16),Stroke("Border",0.3) })
		if lp then av.Image="rbxthumb://type=AvatarHeadShot&id=" .. lp.UserId .. "&w=150&h=150" end
		profileInfo=New("Frame",{
			Position=UDim2.fromOffset(62,0),Size=UDim2.new(1,-62,1,0),BackgroundTransparency=1,
			ClipsDescendants=true,Parent=pf,
		})
		local nameL=Text(profileInfo,lp and lp.DisplayName or "Player",{
			Position=UDim2.fromOffset(0,18),Size=UDim2.new(1,0,0,18),Font=T.FontBold,TextSize=13,
			TextTruncate=Enum.TextTruncate.AtEnd,
		})
		local handleL=Text(profileInfo,"@" .. (lp and lp.Name or "player"),{
			Position=UDim2.fromOffset(0,39),Size=UDim2.new(1,0,0,16),TextSize=11,TextColor3="$Sub",
			TextTruncate=Enum.TextTruncate.AtEnd,
		})
		attachTip(nameL,lp and lp.DisplayName or "Player",true)
		attachTip(handleL,"@" .. (lp and lp.Name or "player"),true)
	end

	local header=New("Frame",{
		Position=UDim2.fromOffset(tabW + 1,0),Size=UDim2.new(1,-(tabW + 1),0,60),
		BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=main,
	},{ Corner(8) })
	GlassLayer(header,"Side",{
		{ Size=UDim2.new(0,12,1,0) },
		{ AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,12) },
	})
	New("Frame",{
		Size=UDim2.new(0,12,1,0),BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=header,
	})
	New("Frame",{
		AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,12),
		BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=header,
	})
	New("Frame",{
		AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,1),
		BackgroundColor3="$Border",BorderSizePixel=0,Parent=header,
	})
	local searchW=o.Search ~= false and (o.SearchWidth or 211) or 0
	local headerTitle=Text(header,"",{
		Position=UDim2.fromOffset(69,0),Size=UDim2.new(1,-(195+searchW),1,0),TextColor3="$Text",TextSize=16,Font=T.FontBold,
		RichText=true,TextTruncate=Enum.TextTruncate.AtEnd,
	})
	if o.Collapsible ~= false then
		New("Frame",{Position=UDim2.fromOffset(53,20),Size=UDim2.fromOffset(1,20),BackgroundColor3="$Border",BorderSizePixel=0,Parent=header})
		local cbtn=New("TextButton",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(28,28),
			BackgroundColor3="$Hover",BackgroundTransparency=1,Text="",AutoButtonColor=false,Parent=header,
		},{ Corner(6) })
		local cname
		for _,n in ipairs({ "panel-left","sidebar","menu","align-justify" }) do
			if IconAssets["lucide-" .. n] or IconAssets[n] then
				cname=n
				break
			end
		end
		local cic
		if cname then
			cic=Icon(cbtn,cname,16,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5) })
		else
			cic=Text(cbtn,"=",{
				Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,Font=T.FontBold,
				TextSize=18,TextColor3="$Sub",
			})
		end
		local prop=cic:IsA("ImageLabel") and "ImageColor3" or "TextColor3"
		cbtn.MouseEnter:Connect(function() Tween(cbtn,{ BackgroundTransparency=0 }) Tween(cic,{ [prop]=T.Text }) end)
		cbtn.MouseLeave:Connect(function() Tween(cbtn,{ BackgroundTransparency=1 }) Tween(cic,{ [prop]=T.Sub }) end)
		cbtn.MouseButton1Click:Connect(function() setCollapsed(not collapsed) end)
		table.insert(Kovarite._tips,{ label=cbtn,text="Collapse Sidebar",cut=true })
	end

	local content=New("Frame",{
		Position=UDim2.fromOffset(tabW + 1,60),Size=UDim2.new(1,-(tabW + 1),1,-92),
		BackgroundColor3="$Panel",BorderSizePixel=0,ClipsDescendants=true,Parent=main,
	})

	local paper=New("ImageLabel",{Name="Wallpaper",Size=UDim2.fromScale(1,1),ScaleType=Enum.ScaleType.Crop,BackgroundTransparency=1,Parent=content})
	local starsOn=o.Stars==true
	local starLayer=New("Frame",{
		Name="Stars",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,
		ClipsDescendants=true,Active=false,Visible=starsOn,Parent=content,
	})
	local stars={}
	for i=1,math.max(1,math.floor(o.StarCount or 3)) do
		local f=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(80,2),BackgroundColor3=o.StarColor or "$Accent",
			BorderSizePixel=0,BackgroundTransparency=1,Visible=false,Parent=starLayer,
		},{
			Corner(1),
			New("UIGradient",{
				Transparency=NumberSequence.new({ NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0) }),
			}),
		})
		stars[i]={ frame=f,wait=2 + math.random() * 4 + i,active=false }
	end

	local function spawnStar(st)
		local sc=scale.Scale
		local w,h=content.AbsoluteSize.X / sc,content.AbsoluteSize.Y / sc
		if w < 10 or h < 10 then
			st.wait=0.5
			return
		end
		local ang=math.rad(math.random(22,52))
		local len=math.random(70,130)
		local x,y
		if math.random() < 0.7 then
			x,y=math.random() * w * 1.1 - w * 0.1,-len * 0.5
		else
			x,y=-len * 0.5,math.random() * h * 0.6
		end
		st.dx,st.dy=math.cos(ang),math.sin(ang)
		st.x,st.y,st.dist,st.speed=x,y,0,math.random(420,700)
		st.total=math.min((w + len - x) / st.dx,(h + len - y) / st.dy)
		st.frame.Size=UDim2.fromOffset(len,2)
		st.frame.Rotation=math.deg(ang)
		st.frame.BackgroundTransparency=1
		st.frame.Position=UDim2.fromOffset(x,y)
		st.frame.Visible=true
		st.active=true
	end

	connect(RunService.RenderStepped,function(dt)
		if not starsOn or Kovarite.ReducedMotion or not main.Visible then return end
		dt=math.min(dt,0.05)
		for _,st in ipairs(stars) do
			if st.active then
				st.dist=st.dist + st.speed * dt
				local p=st.dist / st.total
				if p >= 1 then
					st.active=false
					st.frame.Visible=false
					st.wait=4 + math.random() * 7
				else
					st.frame.Position=UDim2.fromOffset(st.x + st.dx * st.dist,st.y + st.dy * st.dist)
					st.frame.BackgroundTransparency=1 - math.min(1,p * 8,(1 - p) * 5) * 0.9
				end
			else
				st.wait=st.wait - dt
				if st.wait <= 0 then spawnStar(st) end
			end
		end
	end)

	local footer=New("Frame",{Name="Status",AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,tabW,1,0),
		Size=UDim2.new(1,-tabW,0,32),BackgroundColor3="$Side",Parent=main},{Corner(8)})
	New("Frame",{Size=UDim2.new(1,0,0,12),BackgroundColor3="$Side",BorderSizePixel=0,Parent=footer})
	New("Frame",{Size=UDim2.new(1,0,0,1),BackgroundColor3="$Border",BorderSizePixel=0,Parent=footer})
	New("Frame",{Position=UDim2.fromOffset(18,13),Size=UDim2.fromOffset(6,6),BackgroundColor3=Color3.fromRGB(99,230,191),Parent=footer},{Corner(3)})
	local status=Text(footer,o.Status or "Ready",{Position=UDim2.fromOffset(32,0),Size=UDim2.new(1,-206,1,0),TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,TextSize=11})
	local hintKey=Icon(footer,"keyboard",16,"Sub",{Position=UDim2.new(1,-162,0,8)})
	local subtitle=Text(footer,o.SubTitle or (UIS.TouchEnabled and "Tap − to hide" or "Insert to minimize"),{Position=UDim2.new(1,-139,0,0),Size=UDim2.new(0,116,1,0),TextSize=11,TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd})
	footer:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		local wide=footer.AbsoluteSize.X>340
		hintKey.Visible=wide
		subtitle.Visible=wide
		status.Size=UDim2.new(1,wide and -206 or -54,1,0)
	end)

	local back=New("TextButton",{Text="",Active=true,Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(),BackgroundTransparency=.46,ZIndex=17,Visible=false,Parent=main},{Corner(9)})
	back.Activated:Connect(function() setCollapsed(true) end)
	setCollapsed=function(v,instant)
		collapsed=v and true or false
		local drawer=main.Size.X.Offset<510
		local w=(collapsed or drawer) and miniW or fullW
		sidebar.ZIndex=drawer and 18 or 1
		back.Visible=drawer and not collapsed
		local t=instant and 0 or 0.2
		Tween(sidebar,{ Size=UDim2.new(0,collapsed and miniW or fullW,1,0) },t)
		Tween(footer,{Position=UDim2.new(0,w,1,0),Size=UDim2.new(1,-w,0,32)},t)
		Tween(header,{ Position=UDim2.fromOffset(w + 1,0),Size=UDim2.new(1,-(w + 1),0,60) },t)
		Tween(content,{ Position=UDim2.fromOffset(w + 1,60),Size=UDim2.new(1,-(w + 1),1,-92) },t)
		if collapsed then
			logoText.Text=logoFull:match("^" .. utf8.charpattern) or "N"
			logoText.TextXAlignment=Enum.TextXAlignment.Center
			logoText.Position=UDim2.fromOffset(0,0)
			logoText.Size=UDim2.fromScale(1,1)
		else
			logoText.Text=logoFull
			logoText.TextXAlignment=Enum.TextXAlignment.Left
			logoText.Position=UDim2.fromOffset(60,0)
			logoText.Size=UDim2.new(1,-62,1,0)
		end
		applyLogo()
		if profileInfo then profileInfo.Visible=not collapsed end
		for _,fn in ipairs(collapseHooks) do fn(collapsed) end
	end
	setCollapsed(o.Collapsed == true or startFit.X<755,true)
	task.defer(fit)

	if o.Resizable ~= false then
		local baseMin=o.MinSize or Vector2.new(math.max(520,math.floor(size.X * 0.72)),math.max(340,math.floor(size.Y * 0.72)))
		local grip=New("TextButton",{
			AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-3,1,-3),Size=UDim2.fromOffset(18,18),
			BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=25,Parent=main,
		})
		local dots={}
		for _,p in ipairs({ { 12,4 },{ 8,8 },{ 12,8 },{ 4,12 },{ 8,12 },{ 12,12 } }) do
			table.insert(dots,New("Frame",{
				Position=UDim2.fromOffset(p[1],p[2]),Size=UDim2.fromOffset(2,2),BackgroundColor3="$Sub",
				BorderSizePixel=0,ZIndex=26,Parent=grip,
			},{ Corner(1) }))
		end
		local resizing,startMouse,startSize,startPos=false,Vector2.zero,size,main.Position
		local function dotsColor(c) for _,d in ipairs(dots) do Tween(d,{ BackgroundColor3=c }) end end
		grip.MouseEnter:Connect(function() dotsColor(T.Accent) end)
		grip.MouseLeave:Connect(function() if not resizing then dotsColor(T.Sub) end end)
		grip.InputBegan:Connect(function(i)
			if isPress(i) then
				manualSize=true
				resizing=true
				startPos=main.Position
				startMouse=Vector2.new(i.Position.X,i.Position.Y)
				startSize=Vector2.new(main.Size.X.Offset,main.Size.Y.Offset)
			end
		end)
		connect(UIS.InputChanged,function(i)
			if resizing and isMove(i) then
				local d=(Vector2.new(i.Position.X,i.Position.Y) - startMouse) / scale.Scale
				local maxSize=maxFit()
				local minSize=Vector2.new(math.min(baseMin.X,maxSize.X),math.min(baseMin.Y,maxSize.Y))
				main.Size=UDim2.fromOffset(
					math.clamp(startSize.X + d.X,minSize.X,maxSize.X),
					math.clamp(startSize.Y + d.Y,minSize.Y,maxSize.Y)
				)
				main.Position=startPos+UDim2.fromOffset((main.Size.X.Offset-startSize.X)/2,(main.Size.Y.Offset-startSize.Y)/2)
			end
		end)
		connect(UIS.InputEnded,function(i)
			if resizing and isPress(i) then
				resizing=false
				main.Position=bound(main.Position)
				dotsColor(T.Sub)
			end
		end)
	end

	local dragging,dragStart,startPos
	local reset=New("TextButton",{
		Name="Recenter",Text="Recenter",TextSize=13,Font=T.FontBold,TextColor3="$OnAccent",
		BackgroundColor3="$Accent",Size=UDim2.fromOffset(116,40),Position=UDim2.new(.5,-58,1,-64),
		ZIndex=110,Visible=false,Parent=gui,
	},{Corner(12),Stroke("Border",.2)})
	local function checkEdges()
		local p=main.AbsolutePosition-gui.AbsolutePosition
		local w=main.AbsoluteSize.X
		local v=gui.AbsoluteSize
		reset.Visible=main.Visible and not dragging and not o.KeepOnScreen and
			(p.Y<0 or p.Y>v.Y-42 or p.X+w<math.min(w,300) or p.X>v.X-120)
	end
	local function center()
		dragging=nil
		main.Position=UDim2.fromScale(.5,.5)
		reset.Visible=false
	end
	reset.Activated:Connect(center)
	main:GetPropertyChangedSignal("Visible"):Connect(checkEdges)
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() task.defer(checkEdges) end)
	local function dragZone(frame)
		frame.InputBegan:Connect(function(i)
			if isPress(i) and scale.Scale==1 and not dragging then
				dragging,dragStart,startPos=i,i.Position,main.Position
				reset.Visible=false
			end
		end)
	end
	dragZone(header)
	dragZone(logo)
	connect(UIS.InputChanged,function(i)
		if dragging and isMove(i) then
			local d=(i.Position - dragStart) / scale.Scale
			main.Position=bound(UDim2.new(.5,startPos.X.Offset + d.X,.5,startPos.Y.Offset+d.Y))
		end
	end)
	connect(UIS.InputEnded,function(i)
		if dragging and (dragging==i or i.UserInputType==Enum.UserInputType.MouseButton1) then
			dragging=nil
			snapMain()
			checkEdges()
		end
	end)

	local win={ Tabs={},Visible=true,Gui=gui }
	function win:Center() center() end
	function win:SetStatus(value) status.Text=tostring(value) end
	function win:GetStatus() return status.Text end
	function win:SetFooter(value) self:SetStatus(value) end
	function win:ChangeTitle(value) headerTitle.Text=TC(value) end
	function win:SetBackgroundImage(value) self:SetBackground(value) end
	function win:SetAlwaysOnTop(value)
		self.Gui.DisplayOrder=value and 2147483647 or normalDisplayOrder
	end
	function win:ShowTabInfo(name,description)
		self:SetStatus(tostring(name or "") .. (description and ("  /  " .. tostring(description)) or ""))
	end
	function win:HideTabInfo() self:SetStatus(o.Status or "Ready") end
	win._main,win._scale=main,scale
	local opacity=math.clamp(o.BackgroundOpacity or .48,0,1)
	local override=o.Background
	function win:_wall(name)
		local pic=artwork[name]
		paper.Image=override and resolveIcon(override) or pic and pic.Image or ""
		paper.ImageRectOffset=not override and pic and pic.Offset or Vector2.zero
		paper.ImageRectSize=not override and pic and pic.Size or Vector2.zero
		paper.ImageTransparency=1-opacity
		if self._gallery then self._gallery:Set(pic and name or nil,true) end
		if o.ThemeStatus then self:SetStatus(name) end
	end
	function win:SetBackground(image)
		override=image
		self:_wall(Kovarite.ThemeName)
	end
	function win:SetBackgroundOpacity(n)
		opacity=math.clamp(n,0,1)
		paper.ImageTransparency=1-opacity
	end
	win:_wall(self.ThemeName)
	table.insert(self.Windows,win)
	main.Visible=false
	win.Visible=false
	win._intro=true

	local function control(iconName,x,cb)
		local b=New("TextButton",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,x,0.5,0),Size=UDim2.fromOffset(28,28),
			BackgroundColor3="$Hover",BackgroundTransparency=1,Text="",AutoButtonColor=false,Parent=header,
		},{ Corner(6) })
		local ic=Icon(b,iconName,16,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5) })
		b.MouseEnter:Connect(function() Tween(b,{ BackgroundTransparency=0 }) Tween(ic,{ ImageColor3=T.Text }) end)
		b.MouseLeave:Connect(function() Tween(b,{ BackgroundTransparency=1 }) Tween(ic,{ ImageColor3=T.Sub }) end)
		b.MouseButton1Click:Connect(cb)
	end
	local pickerOverlay
	local function closePicker()
		local ov=pickerOverlay
		if not ov then return end
		pickerOverlay=nil
		Kovarite._glassPaint=nil
		local pop=ov:FindFirstChild("Popup")
		local sc=pop and pop:FindFirstChildOfClass("UIScale")
		if sc then Tween(sc,{ Scale=0.9 },0.1) end
		task.delay(0.1,function() ov:Destroy() end)
	end

	local function openPicker()
		if pickerOverlay then
			closePicker()
			return
		end
		local ov=New("TextButton",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=30,Parent=main,
		})
		pickerOverlay=ov
		ov.MouseButton1Click:Connect(closePicker)
		local pop=New("Frame",{
			Name="Popup",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-14,0,58),Size=UDim2.fromOffset(math.min(350,main.Size.X.Offset-28),0),
			AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",GlassKey="Popup",ZIndex=31,Parent=ov,
		},{ Corner(8),Stroke("Border",0),Pad(6,6,6,6),List(2) })
		local factor=math.clamp((main.Size.Y.Offset-68)/399,.42,1)
		local sc=New("UIScale",{Scale=factor*.93,Parent=pop})
		Tween(sc,{Scale=factor},.14)
		local title=Text(pop,"Theme",{ Size=UDim2.new(1,0,0,24),Font=T.FontBold,TextSize=12,TextColor3="$Sub",ZIndex=32 })
		Pad(8,0,0,0).Parent=title
		local grid=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=1,ZIndex=32,Parent=pop,
		},{
			New("UIGridLayout",{ CellSize=UDim2.new(0.5,-2,0,34),CellPadding=UDim2.fromOffset(4,4),SortOrder=Enum.SortOrder.LayoutOrder }),
		})
		local slot=0
		for _,name in ipairs(ThemeOrder) do
			local th=Themes[name]
			if th then
				local active=Kovarite.ThemeName == name
				slot=slot + 1
				local item=New("TextButton",{
					BackgroundColor3="$Hover",BackgroundTransparency=active and 0.35 or 1,
					AutoButtonColor=false,Text="",ZIndex=32,LayoutOrder=slot,Parent=grid,
				},{ Corner(6) })
				local chips=New("Frame",{
					AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,10,0.5,0),Size=UDim2.fromOffset(36,16),
					BackgroundTransparency=1,ZIndex=33,Parent=item,
				},{
					New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder }),
				})
				for _,c in ipairs({ th.Window,th.Hover,th.Accent }) do
					New("Frame",{
						Size=UDim2.fromOffset(10,16),BackgroundColor3=c,BorderSizePixel=0,ZIndex=33,Parent=chips,
					},{ Corner(3),New("UIStroke",{ Color=th.Border,Thickness=1 }) })
				end
				Text(item,name,{ Position=UDim2.fromOffset(58,0),Size=UDim2.new(1,-86,1,0),ZIndex=33 })
				if active then
					Icon(item,"check",14,"Accent",{ AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),ZIndex=33 })
				end
				item.MouseEnter:Connect(function() if not active then Tween(item,{ BackgroundTransparency=0.6 }) end end)
				item.MouseLeave:Connect(function() if not active then Tween(item,{ BackgroundTransparency=1 }) end end)
				item.MouseButton1Click:Connect(function()
					Kovarite:SetTheme(name)
					closePicker()
				end)
			end
		end

		Kovarite:_CustomPanel(ov,closePicker,{})

		local glassRow=New("TextButton",{
			Size=UDim2.new(1,0,0,34),BackgroundColor3="$Hover",BackgroundTransparency=0.6,
			AutoButtonColor=false,Text="",ZIndex=32,LayoutOrder=2,Parent=pop,
		},{ Corner(6) })
		Icon(glassRow,"layers",14,"Accent",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,12,0.5,0),ZIndex=33 })
		Text(glassRow,"Glass",{ Position=UDim2.fromOffset(36,0),Size=UDim2.new(1,-90,1,0),ZIndex=33 })
		local gTrack=New("Frame",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(34,18),
			BackgroundColor3=glassOn and T.Accent or T.Off,BorderSizePixel=0,ZIndex=33,Parent=glassRow,
		},{ Corner(9) })
		local gKnob=New("Frame",{
			AnchorPoint=Vector2.new(0,0.5),Position=glassOn and UDim2.new(1,-16,0.5,0) or UDim2.new(0,2,0.5,0),
			Size=UDim2.fromOffset(14,14),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=34,Parent=gTrack,
		},{ Corner(7) })
		Kovarite._glassPaint=function()
			if not gTrack.Parent then return end
			Tween(gTrack,{ BackgroundColor3=glassOn and T.Accent or T.Off })
			Tween(gKnob,{ Position=glassOn and UDim2.new(1,-16,0.5,0) or UDim2.new(0,2,0.5,0) })
		end
		glassRow.MouseButton1Click:Connect(function() Kovarite:SetGlass(not glassOn) end)
	end

	local nextX=-78
	if o.ThemePicker ~= false then
		control("palette",nextX,openPicker)
		nextX=nextX - 32
	end
	local unusedSettings=nil
	nextX=nextX - 32
	local unused=nil
	control("minus",-46,function() win:Toggle(false) end)
	control("x",-14,function()

		win:Dialog({
			Title="Quit?",
			Content="Do you really want to close the UI?",

			Buttons={
				{ Title="Quit",Primary=true,Callback=function(skip)

					Kovarite:Destroy()
				end },
				{ Title="Cancel" },
			},
		})
	end)

	local motion,revision=nil,0
	function win:Toggle(state)
		if self._intro then
			if state~=nil then self._queued=state end
			return
		end
		if state==nil then state=not self.Visible end
		if state==self.Visible then if self.MobileButton then self.MobileButton.Visible=not state end return end
		self.Visible=state
		if self.MobileButton then self.MobileButton.Visible=not state end
		updateBlur()
		revision+=1
		local id=revision
		if motion then motion:Cancel() end
		if not state then
			Kovarite._toggleDrop(nil)
			closePicker()
		end
		local function finish()
			if id~=revision or not main.Parent then return end
			main.Visible=state
			scale.Scale=1
			snapMain()
			checkEdges()
		end
		if o.Animations==false or Kovarite.ReducedMotion then finish() return end
		if not main.Visible then scale.Scale=.12 end
		main.Visible=true
		local function animate(to,seconds,style,direction,done)
			motion=TS:Create(scale,TweenInfo.new(seconds,style,direction),{Scale=to})
			motion.Completed:Once(function(playback)
				if playback==Enum.PlaybackState.Completed and revision==id and main.Parent then done() end
			end)
			motion:Play()
		end
		if state then
			animate(1,.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out,finish)
		else
			animate(1.045,.105,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,function()
				animate(.035,.17,Enum.EasingStyle.Quart,Enum.EasingDirection.In,finish)
			end)
		end
	end
	function win:SetStars(v)
		starsOn=v and true or false
		starLayer.Visible=starsOn
		if not starsOn then
			for _,st in ipairs(stars) do
				st.active=false
				st.frame.Visible=false
				st.wait=0.5 + math.random() * 2
			end
		end
	end

	function win:GetStars() return starsOn end

	function win:SelectTab(i)
		if self.Tabs[i] then self.Tabs[i]:Select() end
	end

	function win:Dialog(d)
		local ov=New("TextButton",{
			Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,
			Text="",AutoButtonColor=false,ZIndex=50,Parent=main,
		})
		Tween(ov,{ BackgroundTransparency=0.4 },0.15)
		local card=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(340,0),
			AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",GlassKey="Popup",Parent=ov,
		},{ Corner(6),Stroke("Border",0),Pad(18,16,18,16),List(10) })
		Text(card,TC(d.Title or "Dialog"),{ Size=UDim2.new(1,0,0,22),Font=T.FontBold,TextSize=16 })
		Text(card,d.Content or "",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
			TextColor3="$Sub",TextYAlignment=Enum.TextYAlignment.Top,
		})
		local checked=false
		if d.Check then
			checked=d.Check.Value and true or false
			local crow=New("Frame",{ Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,Parent=card })
			local paintCheck=Checkbox({
				AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(18,18),
				BackgroundColor3="$Card",Parent=crow,
			})
			Text(crow,TC(d.Check.Title or "Don't ask again"),{
				Position=UDim2.fromOffset(28,0),Size=UDim2.new(1,-28,1,0),TextColor3="$Sub",
			})
			paintCheck(checked)
			New("TextButton",{ Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",Parent=crow }).MouseButton1Click:Connect(function()
				checked=not checked
				paintCheck(checked)
			end)
		end
		local btns=New("Frame",{ Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,Parent=card },{
			New("UIListLayout",{
				FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,
				Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,
			}),
		})
		local closed=false
		local function close()
			if closed then return end
			closed=true
			Tween(ov,{ BackgroundTransparency=1 },0.12)
			task.delay(0.12,function() ov:Destroy() end)
		end
		local handle={}
		function handle:Dismiss() close() end
		for _,b in ipairs(d.Buttons or { { Title="OK",Primary=true } }) do
			local btn=New("TextButton",{
				Size=UDim2.fromOffset(92,32),BackgroundColor3=b.Primary and "$Accent" or "$Element",AutoButtonColor=false,
				Text=TC(b.Title or "OK"),Font=T.FontBold,TextSize=12,
				TextColor3=b.Primary and "$OnAccent" or "$Text",Parent=btns,
			},{ Corner(5),Stroke("Border",b.Primary and 1 or 0.3) })
			btn.MouseButton1Click:Connect(function() close() safe(b.Callback,checked) end)
		end
		return handle
	end

	-- Obsidian/Linoria dialog adapter used by existing executor scripts.
	function win:AddDialog(name,d)
		if type(name)=="table" then d=name end
		d=d or {}
		local buttons={}
		for key,b in pairs(d.FooterButtons or {}) do
			if type(b)=="table" then
				table.insert(buttons,{
					Title=b.Title or tostring(key),
					Primary=b.Variant=="Primary" or b.Variant=="Destructive",
					Callback=b.Callback,
					_order=tonumber(b.Order) or 99,
				})
			end
		end
		table.sort(buttons,function(a,b) return a._order<b._order end)
		for _,button in ipairs(buttons) do button._order=nil end
		if #buttons==0 then buttons={{Title="OK",Primary=true}} end
		return self:Dialog({Title=d.Title or tostring(name or "Dialog"),Content=d.Description or d.Content or "",Buttons=buttons})
	end

	local searchBox
	if o.Search ~= false then
		local boxStroke=Stroke("Border",0.3)
		local collapsedW=32
		local expanded,hovering=false,false
		local box=New("Frame",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,o.ThemePicker ~= false and -114 or -82,0.5,0),
			Size=UDim2.fromOffset(collapsedW,32),BackgroundColor3="$Element",ClipsDescendants=true,Parent=header,
		},{ Corner(6),boxStroke })
		Icon(box,"search",16,"Sub",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0) })
		searchBox=New("TextBox",{
			Position=UDim2.fromOffset(30,0),Size=UDim2.new(1,-58,1,0),BackgroundTransparency=1,Text="",
			PlaceholderText="Search...",PlaceholderColor3="$Sub",Font=T.Font,TextSize=12,TextColor3="$Text",
			TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ClipsDescendants=true,Parent=box,
		})
		local clear=New("TextButton",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),Size=UDim2.fromOffset(20,20),
			BackgroundColor3="$Hover",BackgroundTransparency=1,Text="",AutoButtonColor=false,Visible=false,
			ZIndex=2,Parent=box,
		},{ Corner(5) })
		local clearIc=Icon(clear,"x",12,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3 })
		if not clearIc.Visible then
			Text(clear,"x",{ Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,TextColor3="$Sub",ZIndex=3 })
		end
		clear.MouseEnter:Connect(function() Tween(clear,{ BackgroundTransparency=0 }) end)
		clear.MouseLeave:Connect(function() Tween(clear,{ BackgroundTransparency=1 }) end)
		local hint=New("Frame",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(38,20),
			BackgroundColor3="$Card",ZIndex=2,Parent=box,
		},{ Corner(4),Stroke("Border",0.2) })
		Text(hint,"Ctrl K",{
			Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,TextSize=11,TextColor3="$Sub",
			Font=T.FontBold,ZIndex=3,
		})
		local function updateAux()
			local room=header.AbsoluteSize.X>480
			local focus=searchBox:IsFocused() or searchBox.Text~=""
			expanded=room or focus or hovering
			local w=expanded and math.min(searchW,math.max(88,header.AbsoluteSize.X-176)) or collapsedW
			box.Size=UDim2.fromOffset(w,32)
			searchBox.PlaceholderText=expanded and "Search settings" or ""
			headerTitle.Visible=header.AbsoluteSize.X>w+232
			headerTitle.Size=UDim2.new(1,-(204+w),1,0)
			clear.Visible=expanded and searchBox.Text~=""
			hint.Visible=w>180 and not focus
			searchBox.Size=UDim2.new(1,hint.Visible and -84 or -56,1,0)
		end
		box.MouseEnter:Connect(function() hovering=true updateAux() end)
		box.MouseLeave:Connect(function() hovering=false updateAux() end)
		box.InputBegan:Connect(function(i) if isPress(i) then searchBox:CaptureFocus() end end)
		header:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateAux)
		searchBox.Focused:Connect(updateAux)
		updateAux()

		local results=New("ScrollingFrame",{
			Name="SearchResults",Size=UDim2.fromScale(1,1),BackgroundColor3="$Panel",GlassKey="Popup",BorderSizePixel=0,
			Visible=false,ZIndex=10,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=content,
		},{ List(6),Pad(16,14,16,14) })
		Scroller(results,true)

		local function flash(frame)
			local fl=New("Frame",{
				Size=UDim2.fromScale(1,1),BackgroundColor3="$Accent",BackgroundTransparency=0.7,
				BorderSizePixel=0,ZIndex=3,Parent=frame,
			},{ Corner(5) })
			Tween(fl,{ BackgroundTransparency=1 },0.9)
			task.delay(0.95,function() fl:Destroy() end)
		end

		local function jump(e)
			local page=e.ctx.tab._page
			if not page or not e.frame.Parent then return end
			local y=(e.frame.AbsolutePosition.Y - page.AbsolutePosition.Y) / scale.Scale + page.CanvasPosition.Y - 24
			page.CanvasPosition=Vector2.new(0,math.max(0,y))
			flash(e.frame)
		end

		local function esc(s) return (s:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;")) end
		local function hl(text,q)
			text=tostring(text)
			local low,out,pos=text:lower(),{},1
			local col="#" .. T.Accent:ToHex()
			while true do
				local a,b=low:find(q,pos,true)
				if not a then break end
				table.insert(out,esc(text:sub(pos,a - 1)))
				table.insert(out,'<font color="' .. col .. '"><b>' .. esc(text:sub(a,b)) .. "</b></font>")
				pos=b + 1
			end
			table.insert(out,esc(text:sub(pos)))
			return table.concat(out)
		end

		local rows,selIdx={},0
		local function setSel(i,scrollTo)
			selIdx=i
			for n,r in ipairs(rows) do
				local on=n == i
				Tween(r.btn,{ BackgroundColor3=on and T.Hover or T.Element },0.08)
				Tween(r.bar,{ BackgroundTransparency=on and 0 or 0.6 },0.08)
			end
			if scrollTo and rows[i] then
				local k=scale.Scale
				local top=(rows[i].btn.AbsolutePosition.Y - results.AbsolutePosition.Y) / k
				local vh=results.AbsoluteWindowSize.Y / k
				if top < 8 then
					results.CanvasPosition=Vector2.new(0,math.max(0,results.CanvasPosition.Y + top - 8))
				elseif top + 46 > vh - 8 then
					results.CanvasPosition=Vector2.new(0,results.CanvasPosition.Y + top + 46 - vh + 8)
				end
			end
		end

		local function go(e)
			searchBox:ReleaseFocus()
			searchBox.Text=""
			e.ctx.tab:Select()
			local changed=e.ctx.reveal and e.ctx.reveal()
			task.delay(changed and 0.28 or 0.08,function() jump(e) end)
		end

		local function refresh()
			for _,c in ipairs(results:GetChildren()) do
				if c:IsA("GuiObject") then c:Destroy() end
			end
			rows,selIdx={},0
			local raw=searchBox.Text or ""
			local q=raw:lower():match("^%s*(.-)%s*$")
			results.Visible=q ~= ""
			content:SetAttribute("Covered",results.Visible)
			if q == "" then return end
			Kovarite._toggleDrop(nil)
			local n=0
			for _,e in ipairs(Kovarite._index) do
				if e.ctx.win == win and e.frame.Parent then
					local hay=(e.title .. " " .. tostring(e.desc or "")):lower()
					if hay:find(q,1,true) then
						n=n + 1
						local idx=n
						local b=New("TextButton",{
							Size=UDim2.new(1,0,0,46),BackgroundColor3="$Element",AutoButtonColor=false,Text="",
							LayoutOrder=n,Parent=results,
						},{ Corner(5),Stroke("Border",0.3) })
						local bar=New("Frame",{
							AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(3,24),
							BackgroundColor3="$Accent",BackgroundTransparency=0.6,BorderSizePixel=0,Parent=b,
						},{ Corner(2) })
						Text(b,hl(e.title,q),{
							Position=UDim2.fromOffset(14,5),Size=UDim2.new(1,-28,0,18),TextTruncate=Enum.TextTruncate.AtEnd,
							RichText=true,
						})
						local path=TC(e.ctx.tabName) .. (e.ctx.section and (" > " .. TC(e.ctx.section)) or "")
						local descHit=e.desc and tostring(e.desc):lower():find(q,1,true)
						Text(b,esc(path) .. (descHit and ("  -  " .. hl(e.desc,q)) or ""),{
							Position=UDim2.fromOffset(14,25),Size=UDim2.new(1,-28,0,14),TextSize=11,
							TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,RichText=true,
						})
						rows[n]={ btn=b,bar=bar,entry=e }
						b.MouseEnter:Connect(function() setSel(idx) end)
						b.MouseButton1Click:Connect(function() go(e) end)
						if n >= 50 then break end
					end
				end
			end
			if n == 0 then
				Text(results,"No results for \"" .. raw .. "\"",{
					Size=UDim2.new(1,0,0,30),TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,
				})
			else
				setSel(1)
			end
		end

		local swallowUntil=0
		searchBox:GetPropertyChangedSignal("Text"):Connect(function()
			if os.clock() < swallowUntil and searchBox.Text == "/" then
				swallowUntil=0
				searchBox.Text=""
				return
			end
			updateAux()
			refresh()
		end)
		searchBox.Focused:Connect(function()
			Tween(boxStroke,{ Color=T.Accent,Transparency=0 })
			updateAux()
		end)
		searchBox.FocusLost:Connect(function(enter,input)
			Tween(boxStroke,{ Color=T.Border,Transparency=0.3 })
			updateAux()
			if enter then
				if results.Visible and rows[selIdx] then go(rows[selIdx].entry) end
			elseif input and input.KeyCode == Enum.KeyCode.Escape then
				searchBox.Text=""
			end
		end)
		clear.MouseButton1Click:Connect(function()
			searchBox.Text=""
			searchBox:CaptureFocus()
		end)

		connect(UIS.InputBegan,function(i,gp)
			if not win.Visible or win._intro then return end
			if searchBox:IsFocused() then
				if #rows > 0 then
					if i.KeyCode == Enum.KeyCode.Down then
						setSel(math.min(#rows,selIdx + 1),true)
					elseif i.KeyCode == Enum.KeyCode.Up then
						setSel(math.max(1,selIdx - 1),true)
					end
				end
				return
			end
			if (i.KeyCode==Enum.KeyCode.Slash or (i.KeyCode==Enum.KeyCode.K and (UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl)))) and not gp and not UIS:GetFocusedTextBox() and not Kovarite._listening then
				swallowUntil=os.clock() + 0.25
				searchBox:CaptureFocus()
			end
		end)
		win._clearSearch=function() if searchBox.Text ~= "" then searchBox.Text="" end end
		win.FocusSearch=function() searchBox:CaptureFocus() end
	end

	local order=0
	local function nextOrder()
		order=order + 1
		return order
	end

	local function richEsc(x) return (tostring(x):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")) end
	local crumbTab,crumbSec="",nil
	local function renderCrumb()
		if crumbSec then
			local sub,txt="#" .. T.Sub:ToHex(),"#" .. T.Text:ToHex()
			headerTitle.Text=string.format('<font color="%s">%s  &gt;</font>  <font color="%s">%s</font>',sub,richEsc(TC(crumbTab)),txt,richEsc(TC(crumbSec)))
		else
			headerTitle.Text=richEsc(TC(crumbTab))
		end
	end
	Kovarite:_AddPaint(renderCrumb,headerTitle)
	local function setCrumb(tabName,secName)
		crumbTab,crumbSec=tabName,secName
		renderCrumb()
	end
	local function updateCrumb(tab)
		if win._current ~= tab or not tab._sections then return end
		local top=tab._page.AbsolutePosition.Y + 6 * scale.Scale
		local best,bestY
		for _,sct in ipairs(tab._sections) do
			local fr=sct.frame
			if fr.Parent then
				local y=fr.AbsolutePosition.Y
				if y <= top and y + fr.AbsoluteSize.Y > top and (not bestY or y > bestY) then
					best,bestY=sct,y
				end
			end
		end
		local name=best and best.title or nil
		if name ~= crumbSec then setCrumb(crumbTab,name) end
	end

	function win:SetSidebar(v) setCollapsed(v) end
	function win:ToggleSidebar() setCollapsed(not collapsed) end

	function win:IsSidebarCollapsed() return collapsed end

	function win:AddCategory(name)
		local holder=New("Frame",{ Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,LayoutOrder=nextOrder(),Parent=side })
		local lbl=Text(holder,string.upper(name),{
			Size=UDim2.fromScale(1,1),Font=T.FontBold,TextSize=10,TextColor3="$Sub",
			TextTransparency=0.09,TextTruncate=Enum.TextTruncate.AtEnd,
		})
		Pad(6,0,0,0).Parent=lbl
		local line=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.6),Size=UDim2.fromOffset(18,2),
			BackgroundColor3="$Border",BorderSizePixel=0,Visible=false,Parent=holder,
		},{ Corner(1) })
		local function apply(c)
			lbl.Visible=not c
			holder.Size=UDim2.new(1,0,0,c and 8 or 32)
			line.Visible=c
		end
		table.insert(collapseHooks,apply)
		apply(collapsed)
	end

	function win:AddTab(a,icon,parent)
		local description
		if type(parent)~="table" then description=parent parent=nil end
		local name=type(a) == "table" and (a.Title or a.Name) or a
		if type(a) == "table" then icon=a.Icon end
		local tab={}
		tab._name,tab._icon,tab._parent=name,icon,parent
		tab.Description=description or (type(a)=="table" and a.Description)
		tab._badge=type(a) == "table" and a.Badge or nil
		tab._ctx={ win=win,tab=tab,tabName=parent and (tostring(parent._name) .. " > " .. tostring(name)) or name }
		local btn=New("TextButton",{
			Size=UDim2.new(1,0,0,40),BackgroundColor3="$Element",BackgroundTransparency=1,
			Text="",AutoButtonColor=false,LayoutOrder=nextOrder(),Visible=parent == nil,Parent=side,
		},{ Corner(5) })
		tab._btn=btn
		local pill=New("Frame",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(3,0),
			BackgroundColor3="$Accent",BorderSizePixel=0,Parent=btn,
		},{ Corner(2) })
		local label=Text(btn,TC(name),{
			Position=UDim2.fromOffset(icon and 44 or 16,0),Size=UDim2.new(1,icon and -52 or -24,1,0),
			Font=T.FontBold,TextColor3=T.Sub,TextTruncate=Enum.TextTruncate.AtEnd,
		})
		attachTip(label,TC(name))
		local img
		if icon then
			img=Icon(btn,icon,18,"Sub",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,16,0.5,0) })
		end
		local tabBadge,tabBw=Badge(btn,type(a) == "table" and a.Badge or nil)
		if tabBadge then
			tabBadge.AnchorPoint=Vector2.new(1,8 / 15)
			tabBadge.Position=UDim2.new(1,-10,0.5,0)
			label.Size=UDim2.new(1,(icon and -52 or -24) - (tabBw + 6),1,0)
		end

		local expandedPos,expandedSize=label.Position,label.Size
		local tipEntry={ label=btn,text=TC(name),cut=false }
		tab._tipEntry=tipEntry
		table.insert(Kovarite._tips,tipEntry)
		local plainText=label.Text
		local firstChar=(TC(name):match("^" .. utf8.charpattern) or "?"):upper()
		local function applyCollapse(c)
			tipEntry.cut=c
			if tabBadge then tabBadge.Visible=not c end
			if icon then
				label.Visible=not c
				Tween(img,{ Position=UDim2.new(0,c and 9 or 16,0.5,0) },0.2)
			else
				label.Text=c and firstChar or plainText
				label.TextXAlignment=c and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
				label.Position=c and UDim2.fromOffset(0,0) or expandedPos
				label.Size=c and UDim2.fromScale(1,1) or expandedSize
			end
		end
		table.insert(collapseHooks,applyCollapse)
		applyCollapse(collapsed)

		local page=New("ScrollingFrame",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,
			ScrollBarThickness=2,ScrollBarImageColor3="$Accent",AutomaticCanvasSize=Enum.AutomaticSize.Y,
			CanvasSize=UDim2.new(),Parent=content,
		},{ List(14),Pad(18,16,18,16) })
		tab._page=page
		tab._setPage=function(v) page.Visible=v end
		local SUBH=42
		if parent then
			page.Position=UDim2.fromOffset(0,SUBH)
			page.Size=UDim2.new(1,0,1,-SUBH)
		end
		tab._sections={}
		Scroller(page)
		page:GetPropertyChangedSignal("CanvasPosition"):Connect(function() updateCrumb(tab) end)
		page:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function() updateCrumb(tab) end)
		local full=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
			Visible=false,LayoutOrder=1,Parent=page,
		},{ List(14) })
		local cols=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
			LayoutOrder=2,Parent=page,
		},{
			New("UIListLayout",{
				FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,14),SortOrder=Enum.SortOrder.LayoutOrder,
				VerticalAlignment=Enum.VerticalAlignment.Top,
			}),
		})
		local function column(idx)
			return New("Frame",{
				Size=UDim2.new(0.5,-7,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
				LayoutOrder=idx,Parent=cols,
			},{ List(14) })
		end
		local colL,colR=column(1),column(2)
		local layout=cols:FindFirstChildOfClass("UIListLayout")
		local function reflow()
			local narrow=page.AbsoluteSize.X < 540
			layout.FillDirection=narrow and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
			local dim=narrow and UDim2.new(1,0,0,0) or UDim2.new(.5,-7,0,0)
			colL.Size,colR.Size=dim,dim
		end
		page:GetPropertyChangedSignal("AbsoluteSize"):Connect(reflow)
		reflow()

		local selected=false
		local function paint()
			Tween(btn,{BackgroundColor3=T.Side:Lerp(T.Accent,.16),BackgroundTransparency=selected and 0 or 1})
			Tween(pill,{ Size=UDim2.fromOffset(3,selected and 22 or 0) })
			Tween(label,{ TextColor3=selected and T.Accent or T.Sub })
			if img then Tween(img,{ ImageColor3=selected and T.Accent or T.Sub }) end
		end
		btn.MouseEnter:Connect(function() if not selected then Tween(btn,{BackgroundTransparency=.55}) end end)
		btn.MouseLeave:Connect(function() if not selected then Tween(btn,{BackgroundTransparency=1}) end end)
		local subs,bar,strip,barItems={},nil,nil,{}
		local noMain=type(a) == "table" and a.MainTab == false
		tab._subs=subs

		local function paintBar()
			for _,it in ipairs(barItems) do
				local on=it.view == tab._view
				Tween(it.label,{ TextColor3=on and T.Text or T.Sub })
				if it.icon then Tween(it.icon,{ ImageColor3=on and T.Accent or T.Sub }) end
				Tween(it.line,{ BackgroundTransparency=on and 0 or 1 })
			end
		end

		local function showView(view)
			if view ~= tab and not (view and view._parent == tab) then view=nil end
			view=view or tab._view or tab
			if view == tab and noMain and subs[1] then view=subs[1] end
			tab._view=view
			page.Visible=view == tab
			for _,s in ipairs(subs) do s._setPage(s == view) end
			win._current=view
			setCrumb(view == tab and name or (tostring(name) .. " > " .. tostring(view._name)),nil)
			task.defer(function() updateCrumb(view) end)
			paintBar()
		end

		if not parent then
			local function addBarItem(view,text,iconName,badge)
				local tw=math.ceil(textWidth(TC(text),fs(13),T.FontBold))
				local b=New("TextButton",{
					Size=UDim2.fromOffset(tw + 30,SUBH - 1),BackgroundTransparency=1,Text="",AutoButtonColor=false,
					LayoutOrder=#barItems + 1,Parent=strip,
				})
				local ic
				if iconName then
					ic=Icon(b,iconName,16,"Sub",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0) })
					if not ic.Visible then ic:Destroy() ic=nil end
				end
				local x0=ic and 38 or 14
				local bd,bw=Badge(b,badge)
				if bd then bd.Position=UDim2.fromOffset(x0 + tw + 6,(SUBH - 1) / 2) end
				b.Size=UDim2.fromOffset(x0 + tw + 16 + (bw and (bw + 6) or 0),SUBH - 1)
				local lbl=Text(b,TC(text),{
					Position=UDim2.fromOffset(x0,0),Size=UDim2.new(0,tw + 8,1,0),
					Font=T.FontBold,TextSize=13,TextColor3=T.Sub,
				})
				local line=New("Frame",{
					AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,8,1,0),Size=UDim2.new(1,-16,0,2),
					BackgroundColor3="$Accent",BackgroundTransparency=1,BorderSizePixel=0,Parent=b,
				},{ Corner(1) })
				b.MouseEnter:Connect(function() if tab._view ~= view then Tween(lbl,{ TextColor3=T.Text },0.1) end end)
				b.MouseLeave:Connect(function() if tab._view ~= view then Tween(lbl,{ TextColor3=T.Sub },0.1) end end)
				b.MouseButton1Click:Connect(function()
					Kovarite._toggleDrop(nil)
					tab:Select(view)
				end)
				table.insert(barItems,{ view=view,btn=b,label=lbl,icon=ic,line=line })
			end

			function tab:AddSubTab(sa,sicon)
				if not bar then
					bar=New("Frame",{
						Name="SubTabs",Size=UDim2.new(1,0,0,SUBH),BackgroundTransparency=1,BorderSizePixel=0,
						Visible=selected,ZIndex=2,Parent=content,
					})
					New("Frame",{
						AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,1),
						BackgroundColor3="$Border",BackgroundTransparency=0.3,BorderSizePixel=0,Parent=bar,
					})
					strip=New("ScrollingFrame",{
						Size=UDim2.new(1,0,1,-1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,
						ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,
						CanvasSize=UDim2.new(),Parent=bar,
					},{
						New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder }),
						Pad(12,0,12,0),
					})
					page.Position=UDim2.fromOffset(0,SUBH)
					page.Size=UDim2.new(1,0,1,-SUBH)
					Kovarite:_AddPaint(paintBar,bar)
					if not noMain then
						addBarItem(tab,(type(a) == "table" and a.MainName) or "Main",type(a) == "table" and a.MainIcon or nil)
					end
				end
				local sub=win:AddTab(sa,sicon,tab)
				table.insert(subs,sub)
				addBarItem(sub,sub._name,sub._icon,sub._badge)
				if selected then showView(tab._view) else paintBar() end
				return sub
			end

			function tab:Select(view)
				if win._clearSearch then win._clearSearch() end
				for _,t in ipairs(win.Tabs) do
					if t ~= tab then t._set(false) end
				end
				selected=true
				if bar then bar.Visible=true end
				showView(view)
				paint()
			end
			function tab:SelectMain() tab:Select(tab) end
			tab._set=function(v)
				selected=v and true or false
				if bar then bar.Visible=selected end
				if not selected then
					page.Visible=false
					for _,s in ipairs(subs) do s._setPage(false) end
				end
				paint()
			end
		else
			function tab:Select() parent:Select(tab) end
			tab._set=function() end
		end

		btn.MouseButton1Click:Connect(function()
			Kovarite._toggleDrop(nil)
			tab:Select()
			if back.Visible then setCollapsed(true) end
		end)
		Kovarite:_AddPaint(paint,btn)

		local counter=0
		local function createCard(co)
			local target
			if co.Side == "Full" then
				target=full
				full.Visible=true
			elseif co.Side == "Left" then
				target=colL
			elseif co.Side == "Right" then
				target=colR
			else
				counter=counter + 1
				target=counter % 2 == 1 and colL or colR
			end
			local card=New("Frame",{
				Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",Parent=target,
			},{ Corner(6),Stroke("Border",0),List(0) })
			local sec={}
			sec._ctx={ win=win,tab=tab,tabName=tab._ctx.tabName,section=co.Title }
			if co.Title then table.insert(tab._sections,{ frame=card,title=co.Title }) end
			local header2,divider,descriptionLabel
			local collapsible=(co.Title and co.Collapsible) and true or false
			local collapseKey=collapsible and (co.CollapseFlag or ("section:" .. tostring(tab._ctx.tabName) .. ":" .. tostring(co.Title))) or nil
			local arrow,setCollapsed
			if co.Title then
				header2=New("Frame",{ Size=UDim2.new(1,0,0,40),BackgroundTransparency=1,LayoutOrder=1,Parent=card })
				local hasIcon=resolveIcon(co.Icon) ~= nil
				if hasIcon then
					Icon(header2,co.Icon,16,"Accent",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0) })
				end
				local secBadge,secBw=Badge(header2,co.Badge)
				local secLabel=Text(header2,TC(co.Title),{
					Position=UDim2.fromOffset(hasIcon and 40 or 14,0),
					Size=UDim2.new(1,-((hasIcon and 100 or 76) + (collapsible and 26 or 0) + (secBw and (secBw + 6) or 0)),1,0),
					Font=T.FontBold,TextSize=14,TextTruncate=Enum.TextTruncate.AtEnd,
				})
				attachBadge(secLabel,secBadge,hasIcon and 40 or 14,20)
				divider=New("Frame",{
					Size=UDim2.new(1,0,0,1),BackgroundColor3="$Border",BackgroundTransparency=0.2,
					BorderSizePixel=0,LayoutOrder=2,Parent=card,
				})
				if co.Description and co.Description~="" then
					descriptionLabel=Text(card,TC(co.Description),{
						Size=UDim2.new(1,-28,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
						TextYAlignment=Enum.TextYAlignment.Top,TextSize=11,TextColor3="$Sub",LayoutOrder=2,
					})
					divider.LayoutOrder=3
				end
				if collapsible then
					arrow=Icon(header2,"chevron-down",14,"Sub",{
						AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,co.Toggle and -66 or -14,0.5,0),ZIndex=2,
					})
					local hit=New("TextButton",{
						Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,Parent=header2,
					})
					hit.MouseEnter:Connect(function() Tween(arrow,{ ImageColor3=T.Text }) end)
					hit.MouseLeave:Connect(function() Tween(arrow,{ ImageColor3=T.Sub }) end)
					hit.MouseButton1Click:Connect(function() setCollapsed(not Kovarite.Flags[collapseKey]) end)
				end
			end
			local collapsed=false
			local wrap=New("Frame",{
				Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,ClipsDescendants=collapsible,LayoutOrder=descriptionLabel and 4 or 3,Parent=card,
			})
			local body=New("Frame",{
				Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=wrap,
			},{ List(1),Pad(14,4,14,6) })
			local function sync() wrap.Size=UDim2.new(1,0,0,collapsed and 0 or body.AbsoluteSize.Y) end
			body:GetPropertyChangedSignal("AbsoluteSize"):Connect(sync)
			sync()
			local overlay=New("Frame",{
				Size=UDim2.fromScale(1,1),BackgroundColor3="$Card",BackgroundTransparency=0.4,
				BorderSizePixel=0,Active=true,Visible=false,ZIndex=5,Parent=wrap,
			})
			sec.Body=body
			function sec:SetVisible(value) card.Visible=value and true or false end
			function sec:Show() self:SetVisible(true) end
			function sec:Hide() self:SetVisible(false) end
			function sec:SetDescription(value)
				if value==nil or value=="" then
					if descriptionLabel then descriptionLabel.Visible=false end
					return
				end
				if not descriptionLabel then
					descriptionLabel=Text(card,"",{
						Size=UDim2.new(1,-28,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
						TextYAlignment=Enum.TextYAlignment.Top,TextSize=11,TextColor3="$Sub",LayoutOrder=2,
					})
					if divider then divider.LayoutOrder=3 end
					wrap.LayoutOrder=4
				end
				descriptionLabel.Visible=true
				descriptionLabel.Text=TC(value)
			end
			function sec:AddTabbox(spec) return tab:AddTabbox(spec) end
			-- Keep legacy pop-out calls alive by mapping them to an in-column section.
			function sec:SetPopOutWidth(value)
				self._compatPopOutWidth=math.clamp(tonumber(value) or 180,100,500)
				return self._compatPopOutWidth
			end
			function sec:TogglePoppedOut()
				self._compatPoppedOut=not self._compatPoppedOut
				if self.ToggleCollapsed then self:SetCollapsed(self._compatPoppedOut) end
				return self._compatPoppedOut
			end
			if collapsible then
				function setCollapsed(v,instant)
					v=v and true or false
					local changed=v ~= collapsed
					collapsed=v
					Kovarite.Flags[collapseKey]=v
					local h=v and 0 or body.AbsoluteSize.Y
					local rot=v and -90 or 0
					if instant then
						wrap.Size=UDim2.new(1,0,0,h)
						arrow.Rotation=rot
						divider.Visible=not v
					else
						if not v then divider.Visible=true end
						Tween(wrap,{ Size=UDim2.new(1,0,0,h) },0.2)
						Tween(arrow,{ Rotation=rot },0.2)
						if v then
							task.delay(0.2,function()
								if collapsed then divider.Visible=false end
							end)
						end
						if changed then safe(co.OnCollapse,v) end
					end
					return changed
				end
				function sec:SetCollapsed(v) setCollapsed(v) end
				function sec:Collapse() setCollapsed(true) end
				function sec:Expand() setCollapsed(false) end
				function sec:ToggleCollapsed() setCollapsed(not collapsed) end
				function sec:IsCollapsed() return collapsed end
				Kovarite.Options[collapseKey]={
					Set=function(_,v) setCollapsed(v) end,
					Get=function() return collapsed end,
				}
				sec._ctx.reveal=function()
					if collapsed then
						setCollapsed(false)
						return true
					end
				end
				setCollapsed(co.Collapsed == true,true)
			end
			if co.Title and co.Toggle then
				local paintSw=Switch({
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.fromOffset(38,20),
					BackgroundColor3="$Off",Parent=header2,
				})
				local state=false
				local function paint2()
					paintSw(state)
					overlay.Visible=co.Dim == true and not state
				end
				function sec:Set(v,silent)
					state=v and true or false
					paint2()
					if co.Flag then Kovarite.Flags[co.Flag]=state end
					if not silent then safe(co.Callback,state) end
				end
				function sec:Get() return state end
				New("TextButton",{
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(collapsible and 58 or 70,46),
					BackgroundTransparency=1,Text="",ZIndex=3,Parent=header2,
				}).MouseButton1Click:Connect(function() sec:Set(not state) end)
				Kovarite:_AddPaint(paint2,header2)
				if co.Flag then
					Kovarite.Flags[co.Flag]=false
					Kovarite.Options[co.Flag]=sec
				end
				sec:Set(co.Default or false,true)
			end
			Elements(sec,function() return body end)
			return sec
		end

		local default
		Elements(tab,function()
			if not default then default=createCard({ Side="Full" }) end
			return default.Body
		end)

		function tab:AddSection(a2,ic)
			local co=type(a2) == "table" and a2 or { Title=a2,Icon=ic }
			return createCard(co)
		end
		-- Obsidian/Linoria groupbox names map onto native Kovarite sections.
		function tab:AddGroupbox(spec,description)
			spec=type(spec)=="table" and table.clone(spec) or {Name=tostring(spec or "Group"),Description=description}
			spec.Title=spec.Title or spec.Name or "Group"
			spec.Icon=spec.Icon or spec.IconName
			if spec.Side==1 then spec.Side="Left" elseif spec.Side==2 then spec.Side="Right"
			elseif type(spec.Side)=="string" then
				local side=spec.Side:lower()
				if side=="left" then spec.Side="Left" elseif side=="right" then spec.Side="Right" end
			end
			if spec.Collapsible==nil then spec.Collapsible=spec.DisableCollapsing~=true end
			local group=self:AddSection(spec)
			if spec.Visible==false then group:SetVisible(false) end
			return group
		end
		function tab:AddLeftGroupbox(spec,description)
			if type(spec)=="string" then spec={Name=spec,Description=description} else spec=table.clone(spec or {}) end
			spec.Side="Left"
			return self:AddGroupbox(spec)
		end
		function tab:AddRightGroupbox(spec,description)
			if type(spec)=="string" then spec={Name=spec,Description=description} else spec=table.clone(spec or {}) end
			spec.Side="Right"
			return self:AddGroupbox(spec)
		end
		function tab:AddTabbox(spec)
			spec=type(spec)=="table" and spec or {Name=spec}
			local box={_tab=self,_name=spec.Name}
			function box:AddTab(name,icon)
				local sub=self._tab:AddSubTab(name,icon)
				sub._tabbox=self
				return sub
			end
			return box
		end
		function tab:AddLeftTabbox(name) return self:AddTabbox({Name=name,Side="Left"}) end
		function tab:AddRightTabbox(name) return self:AddTabbox({Name=name,Side="Right"}) end
		function tab:Show() return self:Select() end
		function tab:Hide() return self._set(false) end
		function tab:SetVisible(value) self._btn.Visible=value and true or false end
		function tab:SetTooltip(value)
			self._tooltip=value
			if self._tipEntry then self._tipEntry.text=TC(value or self._name) end
		end
		function tab:AddHome(options)
			full.Visible=true
			return homePage(self,full,options or {})
		end
		function tab:AddAppearance()
			local ui,window,style=Kovarite,win,self
			local gallery=style:AddThemeGallery()
		local function section(tab,title,icon,side)
		    return tab:AddSection({Title=title,Icon=icon,Side=side,Collapsible=true})
		end
		local bg=section(style,"Background","image","Left")
		bg:AddSlider({Title="Image opacity",Min=0,Max=100,Default=math.round(opacity*100),Suffix="%",Flag="_uiOpacity",Callback=function(v) window:SetBackgroundOpacity(v/100) end})
		bg:AddToggle({Title="Glass panels",Style="Switch",Flag="_uiGlass",Default=ui:GetGlass(),Callback=function(v) ui:SetGlass(v) end})
		bg:AddToggle({Title="Shooting stars",Flag="_uiStars",Default=window:GetStars(),Style="Switch",Callback=function(v) window:SetStars(v) end})
		local motion=section(style,"Motion","wind","Right")
		motion:AddToggle({Title="Theme animation",Flag="_uiMotion",Style="Switch",Default=true,Callback=function(v) ui.ThemeSweep=v end})
		motion:AddToggle({Title="Reduce motion",Style="Switch",Flag="_uiReduced",Callback=function(v) ui.ReducedMotion=v end})
		motion:AddButton({Title="Preview loading screen",Icon="play",Callback=function() window:PreviewLoading() end})
		local keys=section(style,"Shortcuts","keyboard","Left")
		keys:AddKeybind({Title="Hide panel",Flag="_uiKey",Default=o.ToggleKey or Enum.KeyCode.RightShift,MenuKey=true})
		keys:AddButton({Title="Minimize window",Icon="minus",Callback=function() window:Toggle(false) end})
		local tools=section(style,"Interface","sliders-horizontal","Right")
		tools:AddButton({Title="Test notification",Icon="bell",Callback=function() ui:Success("Kovarite","Using the "..ui.ThemeName.." theme.") end})
		tools:AddButton({Title="Reset appearance",Icon="rotate-ccw",Callback=function()
			window:SetBackground(nil)
			ui.Options._uiOpacity:Set(math.round((o.BackgroundOpacity or .48)*100))
			ui.Options._uiGlass:Set(o.Glass==true)
			ui.Options._uiStars:Set(o.Stars==true)
			ui.Options._uiMotion:Set(true)
			ui.Options._uiReduced:Set(false)
			ui:SetTheme(o.Theme or "Dusk")
		end})
		
			return gallery
		end
		function tab:AddThemeGallery()
			local g=self:AddGallery({Title="Theme",Items=pictures,Callback=function(name)
				if name then win:SetBackground(nil) Kovarite:SetTheme(name) end
			end})
			win._gallery=g
			win:_wall(Kovarite.ThemeName)
			return g
		end
		function tab:AddThemeGrid(solidOnly)
			full.Visible=true
			local grid=New("Frame",{Name="Themes",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=full})
			local layout=New("UIGridLayout",{CellPadding=UDim2.fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=grid})
			local function update()
				local cols=math.clamp(math.floor(grid.AbsoluteSize.X/124),1,4)
				layout.CellSize=UDim2.new(1/cols,8/cols-8,0,38)
			end
			grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
			update()
			for i,name in ipairs(Kovarite.ThemeOrder) do
				if solidOnly and artwork[name] then continue end
				local t=Themes[name]
				local ring=New("UIStroke",{Color=T.Border,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
				local btn=New("TextButton",{LayoutOrder=i,Text="",BackgroundColor3=t.Card,Parent=grid},{Corner(6),ring})
				New("Frame",{Size=UDim2.fromOffset(15,15),Position=UDim2.new(0,12,.5,-7),BackgroundColor3=t.Accent,Parent=btn},{Corner(8)})
				Text(btn,name,{TextSize=12,TextColor3=t.Text,Position=UDim2.fromOffset(35,0),Size=UDim2.new(1,-60,1,0),TextTruncate=Enum.TextTruncate.AtEnd})
				local check=Icon(btn,"check",15,"Accent",{Position=UDim2.new(1,-24,.5,-7),ImageColor3=t.Accent})
				local function paint()
					local on=Kovarite.ThemeName==name
					ring.Thickness=on and 2 or 1
					ring.Color=on and t.Accent or T.Border
					check.Visible=on
				end
				paint()
				Kovarite:_AddPaint(paint,btn)
				btn.Activated:Connect(function() Kovarite:SetTheme(name) end)
			end
			return grid
		end
		function tab:AddGallery(spec) full.Visible=true return gallery(tab,full,spec) end

		if parent then return tab end
		table.insert(win.Tabs,tab)
		if #win.Tabs == 1 then tab:Select() end
		return tab
	end

	connect(UIS.InputBegan,function(i)
		if Kovarite._listening or UIS:GetFocusedTextBox() then return end
		for _,k in ipairs(Kovarite.ToggleKeys) do
			if i.KeyCode == k then
				win:Toggle()
				return
			end
		end
	end)

	do
		local mb=o.MobileButton
		if mb==nil then mb='Auto' end
		local want=mb == true or type(mb) == "table"
		if mb == "Auto" then want=UIS.TouchEnabled and not UIS.KeyboardEnabled end
		if want then
			local cfg=type(mb) == "table" and mb or {}
			local bsize=cfg.Size or 48
			local half=bsize / 2
			local draggable=cfg.Draggable ~= false
			local mbtn=New("TextButton",{
				Name="MobileButton",AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(bsize,bsize),
				Position=cfg.Position or UDim2.new(1,-(half + 14),0.35,0),
				BackgroundColor3="$Accent",BackgroundTransparency=0.05,Text="",AutoButtonColor=false,
				Active=true,Visible=false,ZIndex=100,Parent=gui,
			},{ New("UICorner",{ CornerRadius=UDim.new(1,0) }),Stroke("Border",0.3) })
			local mic=Icon(mbtn,cfg.Icon or "menu",math.floor(bsize * 0.5),"OnAccent",{
				AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=101,
			})
			if not mic.Visible then
				mic:Destroy()
				mbtn.Text,mbtn.Font,mbtn.TextSize,mbtn.TextColor3="UI",T.FontBold,fs(14),T.OnAccent
			end
			win.MobileButton=mbtn

			local pressing,dragged,pressPos,startPos=false,false,nil,nil
			mbtn.InputBegan:Connect(function(i)
				if not isPress(i) then return end
				pressing,dragged=true,false
				pressPos=i.Position
				startPos=Vector2.new(mbtn.AbsolutePosition.X + half,mbtn.AbsolutePosition.Y + half)
				Tween(mbtn,{ BackgroundTransparency=0.3 },0.08)
			end)
			connect(UIS.InputChanged,function(i)
				if not (pressing and draggable and isMove(i)) then return end
				local d=i.Position - pressPos
				if dragged or d.Magnitude > 8 then
					dragged=true
					local s=gui.AbsoluteSize
					mbtn.Position=UDim2.fromOffset(
						math.clamp(startPos.X + d.X,half,math.max(half,s.X - half)),
						math.clamp(startPos.Y + d.Y,half,math.max(half,s.Y - half))
					)
				end
			end)
			connect(UIS.InputEnded,function(i)
				if not (pressing and isPress(i)) then return end
				pressing=false
				Tween(mbtn,{ BackgroundTransparency=0.05 },0.12)
				if not dragged then win:Toggle() end
			end)
		end
	end

	local function startup(preview)
		local ok,result=pcall(runLoading,gui,o.Title or o.Name or "Kovarite",o.Loading,preview,o.Logo)
		if not gui.Parent then return end
		if not ok then warn("Loading screen error",result) end
		if not ok or result==false then Kovarite:Destroy() return end
		if not preview and o.Autoload~=false then
			local name=Kovarite:GetAutoload()
			if name and not Kovarite:LoadConfig(name) then Kovarite:Warning("Autoload failed",name) end
		end
		win._intro=nil
		
		local q=win._queued
		win._queued=nil
		win:Toggle(q==nil and (o.AutoShow~=false) or q)
	end
	function win:PreviewLoading()
		if self._intro or not gui.Parent then return end
		self._intro=true
		self.Visible=false
		main.Visible=false
		updateBlur()
		if self.MobileButton then self.MobileButton.Visible=false end
		task.spawn(startup,true)
	end
	task.defer(startup,false)
	return win
end

-- Profiles are versioned JSON data. Only registered options can be restored.
local json=game:GetService("HttpService")
local store={version=1,profiles={}}
local file,blocked
local function encode(v)
	local kind=typeof(v)
	if kind=="Color3" then return {color=v:ToHex()} end
	if kind=="EnumItem" then return {enum=v.EnumType==Enum.KeyCode and "Enum.KeyCode" or "Enum.UserInputType",name=v.Name} end
	if kind=="nil" then return {unset=true} end
	if kind=="table" then return table.clone(v) end
	return v
end

local function decode(v)
	if type(v)~="table" then return v end
	if v.unset then return nil end
	if v.color then return Color3.fromHex(v.color) end
	if v.enum=="Enum.KeyCode" then return Enum.KeyCode[v.name] end
	if v.enum=="Enum.UserInputType" then return Enum.UserInputType[v.name] end
	return table.clone(v)
end

function Kovarite:_OpenConfigs(key)
	if file or blocked or type(key)~="string" then return end
	if type(readfile)~="function" or type(writefile)~="function" or type(isfile)~="function" then return end
	if not key:match("^[%w_%-]+$") or #key>64 then
		warn("Invalid ConfigKey. Using session storage.")
		return
	end
	file="Kovarite_"..key..".json"
	local ok,err=pcall(function()
		if not isfile(file) then return end
		local data=json:JSONDecode(readfile(file))
		assert(type(data)=="table" and data.version==1 and type(data.profiles)=="table")
		for name,profile in data.profiles do
			assert(type(name)=="string" and type(profile)=="table" and type(profile.values)=="table")
		end
		if data.autoload and not data.profiles[data.autoload] then data.autoload=nil end
		store=data
	end)
	if not ok then
		blocked=true
		warn("Config file unreadable. Original left untouched.",err)
	end
end

local function commit(profiles,autoload)
	local nextStore={version=1,profiles=profiles,autoload=autoload}
	if blocked then return false end
	if file then
		local ok,err=pcall(function()
			local data=json:JSONEncode(nextStore)
			writefile(file,data)
			assert(readfile(file)==data,"Config verification failed")
		end)
		if not ok then warn("Config save failed",err) return false end
	end
	store=nextStore
	return true
end
function Kovarite:ListConfigs()
	local names={}
	for k in store.profiles do table.insert(names,k) end
	table.sort(names)
	return names
end
function Kovarite:RefreshConfigs(name)
	for _,manager in self._configLists do
		local list=manager.list
		local selected=name or list:Get()
		list:Refresh(self:ListConfigs())
		if selected and store.profiles[selected] then list:Set(selected,true) end
		manager.status:Set("Autoload  ·  "..(store.autoload or "Off").."     /     "..self:StorageLabel())
	end
end
function Kovarite:StorageLabel()
	if blocked then return "Unreadable file · writes disabled" end
	return file or "Session only"
end
function Kovarite:SetAutoload(name)
	if name~=nil and not store.profiles[name] then return false end
	if not commit(store.profiles,name) then return false end
	self:RefreshConfigs(name)
	return true
end
function Kovarite:GetAutoload() return store.autoload end

function Kovarite:UpdateConfig(name)
	if type(name)~="string" or name=="" then return false end
	local values={}
	for k,opt in self.Options do
		if type(k)=="string" and not k:match("^_config") and not opt.SkipConfig then
			values[k]=encode(self.Flags[k])
		end
	end
	local profiles=table.clone(store.profiles)
	profiles[name]={values=values,theme=self.ThemeName,glass=glassOn}
	if not commit(profiles,store.autoload) then return false end
	self:RefreshConfigs(name)
	return true
end
function Kovarite:CreateConfig(name)
	local base=string.match(name or "","^%s*(.-)%s*$")
	if base=="" then base="Profile" end
	local pos=utf8.offset(base,33)
	if pos then base=base:sub(1,pos-1) end
	name=base
	local i=1
	while store.profiles[name] do name=base.." ("..i..")" i+=1 end
	if self:UpdateConfig(name) then return name end
end
function Kovarite:LoadConfig(name)
	local saved=store.profiles[name]
	if not saved then return false end
	self.LoadingProfile=true
	local ok,err=pcall(function()
		for key,v in saved.values do
			local opt=self.Options[key]
			if opt and not opt.SkipConfig and not key:match("^_config") then
				local value=decode(v)
				local old=self.Flags[key]
				assert(value==nil or old==nil or typeof(old)==typeof(value),"Invalid value for "..key)
				opt:Set(value)
			end
		end
		self:SetTheme(saved.theme,true)
		self:SetGlass(saved.glass==true)
		if self.AfterLoad then self.AfterLoad() end
	end)
	self.LoadingProfile=false
	if not ok then warn("Unable to restore config",err) end
	return ok
end
function Kovarite:DeleteConfig(name)
	if not store.profiles[name] then return false end
	local profiles=table.clone(store.profiles)
	profiles[name]=nil
	local auto=store.autoload
	if auto==name then auto=nil end
	if not commit(profiles,auto) then return false end
	self:RefreshConfigs()
	return true
end
function Kovarite:Destroy()
	if self._dead then return end
	self._dead=true
	if self.OnClose then pcall(self.OnClose) end
	self:_CancelWipes()
	stopBlur()
	for _,c in self._conns do c:Disconnect() end
	for _,w in self.Windows do if w.Gui.Parent then w.Gui:Destroy() end end
	for _,t in {self._conns,self.Windows,self._index,self._configLists,self._binds,self._paints,self._glass,self._glassLayers,self._tips,self._scrollers,self._drops,self.Options,self.Flags,self._keybinds or {}} do table.clear(t) end
end
return Kovarite
