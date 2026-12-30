--[[
	Kovarite UI 3.0
	https://github.com/Peliy11/Kovarite-Ui-Lib

	A Roblox UI library that speaks the Obsidian API. If a script already uses Obsidian,
	change the loadstring URL and it runs here with the Kovarite look.

	Contents
	  1. Services and helpers
	  2. Library table and themes
	  3. Theme engine      (registry, fonts, corners, live themes)
	  4. Icons
	  5. Popups, tooltips, dragging
	  6. Notifications
	  7. Addons            (KeyPicker, ColorPicker, Settings)
	  8. Elements          (Toggle, Slider, Dropdown, ...)
	  9. Groupboxes and tabboxes
	 10. Window, tabs, dialogs, search
	 11. Home page
	 12. Loading screen
	 13. Unload

	MIT License. See LICENSE for the full text and credits
	(API design: Obsidian by deividcomsono; icons: Lucide, ISC).
]]

--// 1. Services and helpers \\--------------------------------------------------------------

local cloneref = cloneref or clonereference or function(Object)
	return Object
end
local function Service(Name)
	return cloneref(game:GetService(Name))
end

local CoreGui = Service("CoreGui")
local GuiService = Service("GuiService")
local HttpService = Service("HttpService")
local Players = Service("Players")
local RunService = Service("RunService")
local SoundService = Service("SoundService")
local Stats = Service("Stats")
local Teams = Service("Teams")
local TeleportService = Service("TeleportService")
local TextService = Service("TextService")
local TweenService = Service("TweenService")
local UserInputService = Service("UserInputService")

local getgenv = getgenv or function()
	return shared
end
local setclipboard = setclipboard or toclipboard or nil
local protectgui = protectgui or (syn and syn.protect_gui) or function() end
local gethui = gethui or function()
	return CoreGui
end

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Color, Hex = Color3.fromRGB, Color3.fromHex
local V2, Offset, Scale = Vector2.new, UDim2.fromOffset, UDim2.fromScale
local function Noop() end

local Labels, Buttons, Toggles, Options = {}, {}, {}, {}

--// 2. Library table and themes \\----------------------------------------------------------

-- Every theme is the same five colors Obsidian uses. The other shades are worked out from them.
-- { Background, Main, Accent, Outline, Font, Picture? }
local ART = "rbxassetid://80379644815216" -- 2x2 sheet with the four landscape pictures
local ThemeOrder = {
	"Dusk", "Midnight", "Onyx", "Rose", "Crimson", "Ocean", "Aqua", "Amethyst", "Emerald", "Toxic",
	"Solar", "Frost", "Light", "Lunar", "Alpine", "Ember", "Aurora", "Obsidian", "Glass",
}
local Themes = {
	Dusk = { "101116", "262935", "b7a5ff", "303340", "f6f6fa" },
	Midnight = { "0b0d14", "1c2030", "6ea8ff", "262c40", "eef2ff" },
	Onyx = { "0a0a0a", "1c1c1c", "ffffff", "2a2a2a", "f5f5f5" },
	Rose = { "1a1015", "33212a", "ff78aa", "442c38", "fceef4" },
	Crimson = { "120d0e", "2a1c1e", "ff4655", "3a2629", "f7eeee" },
	Ocean = { "08141e", "132b3d", "22c7e6", "1d3c52", "e1f8fc" },
	Aqua = { "0c1618", "1a2e32", "3cdcc8", "254045", "e8faf8" },
	Amethyst = { "130f1c", "282139", "b078ff", "382e4f", "f2eefc" },
	Emerald = { "0b1510", "1a2e24", "34d399", "264234", "e8faf2" },
	Toxic = { "0b100a", "1a2616", "a6ff00", "283b22", "ecfae1" },
	Solar = { "18110f", "33251f", "ffad61", "45332a", "fdf3ea" },
	Frost = { "0f1722", "1e2d42", "93d9ff", "2b3f5a", "eef6ff" },
	Light = { "f3f3f7", "e6e6ee", "5b5bd6", "d3d3df", "1a1a22" },
	Lunar = { "15131f", "2b2743", "baa4ff", "3b3657", "f6f4ff", V2(2, 258) },
	Alpine = { "0f1822", "1d3046", "89ccff", "2a4159", "eef6ff", V2(2, 2) },
	Ember = { "1c1213", "3b2624", "ff9364", "4d3431", "fff2ec", V2(514, 2) },
	Aurora = { "0c1a1b", "1a3739", "62e6c9", "274c4d", "eafbf7", V2(514, 258) },
	Obsidian = { "0f0f0f", "191919", "7d55ff", "282828", "ffffff" },
	Glass = { "191919", "080808", "ea9cff", "3c3a3e", "ffffff", Glass = true },
}

local Library = {
	Version = "3.1.0",
	Name = "Kovarite",
	LocalPlayer = LocalPlayer,
	IsRobloxFocused = true,
	DevicePlatform = nil,
	IsMobile = false,

	ScreenGui = nil,
	Floats = nil,
	Overlay = nil,
	Window = nil,
	WindowContainer = nil,

	SearchText = "",
	Searching = false,
	GlobalSearch = true,
	LastSearchTab = nil,

	ActiveTab = nil,
	PreviousTab = nil,
	Tabs = {},
	TabButtons = {},
	DependencyBoxes = {},

	KeybindFrame = nil,
	KeybindContainer = nil,
	KeybindMenu = nil,
	KeybindToggles = {},

	Notifications = {},
	NotifySide = "Right",
	Dialogues = {},
	ActiveDialog = nil,
	ActiveLoading = nil,
	ContextMenus = {},

	Corners = {},
	SpecificCorners = {},

	TweenInfo = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	NotifyTweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	WindowAnimationInfo = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	WindowCloseInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
	TabTransitionInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	GroupboxTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	RotatingChevronTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	DropdownTransitionInfo = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	KeyPickerTransitionInfo = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	ColorPickerTransitionInfo = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	TabSwipeOffset = 10,
	TabSwipeFrom = "bottom",
	Animations = {
		ToggleWindow = true, TabSwitch = true, Groupbox = true,
		Dropdown = true, KeyPicker = true, ColorPicker = true,
	},

	Toggled = false,
	Unloaded = false,
	Labels = Labels,
	Buttons = Buttons,
	Toggles = Toggles,
	Options = Options,

	ToggleKeybind = Enum.KeyCode.RightControl,
	ShowToggleFrameInKeybinds = true,
	NotifyOnError = false,
	ShowCustomCursor = false,
	ForceCheckbox = false,
	CantDragForced = false,
	DraggableElements = {},
	PopOutSnapDistance = 80,
	PopOutDragThreshold = 8,
	PopOutHoldTime = 0.15,

	Signals = {},
	UnloadSignals = {},
	OriginalMinSize = V2(480, 360),
	MinSize = V2(480, 360),
	DPIScale = 1,
	CornerRadius = 12,

	IsLightTheme = false,
	Glass = false,
	MinBlurQuality = 8,
	GlassBlur = true, -- blur the game behind the window while glass is on
	ThemeName = "Dusk",
	Themes = Themes,
	ThemeOrder = ThemeOrder,
	Scheme = {
		BackgroundColor = Hex(Themes.Dusk[1]),
		MainColor = Hex(Themes.Dusk[2]),
		AccentColor = Hex(Themes.Dusk[3]),
		OutlineColor = Hex(Themes.Dusk[4]),
		FontColor = Hex(Themes.Dusk[5]),
		Font = Font.fromEnum(Enum.Font.BuilderSansMedium),
		RedColor = Color(255, 92, 104),
		DestructiveColor = Color(220, 52, 66),
		DarkColor = Color3.new(0, 0, 0),
		WhiteColor = Color3.new(1, 1, 1),
		BackgroundImage = "",
	},

	Registry = {},
	Scales = {},
	ScalesOffset = {},
	OriginalMouseIconEnabled = UserInputService.MouseIconEnabled,
	ShowCursorBinding = "KovariteCursor" .. string.sub(tostring({}), 10),
	IsPicking = false,
}
local Scheme = Library.Scheme

if RunService:IsStudio() then
	Library.IsMobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
else
	pcall(function()
		Library.DevicePlatform = UserInputService:GetPlatform()
	end)
	Library.IsMobile = Library.DevicePlatform == Enum.Platform.Android or Library.DevicePlatform == Enum.Platform.IOS
end
if Library.IsMobile then
	Library.OriginalMinSize = V2(400, 240)
	Library.MinSize = Library.OriginalMinSize
end

--// 3. Theme engine \\----------------------------------------------------------------------

local Derived = {} -- shades worked out from the five theme colors
local ThemedProps = {
	BackgroundColor3 = true, TextColor3 = true, ImageColor3 = true, Color = true,
	PlaceholderColor3 = true, ScrollBarImageColor3 = true, FontFace = true,
}
local SchemeAlias = { Red = "RedColor", White = "WhiteColor", Dark = "DarkColor" }

local function Luminance(C)
	return C.R * 0.299 + C.G * 0.587 + C.B * 0.114
end

local function RefreshDerived()
	local Back, Main, Accent, Text = Scheme.BackgroundColor, Scheme.MainColor, Scheme.AccentColor, Scheme.FontColor
	local Light = Luminance(Back) > 0.5
	Library.IsLightTheme = Light

	Derived.SideColor = Back:Lerp(Scheme.DarkColor, Light and 0.035 or 0.25)
	Derived.CardColor = Light and Back:Lerp(Scheme.WhiteColor, 0.75) or Back:Lerp(Main, 0.5)
	Derived.HoverColor = Main:Lerp(Text, 0.08)
	Derived.TrackColor = Main:Lerp(Text, Light and 0.12 or 0.1)
	Derived.SubColor = Text:Lerp(Back, 0.3)
	Derived.FaintColor = Text:Lerp(Back, 0.48)
	Derived.SoftAccent = Main:Lerp(Accent, 0.16)
	Derived.OnAccent = Luminance(Accent) > 0.55 and Color(18, 16, 28) or Color3.new(1, 1, 1)

	-- The Glass theme has buttons in the accent color.
	local Filled = Library.GlassTheme
	Derived.ButtonColor = Filled and Accent or Main
	Derived.ButtonHover = Filled and Accent:Lerp(Scheme.WhiteColor, 0.25) or Derived.HoverColor
	Derived.ButtonText = Filled and Derived.OnAccent or Text
	Derived.ButtonIcon = Filled and Derived.OnAccent or Accent
	Derived.ButtonRisk = Filled and Color(140, 10, 34) or Scheme.RedColor

	if typeof(Scheme.Font) == "EnumItem" then
		Scheme.Font = Font.fromEnum(Scheme.Font)
	end
	local Bold = Font.new(Scheme.Font.Family, Enum.FontWeight.Bold, Scheme.Font.Style)
	Derived.FontBold = Bold
end
RefreshDerived()

local function GetSchemeValue(Index)
	if type(Index) == "function" then
		return Index()
	end
	local Value = Scheme[Index]
	if Value == nil then
		Value = Derived[Index]
	end
	if Value == nil and SchemeAlias[Index] then
		Value = Scheme[SchemeAlias[Index]]
	end
	return Value
end

-- Set properties. "AccentColor" and friends are remembered so the instance follows the theme.
local function Apply(Object, Props)
	local Themed = Library.Registry[Object]
	for Key, Value in Props do
		if Key ~= "Parent" then
			if type(Value) == "function" or (ThemedProps[Key] and type(Value) == "string") then
				if not Themed then
					Themed = {}
					Library.Registry[Object] = Themed
				end
				Themed[Key] = Value
				Value = GetSchemeValue(Value)
			elseif Themed and Themed[Key] ~= nil then
				Themed[Key] = nil
			end
			Object[Key] = Value
		end
	end
	if Props.Parent ~= nil then
		Object.Parent = Props.Parent
	end
	return Object
end

local Defaults = {
	Frame = { BorderSizePixel = 0 },
	CanvasGroup = { BorderSizePixel = 0 },
	ScrollingFrame = {
		BorderSizePixel = 0, BackgroundTransparency = 1, ScrollBarThickness = 3,
		ScrollBarImageColor3 = "TrackColor", CanvasSize = UDim2.new(),
		ScrollingDirection = Enum.ScrollingDirection.Y,
	},
	ImageLabel = { BorderSizePixel = 0, BackgroundTransparency = 1 },
	ImageButton = { BorderSizePixel = 0, BackgroundTransparency = 1, AutoButtonColor = false },
	TextLabel = {
		BorderSizePixel = 0, BackgroundTransparency = 1, FontFace = "Font", TextColor3 = "FontColor",
		TextSize = 14, RichText = true, TextXAlignment = Enum.TextXAlignment.Left, Text = "",
	},
	TextButton = {
		BorderSizePixel = 0, AutoButtonColor = false, FontFace = "Font", TextColor3 = "FontColor",
		TextSize = 14, RichText = true, Text = "",
	},
	TextBox = {
		BorderSizePixel = 0, FontFace = "Font", TextColor3 = "FontColor", PlaceholderColor3 = "FaintColor",
		TextSize = 14, Text = "", ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
	},
	UIListLayout = { SortOrder = Enum.SortOrder.LayoutOrder },
	UIStroke = { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = "OutlineColor" },
}

local function New(ClassName, Props)
	local Object = Instance.new(ClassName)
	if Defaults[ClassName] then
		Apply(Object, Defaults[ClassName])
	end
	return Apply(Object, Props)
end

-- Tween properties. Theme names work here too, and stay live afterwards.
local function Tween(Object, Props, Info)
	local Goal = {}
	for Key, Value in Props do
		if ThemedProps[Key] and type(Value) == "string" then
			local Themed = Library.Registry[Object] or {}
			Library.Registry[Object] = Themed
			Themed[Key] = Value
			Value = GetSchemeValue(Value)
		end
		Goal[Key] = Value
	end
	local Result = TweenService:Create(Object, Info or Library.TweenInfo, Goal)
	Result:Play()
	return Result
end

-- Rounded corners scale with the window radius: 1 = window, 0.75 = card, 0.5 = control.
local function Corner(Parent, Ratio, Fixed)
	local Object = New("UICorner", {
		CornerRadius = Fixed or UDim.new(0, math.round(Library.CornerRadius * Ratio)),
		Parent = Parent,
	})
	if not Fixed then
		Library.Corners[Object] = Ratio
	end
	return Object
end

local function Stroke(Parent, Key, Transparency)
	return New("UIStroke", { Color = Key or "OutlineColor", Transparency = Transparency or 0, Parent = Parent })
end

-- Soft shadow or glow that only shows on glass. Skipped on clients without UIShadow.
local function Glow(Parent, Key, Blur, Transparency, Inset, Mode)
	pcall(function()
		New("UIShadow", {
			Color = Key, BlurRadius = UDim.new(0, Blur), Transparency = Transparency, Inset = Inset == true, ZIndex = 0,
			Mode = Mode or Enum.ApplyShadowMode.Shape,
			Enabled = function()
				return Library.Glass
			end,
			Parent = Parent,
		})
	end)
end

local function FieldAlpha()
	return Library.Glass and 0.45 or 0
end

local function Pad(Parent, Left, Top, Right, Bottom)
	Top = Top or Left
	return New("UIPadding", {
		PaddingLeft = UDim.new(0, Left), PaddingTop = UDim.new(0, Top),
		PaddingRight = UDim.new(0, Right or Left), PaddingBottom = UDim.new(0, Bottom or Top),
		Parent = Parent,
	})
end

local function List(Parent, Gap, Direction, Props)
	local Layout = New("UIListLayout", { Padding = UDim.new(0, Gap or 0), Parent = Parent })
	if Direction == "X" then
		Layout.FillDirection = Enum.FillDirection.Horizontal
		Layout.VerticalAlignment = Enum.VerticalAlignment.Center
	end
	return Props and Apply(Layout, Props) or Layout
end

local function Box(Parent, Props) -- invisible frame that grows with its content
	local Object = New("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
	})
	Apply(Object, Props or {})
	Object.Parent = Parent
	return Object
end

local function Flex(Object)
	return New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill, Parent = Object })
end

local function Hover(Button, Normal, Over, Target)
	Target = Target or Button
	Button.MouseEnter:Connect(function()
		Tween(Target, { BackgroundColor3 = Over })
	end)
	Button.MouseLeave:Connect(function()
		Tween(Target, { BackgroundColor3 = Normal })
	end)
end

function Library:AddToRegistry(Object, Properties)
	Library.Registry[Object] = Properties
end

function Library:RemoveFromRegistry(Object)
	Library.Registry[Object] = nil
end

local ShareTheme
function Library:UpdateColorsUsingRegistry()
	if Library.Unloaded then
		return
	end
	if Library.Scheme ~= Scheme then -- a script assigned its own table: copy it over the live one
		for Key, Value in Library.Scheme do
			Scheme[Key] = Value
		end
		Library.Scheme = Scheme
	end
	RefreshDerived()
	for Object, Properties in Library.Registry do
		for Property, Index in Properties do
			local Value = GetSchemeValue(Index)
			if Value ~= nil then
				Object[Property] = Value
			end
		end
	end
	if Library.Window then
		ShareTheme()
	end
end

-- Scripts often load the library twice: once for the key screen or a warning, once for the menu.
-- The copy with the menu shares its colors here, and popups from the other copies follow them.
local THEME_KEYS = { "BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor" }
local THEME_FILE = "Kovarite/last-theme.json"
local SharedTheme = getgenv().KovariteTheme or { Copies = {} }
getgenv().KovariteTheme = SharedTheme
local OwnTheme -- this copy's colors, kept while a popup borrows the menu's
local Followers = 0

local function ReadTheme()
	local Data = { Glass = Library.Glass, GlassTheme = Library.GlassTheme, Font = { Scheme.Font.Family, Scheme.Font.Weight.Name, Scheme.Font.Style.Name } }
	for _, Key in THEME_KEYS do
		Data[Key] = Scheme[Key]:ToHex()
	end
	return Data
end

local function UseTheme(Data)
	local Success, New = pcall(function() -- the file may be damaged: check all of it before using any
		local Result = { Font = Font.new(Data.Font[1], Enum.FontWeight[Data.Font[2]], Enum.FontStyle[Data.Font[3]]) }
		for _, Key in THEME_KEYS do
			Result[Key] = Color3.fromHex(Data[Key])
		end
		return Result
	end)
	if Success then
		for Key, Value in New do
			Scheme[Key] = Value
		end
		Library.Glass, Library.GlassTheme = Data.Glass == true, Data.GlassTheme == true
		Library:UpdateColorsUsingRegistry()
	end
end

function ShareTheme()
	local Json = HttpService:JSONEncode(ReadTheme())
	if SharedTheme.Json == Json then
		return
	end
	SharedTheme.Json = Json
	for _, Follow in table.clone(SharedTheme.Copies) do
		pcall(Follow)
	end
	task.delay(1, function() -- remembered for the next key screen, once the colors settle
		if SharedTheme.Json == Json then
			pcall(function()
				if not isfolder("Kovarite") then
					makefolder("Kovarite")
				end
				writefile(THEME_FILE, Json)
			end)
		end
	end)
end

local function BorrowTheme()
	local Success, Data = pcall(function()
		return HttpService:JSONDecode(SharedTheme.Json or readfile(THEME_FILE))
	end)
	if Success and type(Data) == "table" then
		UseTheme(Data)
	end
end

local function ReturnTheme()
	SharedTheme.Copies[Library] = nil
	if OwnTheme then
		local Data = OwnTheme
		OwnTheme = nil
		if Library.ScreenGui then
			Library.ScreenGui.DisplayOrder -= 1
		end
		UseTheme(Data)
	end
end

local function FollowTheme(Popup)
	if Library.Window then
		return -- same copy as the menu, so it has the right colors already
	end
	Followers += 1
	Popup.Destroying:Connect(function()
		Followers -= 1
		if Followers == 0 then
			ReturnTheme()
		end
	end)
	if not OwnTheme then
		OwnTheme = ReadTheme()
		Library.ScreenGui.DisplayOrder += 1 -- in front of the menu
		SharedTheme.Copies[Library] = BorrowTheme
		BorrowTheme()
	end
end

local function PopupAlpha()
	return Library.Glass and 0.15 or 0
end

function Library:SetFont(FontFace)
	Scheme.Font = typeof(FontFace) == "EnumItem" and Font.fromEnum(FontFace) or FontFace
	Library:UpdateColorsUsingRegistry()
end

function Library:SetCornerRadius(Radius)
	Library.CornerRadius = Radius
	for Object, Ratio in Library.Corners do
		Object.CornerRadius = UDim.new(0, math.round(Radius * Ratio))
	end
	for Object, Sides in Library.SpecificCorners do
		for _, Side in Sides do
			Object[Side] = UDim.new(0, Radius)
		end
	end
end

function Library:SetDPIScale(Percent)
	Library.DPIScale = math.clamp((tonumber(Percent) or 100) / 100, 0.4, 3)
	Library.MinSize = Library.OriginalMinSize
	for _, Object in Library.Scales do
		Object.Scale = Library.DPIScale
	end
end

local function AddScale(Parent)
	local Object = New("UIScale", { Scale = Library.DPIScale, Parent = Parent })
	table.insert(Library.Scales, Object)
	return Object
end

function Library:Validate(Table, Template)
	if typeof(Table) ~= "table" then
		return table.clone(Template)
	end
	for Key, Value in Template do
		if typeof(Key) ~= "number" then
			if typeof(Value) == "table" and typeof(Table[Key]) == "table" then
				Table[Key] = Library:Validate(Table[Key], Value)
			elseif Table[Key] == nil then
				Table[Key] = typeof(Value) == "table" and table.clone(Value) or Value
			end
		end
	end
	return Table
end

function Library:GiveSignal(Connection)
	if Connection then
		table.insert(Library.Signals, Connection)
	end
	return Connection
end

function Library:SafeCallback(Func, ...)
	if type(Func) ~= "function" then
		return
	end
	local Result = table.pack(xpcall(Func, function(Error)
		task.defer(error, debug.traceback(Error, 2))
		if Library.NotifyOnError then
			Library:Notify({ Title = "Script error", Description = tostring(Error), Icon = "circle-alert" })
		end
		return Error
	end, ...))
	if Result[1] then
		return table.unpack(Result, 2, Result.n)
	end
	return nil
end

function Library:GetBetterColor(C, Add)
	Add = Add * (Library.IsLightTheme and -4 or 2)
	return Color(math.clamp(C.R * 255 + Add, 0, 255), math.clamp(C.G * 255 + Add, 0, 255), math.clamp(C.B * 255 + Add, 0, 255))
end

function Library:GetLighterColor(C)
	local H, S, V = C:ToHSV()
	return Color3.fromHSV(H, math.max(0, S - 0.1), math.min(1, V + 0.1))
end

function Library:GetDarkerColor(C)
	local H, S, V = C:ToHSV()
	return Color3.fromHSV(H, S, V / 2)
end

function Library:GetKeyString(KeyCode)
	if KeyCode.EnumType == Enum.KeyCode and KeyCode.Value > 33 and KeyCode.Value < 127 then
		return string.char(KeyCode.Value)
	end
	return KeyCode.Name
end

function Library:GetTextBounds(Text, FontFace, Size, Width)
	local Params = Instance.new("GetTextBoundsParams")
	Params.Text, Params.RichText, Params.Font, Params.Size = Text, true, FontFace, Size
	Params.Width = Width or workspace.CurrentCamera.ViewportSize.X - 32
	local Bounds = TextService:GetTextBoundsAsync(Params)
	return math.ceil(Bounds.X), math.ceil(Bounds.Y)
end

function Library:MouseIsOverFrame(Frame, Point)
	local Position, Size = Frame.AbsolutePosition, Frame.AbsoluteSize
	return Point.X >= Position.X and Point.X <= Position.X + Size.X
		and Point.Y >= Position.Y and Point.Y <= Position.Y + Size.Y
end

function Library:IsInsideFrame(Parent, Frame)
	local P, S, FP, FS = Parent.AbsolutePosition, Parent.AbsoluteSize, Frame.AbsolutePosition, Frame.AbsoluteSize
	return FP.X >= P.X and FP.X + FS.X <= P.X + S.X and FP.Y >= P.Y and FP.Y + FS.Y <= P.Y + S.Y
end

function Library:AddOutline(Frame)
	return Stroke(Frame, "OutlineColor"), Stroke(Frame, "DarkColor", 1)
end

function Library:MakeLine(Frame, Info)
	return New("Frame", {
		AnchorPoint = Info.AnchorPoint or Vector2.zero, Position = Info.Position, Size = Info.Size,
		LayoutOrder = Info.LayoutOrder or 0, BackgroundColor3 = "OutlineColor", Parent = Frame,
	})
end

function Library:AddBlank(Frame, Size)
	return New("Frame", { BackgroundTransparency = 1, Size = Size, Parent = Frame })
end

--// 4. Icons \\-----------------------------------------------------------------------------

-- Common Lucide icons ship with the library so nothing has to download before the UI appears.
-- Any other Lucide name is fetched in the background and filled in when it arrives.
local BundledIcons = {
	["accessibility"]=10709751939, ["activity"]=10709752035, ["air-vent"]=10709752131, ["align-justify"]=10709759610,
	["aperture"]=10709761813, ["bell"]=10709775704, ["bell-ring"]=10709775560, ["bookmark"]=10709782154, ["bot"]=10709782230,
	["box"]=10709782497, ["building-2"]=10709782939, ["calendar"]=10709789505, ["calendar-check"]=10709783474,
	["calendar-clock"]=10709783577, ["calendar-days"]=10709783673, ["camera"]=10709789686, ["car"]=10709789810,
	["check"]=10709790644, ["check-circle"]=10709790387, ["chevron-down"]=10709790948, ["chevron-right"]=10709791437,
	["circle"]=10709798174, ["circle-dot"]=10709797837, ["clipboard-check"]=10709798443, ["clipboard-list"]=10709798792,
	["clock"]=10709805144, ["clock-3"]=10709803989, ["cloud"]=10709806740, ["cloud-sun"]=10709806631, ["code"]=10709810463,
	["code-2"]=10709807111, ["compass"]=10709811445, ["contrast"]=10709811939, ["copy"]=10709812159, ["crosshair"]=10709818534,
	["database"]=10709818996, ["download"]=10723344270, ["droplet"]=10723344432, ["eye"]=10723346959, ["file-check-2"]=10723356100,
	["file-cog"]=10723356830, ["file-plus-2"]=10723365766, ["film"]=10723374981, ["filter"]=10723375128,
	["fingerprint"]=10723375250, ["flag"]=10723375890, ["focus"]=10723377537, ["folder-cog"]=10723385213,
	["folder-open"]=10723386277, ["gamepad-2"]=10723395215, ["gauge"]=10723395708, ["globe"]=10723404337, ["globe-2"]=10723398002,
	["grid"]=10723404936, ["headphones"]=10723406165, ["home"]=10723407389, ["image"]=10723415040, ["image-plus"]=10723414827,
	["info"]=10723415903, ["keyboard"]=10723416765, ["kovarite"]=116061967761553, ["landmark"]=10723417608, ["layers"]=10723424505,
	["layout-dashboard"]=10723424646, ["link"]=10723426722, ["list-checks"]=10734884548, ["map-pin"]=10734886004,
	["menu"]=10734887784, ["message-circle"]=10734888000, ["message-square"]=10734888228, ["minus"]=10734896206,
	["monitor"]=10734896881, ["moon"]=10734897102, ["mouse-pointer-2"]=10734898194, ["move"]=10734900011, ["music"]=10734905958,
	["network"]=10734906975, ["paintbrush"]=10734910187, ["palette"]=10734910430, ["pen-tool"]=10734919503, ["play"]=10734923549,
	["refresh-cw"]=10734933222, ["rocket"]=10734934585, ["rotate-ccw"]=10734940376, ["save"]=10734941499, ["scan"]=10734942565,
	["search"]=10734943674, ["settings"]=10734950309, ["settings-2"]=10734950020, ["shield-check"]=10734951367,
	["sidebar"]=10734954301, ["sliders"]=10734963400, ["sliders-horizontal"]=10734963191, ["star"]=10734966248, ["sun"]=10734974297,
	["sun-moon"]=10734973999, ["swords"]=10734975692, ["table"]=10734976230, ["tag"]=10734976528, ["timer"]=10734984606,
	["trash-2"]=10747362241, ["upload"]=10747366434, ["user"]=10747373176, ["user-check"]=10747371901, ["user-cog"]=10747372167,
	["users"]=10747373426, ["volume-2"]=10747375679, ["wand-2"]=10747376349, ["wifi"]=10747382504, ["wind"]=10747382750,
	["wrench"]=10747383470, ["x"]=10747384394,
}
local IconAliases = {
	house = "home", ["circle-alert"] = "info", ["circle-check"] = "check-circle", ["sliders-vertical"] = "sliders",
	["message-circle-more"] = "message-circle", ["panel-left"] = "sidebar", ["shield"] = "shield-check",
	["gamepad"] = "gamepad-2", ["trash"] = "trash-2", ["cog"] = "settings", ["volume"] = "volume-2",
	["sword"] = "swords", ["wand"] = "wand-2", ["monitor-cog"] = "monitor", ["loader-circle"] = "rotate-ccw",
}
local IconModule, IconModuleState = nil, "none"
local PendingIcons = {} -- [ImageLabel] = icon name

local function PlainIcon(Url)
	return { Url = Url, ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.zero }
end

local function SetIcon(Image, Icon)
	Image.Image = Icon and Icon.Url or ""
	Image.ImageRectOffset = Icon and Icon.ImageRectOffset or Vector2.zero
	Image.ImageRectSize = Icon and Icon.ImageRectSize or Vector2.zero
end

local function LoadIconModule()
	if IconModuleState ~= "none" then
		return
	end
	IconModuleState = "loading"
	local Success, Module = pcall(function()
		return loadstring(game:HttpGet("https://raw.githubusercontent.com/notpoiu/lucide-roblox-direct/refs/heads/main/source.lua"))()
	end)
	IconModule = Success and type(Module) == "table" and Module or nil
	IconModuleState = IconModule and "ready" or "failed"
	for Image, Name in PendingIcons do
		SetIcon(Image, Library:GetIcon(Name))
	end
	table.clear(PendingIcons)
end

function Library:SetIconModule(Module)
	IconModule, IconModuleState = Module, "ready"
end

function Library:RegisterIcon(Name, Asset)
	BundledIcons[string.lower(Name)] = tonumber(Asset) or tonumber(string.match(tostring(Asset), "%d+"))
end

function Library:GetIcon(Name)
	if type(Name) ~= "string" then
		return nil
	end
	Name = string.gsub(string.lower(Name), "^lucide%-", "")
	local Asset = BundledIcons[Name]
	if Asset then
		return PlainIcon("rbxassetid://" .. Asset)
	end
	if IconModule then
		local Success, Icon = pcall(IconModule.GetAsset, Name)
		if Success and Icon then
			return Icon
		end
	end
	Asset = BundledIcons[IconAliases[Name]]
	return Asset and PlainIcon("rbxassetid://" .. Asset) or nil
end

function Library:GetCustomIcon(Name)
	if not Name or Name == "" then
		return nil
	end
	if type(Name) == "table" then
		return Name
	end
	if tonumber(Name) then
		return PlainIcon("rbxassetid://" .. tostring(Name))
	end
	if string.find(Name, "://") or string.find(Name, "roblox%.com/asset") then
		return PlainIcon(Name)
	end
	return Library:GetIcon(Name)
end

-- Put an icon on an ImageLabel, now or as soon as the full icon set has downloaded.
local function UseIcon(Image, Name)
	local Icon = Library:GetCustomIcon(Name)
	SetIcon(Image, Icon)
	local Known = type(Name) ~= "string" or BundledIcons[string.lower(Name)] ~= nil
	if type(Name) == "string" and Name ~= "" and not Known and not string.find(Name, "://") and not tonumber(Name) then
		if IconModuleState == "none" or IconModuleState == "loading" then
			PendingIcons[Image] = Name
			if IconModuleState == "none" then
				task.spawn(LoadIconModule)
			end
		end
	end
	return Image
end

local function IconLabel(Name, Size, ColorKey, Props)
	local Image = New("ImageLabel", { Size = Offset(Size, Size), ImageColor3 = ColorKey or "FontColor" })
	UseIcon(Image, Name)
	return Props and Apply(Image, Props) or Image
end

-- An icon that can turn. Roblox ignores Rotation on direct children of a layout, so the icon
-- sits in its own frame and Props go to that frame.
local function TurningIcon(Name, Size, ColorKey, Props)
	local Holder = New("Frame", { BackgroundTransparency = 1, Size = Offset(Size, Size) })
	local Image = IconLabel(Name, Size, ColorKey, { Parent = Holder })
	Apply(Holder, Props)
	return Image
end

function Library:CreateIcon(Icon, Properties, IsButton)
	local Image = New(IsButton and "ImageButton" or "ImageLabel", {})
	SetIcon(Image, type(Icon) == "table" and Icon or Library:GetCustomIcon(Icon))
	return Apply(Image, Properties or {})
end

function Library:ApplyIcon(Target, Icon)
	SetIcon(Target, Icon)
	return Target
end

function Library:ApplyLucideIcon(Target, Icon, Rotation)
	Target.Rotation = Rotation or Target.Rotation
	SetIcon(Target, Icon)
end

local ImageAssets = {
	TransparencyTexture = { Id = 139785960036434 },
	SaturationMap = { Id = 4155801252 },
	LoadingIcon = { Id = 97544096941083 },
	CheckIcon = { Id = 10709790644 },
}
Library.ImageManager = {
	AddAsset = function(Name, RobloxId, Url)
		assert(ImageAssets[Name] == nil, string.format("Asset %q already exists", Name))
		ImageAssets[Name] = { Id = RobloxId, Url = Url, Path = "Kovarite/custom_assets/" .. Name }
		Library.ImageManager.DownloadAsset(Name)
	end,
	GetAsset = function(Name)
		local Asset = ImageAssets[Name]
		return Asset and (Asset.Custom or "rbxassetid://" .. Asset.Id)
	end,
	DownloadAsset = function(Name, Force)
		local Asset = ImageAssets[Name]
		if not (Asset and Asset.Url and getcustomasset and writefile and isfile and makefolder) then
			return false, "missing functions"
		end
		return pcall(function()
			for _, Folder in { "Kovarite", "Kovarite/custom_assets" } do
				if not isfolder(Folder) then
					makefolder(Folder)
				end
			end
			if Force or not isfile(Asset.Path) then
				writefile(Asset.Path, game:HttpGet(Asset.Url))
			end
			Asset.Custom = getcustomasset(Asset.Path)
		end)
	end,
}

--// 5. Popups, tooltips, dragging \\--------------------------------------------------------

local ScreenGui = New("ScreenGui", {
	Name = "Kovarite", DisplayOrder = 998, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
do
	pcall(protectgui, ScreenGui)
	local Parented = pcall(function()
		ScreenGui.Parent = gethui()
	end)
	if not Parented or not ScreenGui.Parent then
		ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end
end
Library.ScreenGui = ScreenGui

-- Forget theme data for instances that were destroyed (moving them elsewhere is fine).
ScreenGui.DescendantRemoving:Connect(function(Object)
	if not Library.MovingWindow and (Library.Registry[Object] or Library.Corners[Object] or PendingIcons[Object]) then
		task.defer(function()
			if not Object:IsDescendantOf(ScreenGui) then
				Library.Registry[Object] = nil
				Library.Corners[Object] = nil
				Library.SpecificCorners[Object] = nil
				PendingIcons[Object] = nil
			end
		end)
	end
end)

local function Layer(ZIndex)
	return New("Frame", { BackgroundTransparency = 1, Size = Scale(1, 1), ZIndex = ZIndex, Parent = ScreenGui })
end
local Floats = Layer(10)
local Overlay = Layer(50)
local NotificationLayer = Layer(200)
Library.Floats, Library.Overlay = Floats, Overlay

local ModalElement = New("TextButton", {
	BackgroundTransparency = 1, Modal = false, Size = UDim2.new(), Text = "", Parent = ScreenGui,
})

local function IsClick(Input)
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local function IsMove(Input)
	return Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch
end

-- Follow the pointer from a press until it is released.
local function TrackDrag(Input, OnMove, OnEnd)
	local Moved, Ended
	local function Stop()
		if Moved then
			Moved:Disconnect()
			Ended:Disconnect()
			Moved = nil
			if OnEnd then
				OnEnd()
			end
		end
	end
	Moved = UserInputService.InputChanged:Connect(function(Change)
		if Library.Unloaded then
			Stop()
		elseif IsMove(Change) and (Input.UserInputType ~= Enum.UserInputType.Touch or Change == Input) then
			OnMove(Change.Position)
		end
	end)
	Ended = UserInputService.InputEnded:Connect(function(Change)
		if Change == Input or Change.UserInputType == Input.UserInputType then
			Stop()
		end
	end)
	OnMove(Input.Position)
end

function Library:MakeDraggable(Frame, Handle, IgnoreToggled, IsMainWindow)
	table.insert(Library.DraggableElements, Frame)
	return Handle.InputBegan:Connect(function(Input)
		if not IsClick(Input) or (IsMainWindow and Library.CantDragForced) then
			return
		end
		local Start, Origin = Input.Position, Frame.Position
		TrackDrag(Input, function(Point)
			local Delta = Point - Start
			local Screen, Size = ScreenGui.AbsoluteSize, Frame.AbsoluteSize
			local Anchor = Frame.AnchorPoint
			-- Always leave a piece on screen to grab again.
			local X = Origin.X.Scale * Screen.X + Origin.X.Offset + Delta.X - Anchor.X * Size.X
			local Y = Origin.Y.Scale * Screen.Y + Origin.Y.Offset + Delta.Y - Anchor.Y * Size.Y
			X = math.clamp(X, 80 - Size.X, Screen.X - 80)
			Y = math.clamp(Y, 0, math.max(0, Screen.Y - 36))
			Frame.Position = Offset(math.round(X + Anchor.X * Size.X), math.round(Y + Anchor.Y * Size.Y))
		end)
	end)
end

function Library:MakeResizable(Frame, Handle, Callback)
	return Handle.InputBegan:Connect(function(Input)
		if not IsClick(Input) then
			return
		end
		local Start, Origin = Input.Position, Frame.AbsoluteSize / Library.DPIScale
		-- Pin the top left corner so only the dragged corner moves.
		local TopLeft = Frame.AbsolutePosition
		Frame.AnchorPoint, Frame.Position = Vector2.zero, Offset(TopLeft.X, TopLeft.Y)
		TrackDrag(Input, function(Point)
			local Delta = (Point - Start) / Library.DPIScale
			Frame.Size = Offset(
				math.round(math.max(Library.MinSize.X, Origin.X + Delta.X)),
				math.round(math.max(Library.MinSize.Y, Origin.Y + Delta.Y))
			)
			if Callback then
				Callback()
			end
		end)
	end)
end

-- Popups: dropdown lists, color pickers, key modes and settings all use this one system.
local OpenPopups = {}

local function CloseMenus(Until)
	for Index = #OpenPopups, 1, -1 do
		if OpenPopups[Index] == Until then
			return
		end
		OpenPopups[Index]:Close()
	end
end

local function CreatePopup(Anchor, Info)
	local Popup = { Active = false, Destroyed = false, Holder = Anchor, Connections = {}, Menu = nil }

	local function Reposition()
		if not Popup.Active then
			return
		end
		local Zoom, Screen = Library.DPIScale, ScreenGui.AbsoluteSize
		local At, Size, Mine = Anchor.AbsolutePosition, Anchor.AbsoluteSize, Popup.Menu.AbsoluteSize
		local Extra = type(Info.Offset) == "function" and Info.Offset() or Info.Offset or { 0, 6 }
		local X = Info.AlignRight and At.X + Size.X - Mine.X or At.X + Extra[1] * Zoom
		local Y = At.Y + Size.Y + Extra[2] * Zoom
		if Y + Mine.Y > Screen.Y - 6 and At.Y - Mine.Y - 6 > 0 then
			Y = At.Y - Mine.Y - 6 * Zoom
		end
		Popup.Menu.Position = Offset(
			math.clamp(X, 6, math.max(6, Screen.X - Mine.X - 6)),
			math.clamp(Y, 6, math.max(6, Screen.Y - Mine.Y - 6))
		)
	end
	Popup.Reposition = Reposition

	local function ApplySize()
		local Size = type(Info.Size) == "function" and Info.Size() or Info.Size
		if Popup.Menu and Size then
			Popup.Menu.Size = Size
		end
	end

	local function Build()
		Popup.Menu = New("Frame", {
			BackgroundColor3 = "CardColor", Active = true, Visible = false, Size = Offset(200, 0),
			AutomaticSize = Info.AutoSize == false and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
			Parent = Overlay,
		})
		Corner(Popup.Menu, 0.75)
		Stroke(Popup.Menu)
		AddScale(Popup.Menu)
		if Info.Build then
			Info.Build(Popup.Menu, Popup)
		end
		Popup.Menu:GetPropertyChangedSignal("AbsoluteSize"):Connect(Reposition)
	end

	function Popup:Open()
		if Popup.Active or Popup.Destroyed or Library.Unloaded then
			return
		end
		-- A popup opened from inside another popup keeps its parent open.
		local Parent
		for _, Other in OpenPopups do
			if Anchor:IsDescendantOf(Other.Menu) then
				Parent = Other
			end
		end
		CloseMenus(Parent)
		if not Popup.Menu then
			Build()
		end
		Popup.Active, Popup.ParentMenu = true, Parent
		Popup.Menu.ZIndex = #OpenPopups + 1
		table.insert(OpenPopups, Popup)
		ApplySize()
		if Info.OnOpen then
			Info.OnOpen(Popup.Menu)
		end
		Popup.Menu.Visible = true
		Reposition()
		Popup.Signal = Anchor:GetPropertyChangedSignal("AbsolutePosition"):Connect(Reposition)
		if Info.ActiveCallback then
			Info.ActiveCallback(true)
		end
	end

	function Popup:Close()
		if not Popup.Active then
			return
		end
		Popup.Active = false
		local Index = table.find(OpenPopups, Popup)
		if Index then
			table.remove(OpenPopups, Index)
		end
		if Popup.Signal then
			Popup.Signal:Disconnect()
		end
		Popup.Menu.Visible = false
		if Info.ActiveCallback then
			Info.ActiveCallback(false)
		end
	end

	function Popup:Toggle()
		if Popup.Active then
			Popup:Close()
		else
			Popup:Open()
		end
	end

	function Popup:SetSize(Size)
		Info.Size = Size
		ApplySize()
	end

	function Popup:SetPosition(NewOffset)
		Info.Offset = NewOffset
		Reposition()
	end

	function Popup:Destroy()
		Popup:Close()
		Popup.Destroyed = true
		if Popup.Menu then
			Popup.Menu:Destroy()
		end
	end

	if Info.Eager then
		Build()
	end
	return Popup
end

function Library:AddContextMenu(Holder, Size, OffsetInfo, ListMode, ActiveCallback)
	local Popup = CreatePopup(Holder, {
		Size = Size, Offset = OffsetInfo, ActiveCallback = ActiveCallback, Eager = true, AutoSize = ListMode ~= nil,
	})
	if ListMode then
		Popup.List = List(Popup.Menu)
	end
	return Popup
end

Library:GiveSignal(UserInputService.InputBegan:Connect(function(Input)
	if #OpenPopups == 0 or not (IsClick(Input) or Input.UserInputType == Enum.UserInputType.MouseButton2) then
		return
	end
	for Index = #OpenPopups, 1, -1 do
		local Popup = OpenPopups[Index]
		if Library:MouseIsOverFrame(Popup.Menu, Input.Position) or Library:MouseIsOverFrame(Popup.Holder, Input.Position) then
			break
		end
		Popup:Close()
	end
end))

-- One tooltip label is shared by every element.
local TooltipLabel = New("TextLabel", {
	AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 0, BackgroundColor3 = "SideColor",
	TextSize = 13, TextWrapped = true, Visible = false, ZIndex = 100, Parent = Overlay,
})
do
	Pad(TooltipLabel, 9, 6)
	Corner(TooltipLabel, 0.5)
	Stroke(TooltipLabel)
	AddScale(TooltipLabel)
	New("UISizeConstraint", { MaxSize = V2(280, 400), Parent = TooltipLabel })
end
local ActiveTooltip

local function PlaceTooltip()
	local Mouse, Inset = UserInputService:GetMouseLocation(), GuiService:GetGuiInset()
	local Size, Screen = TooltipLabel.AbsoluteSize, ScreenGui.AbsoluteSize
	TooltipLabel.Position = Offset(
		math.clamp(Mouse.X - Inset.X + 14, 4, math.max(4, Screen.X - Size.X - 4)),
		math.clamp(Mouse.Y - Inset.Y + 16, 4, math.max(4, Screen.Y - Size.Y - 4))
	)
end

function Library:AddTooltip(Text, DisabledText, HoverInstance)
	local Tooltip = { Disabled = false, Hovering = false, Signals = {}, Text = Text, DisabledText = DisabledText }

	local function Hide()
		Tooltip.Hovering = false
		if ActiveTooltip == Tooltip then
			ActiveTooltip = nil
			TooltipLabel.Visible = false
		end
	end

	table.insert(Tooltip.Signals, HoverInstance.MouseEnter:Connect(function()
		Tooltip.Hovering = true
		task.delay(0.35, function()
			local Shown = Tooltip.Disabled and Tooltip.DisabledText or (not Tooltip.Disabled and Tooltip.Text) or nil
			if Tooltip.Hovering and type(Shown) == "string" and Shown ~= "" and #OpenPopups == 0 and not Library.Unloaded then
				ActiveTooltip = Tooltip
				TooltipLabel.Text = Shown
				TooltipLabel.Visible = true
				PlaceTooltip()
			end
		end)
	end))
	table.insert(Tooltip.Signals, HoverInstance.MouseMoved:Connect(function()
		if ActiveTooltip == Tooltip then
			PlaceTooltip()
		end
	end))
	table.insert(Tooltip.Signals, HoverInstance.MouseLeave:Connect(Hide))

	function Tooltip:Destroy()
		Hide()
		for _, Signal in Tooltip.Signals do
			Signal:Disconnect()
		end
		table.clear(Tooltip.Signals)
	end
	return Tooltip
end

-- Optional custom cursor.
local Cursor = New("Frame", {
	BackgroundTransparency = 1, Size = Offset(1, 1), Visible = false, ZIndex = 1000, Parent = ScreenGui,
})
local CursorCross = New("Frame", { BackgroundTransparency = 1, Size = Offset(1, 1), Parent = Cursor })
local CursorLines = {}
for _, Size in { Offset(13, 2), Offset(2, 13) } do
	local Line = New("Frame", {
		AnchorPoint = V2(0.5, 0.5), Size = Size, BackgroundColor3 = "WhiteColor", Parent = CursorCross,
	})
	Stroke(Line, "DarkColor", 0.3)
	table.insert(CursorLines, Line)
end
local CursorImage = New("ImageLabel", {
	AnchorPoint = V2(0.5, 0.5), Size = Offset(20, 20), Visible = false, Parent = Cursor,
})
Library.Cursor = {}
function Library.Cursor:ResetCross()
	for _, Line in CursorLines do
		Apply(Line, { BackgroundColor3 = "WhiteColor" })
	end
end
function Library.Cursor:ResetIcon()
	CursorImage.Visible, CursorCross.Visible = false, true
	CursorImage.Size, CursorImage.ImageColor3 = Offset(20, 20), Color3.new(1, 1, 1)
end
function Library.Cursor:ResetCursor()
	self:ResetCross()
	self:ResetIcon()
end
function Library.Cursor:ChangeCrossColor(C)
	for _, Line in CursorLines do
		Apply(Line, { BackgroundColor3 = C })
	end
end
function Library.Cursor:ChangeIcon(Image)
	SetIcon(CursorImage, Library:GetCustomIcon(Image))
	CursorImage.Visible, CursorCross.Visible = true, false
end
function Library.Cursor:ChangeIconColor(C)
	CursorImage.ImageColor3 = C
end
function Library.Cursor:ChangeIconSize(Size)
	CursorImage.Size = Size
end
for Old, Method in {
	ChangeCursorCrossColor = "ChangeCrossColor", ResetCursorCross = "ResetCross", ChangeCursorIcon = "ChangeIcon",
	ChangeCursorIconColor = "ChangeIconColor", ChangeCursorIconSize = "ChangeIconSize", ResetCursorIcon = "ResetIcon",
} do
	Library[Old] = function(_, ...)
		return Library.Cursor[Method](Library.Cursor, ...)
	end
end

local function RestoreMouse()
	pcall(RunService.UnbindFromRenderStep, RunService, Library.ShowCursorBinding)
	UserInputService.MouseIconEnabled = Library.OriginalMouseIconEnabled
	Cursor.Visible = false
end

local function BindCursor()
	Library.OriginalMouseIconEnabled = UserInputService.MouseIconEnabled
	pcall(RunService.UnbindFromRenderStep, RunService, Library.ShowCursorBinding)
	local WasShown = false
	RunService:BindToRenderStep(Library.ShowCursorBinding, Enum.RenderPriority.Last.Value, function()
		if Library.ShowCustomCursor then
			local Mouse, Inset = UserInputService:GetMouseLocation(), GuiService:GetGuiInset()
			UserInputService.MouseIconEnabled = false
			Cursor.Position = Offset(Mouse.X - Inset.X, Mouse.Y - Inset.Y)
			Cursor.Visible, WasShown = true, true
		elseif WasShown then
			WasShown = false
			UserInputService.MouseIconEnabled = Library.OriginalMouseIconEnabled
			Cursor.Visible = false
		end
	end)
end

-- Small floating pieces: labels, buttons and menus that live outside the window.
local function FloatCard(ClassName, Props)
	local Object = New(ClassName, {
		BackgroundColor3 = "CardColor", BackgroundTransparency = 0, AutomaticSize = Enum.AutomaticSize.XY,
		Position = Offset(12, 12), Parent = Floats,
	})
	Corner(Object, 0.65)
	Stroke(Object)
	AddScale(Object)
	return Apply(Object, Props or {})
end

local FloatCount = 0
local function NextFloatPosition()
	FloatCount += 1
	return Offset(12, 12 + (FloatCount - 1) * 42)
end

function Library:AddDraggableLabel(Info, Icon, IconPosition)
	if type(Info) == "table" then
		Info, Icon, IconPosition = Info.Text, Info.Icon, Info.IconPosition
	end
	local Holder = FloatCard("Frame", { Position = NextFloatPosition(), Active = true })
	Pad(Holder, 12, 8)
	List(Holder, 8, "X")
	local Image = IconLabel(Icon, 16, "AccentColor", { Visible = Icon ~= nil, Parent = Holder })
	local Text = New("TextLabel", { AutomaticSize = Enum.AutomaticSize.XY, Text = Info or "", LayoutOrder = 1, Parent = Holder })

	local Label = { Connections = {}, Destroyed = false, Label = Text, Holder = Holder }
	function Label:SetText(Value)
		Text.Text = Value
	end
	function Label:SetVisible(Value)
		Holder.Visible = Value
	end
	function Label:SetIcon(Value)
		UseIcon(Image, Value)
		Image.Visible = Value ~= nil and Value ~= ""
	end
	function Label:SetIconPosition(Value)
		Image.LayoutOrder = string.lower(tostring(Value)) == "right" and 2 or 0
	end
	function Label:Destroy()
		Label.Destroyed = true
		Holder:Destroy()
	end
	Label:SetIconPosition(IconPosition)
	Library:MakeDraggable(Holder, Holder, true)
	return Label
end

local function DraggableButtonBase(Func, ExcludeDragging)
	local Button = FloatCard("TextButton", { Position = NextFloatPosition() })
	Hover(Button, "CardColor", "HoverColor")
	local Table = { Connections = {}, Destroyed = false, Button = Button }
	local Start
	Button.InputBegan:Connect(function(Input)
		if IsClick(Input) then
			Start = Input.Position
		end
	end)
	Button.InputEnded:Connect(function(Input) -- a tap clicks, a drag only moves
		if IsClick(Input) and Start and (Input.Position - Start).Magnitude < 8 then
			Library:SafeCallback(Func, Table)
		end
		Start = nil
	end)
	if not ExcludeDragging then
		Library:MakeDraggable(Button, Button, true)
	end
	function Table:Destroy()
		Table.Destroyed = true
		Button:Destroy()
	end
	return Table, Button
end

function Library:AddDraggableButton(Text, Func, _, ExcludeDragging)
	if type(Text) == "table" then
		Text, Func, ExcludeDragging = Text.Text, Text.Func or Text.Callback, Text.ExcludeDragging
	end
	local Table, Button = DraggableButtonBase(Func, ExcludeDragging)
	Pad(Button, 14, 9)
	Button.Text = Text or ""
	function Table:SetText(Value)
		Button.Text = Value
	end
	return Table
end

function Library:AddDraggableImageButton(Icon, IconSize, Func, _, ExcludeDragging)
	if type(Icon) == "table" then
		Icon, IconSize, Func, ExcludeDragging = Icon.Icon, Icon.IconSize, Icon.Func or Icon.Callback, Icon.ExcludeDragging
	end
	local Table, Button = DraggableButtonBase(Func, ExcludeDragging)
	Pad(Button, 10)
	Table.IconImage = IconLabel(Icon, IconSize or 24, "FontColor", { Parent = Button })
	function Table:SetIcon(Value)
		UseIcon(Table.IconImage, Value)
	end
	function Table:SetIconSize(Value)
		Table.IconImage.Size = Offset(Value, Value)
	end
	return Table
end

function Library:AddDraggableMenu(Name)
	local Holder = FloatCard("Frame", { Active = true, AutomaticSize = Enum.AutomaticSize.Y, Size = Offset(230, 0) })
	List(Holder)
	local Label = New("TextLabel", { FontFace = "FontBold", Size = UDim2.new(1, 0, 0, 36), Text = Name, Parent = Holder })
	local Padding = Pad(Label, 12, 0)
	local Line = New("Frame", { BackgroundColor3 = "OutlineColor", Size = UDim2.new(1, 0, 0, 1), LayoutOrder = 1, Parent = Holder })
	local Container = Box(Holder, { LayoutOrder = 2 })
	Pad(Container, 8)
	List(Container, 4)
	Library:MakeDraggable(Holder, Label, true)
	return Holder, Container, Label, Line, Padding
end

local Watermark
function Library:SetWatermarkVisibility(Visible)
	Watermark = Watermark or Library:AddDraggableLabel("")
	Watermark:SetVisible(Visible)
end
function Library:SetWatermark(Text)
	Watermark = Watermark or Library:AddDraggableLabel("")
	Watermark:SetText(Text)
end

--// 6. Notifications \\---------------------------------------------------------------------

local NotifyList
local NotificationArea = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0, 300, 1, -24), Parent = NotificationLayer })
AddScale(NotificationArea)
NotifyList = List(NotificationArea, 8)

local function NotifyLeft()
	return string.find(string.lower(Library.NotifySide), "left") ~= nil
end

function Library:SetNotifySide(Side)
	Library.NotifySide = tostring(Side)
	local Left, Bottom = NotifyLeft(), string.find(string.lower(Library.NotifySide), "bottom") ~= nil
	NotificationArea.AnchorPoint = V2(Left and 0 or 1, 0)
	NotificationArea.Position = UDim2.new(Left and 0 or 1, Left and 12 or -12, 0, 12)
	NotifyList.VerticalAlignment = Bottom and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
end
Library:SetNotifySide("Right")
function Library:UpdateNotificationPositions() end -- the list layout does this

function Library:Notify(Info, Time, SoundId, Volume)
	local Data
	if type(Info) == "table" then
		Data = table.clone(Info)
		Data.Description = tostring(Info.Description or Info.Content or "")
		Data.Title = Info.Title and tostring(Info.Title) or nil
	else
		Data = { Description = tostring(Info), Time = Time, SoundId = SoundId, Volume = Volume }
	end
	Data.Time, Data.Destroyed = Data.Time or 5, false
	local OnInstance = typeof(Data.Time) == "Instance"

	local Slot = New("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = NotificationArea,
	})
	local Holder = New("Frame", {
		BackgroundColor3 = "CardColor", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = PopupAlpha, Position = Scale(NotifyLeft() and -1.2 or 1.2, 0), Parent = Slot,
	})
	FollowTheme(Holder)
	Corner(Holder, 0.75)
	Stroke(Holder)

	local Row = Box(Holder)
	Pad(Row, 12, 11, 12, 13)
	List(Row, 11, "X", { VerticalAlignment = Enum.VerticalAlignment.Top })
	local IconBox = New("Frame", { BackgroundColor3 = "SoftAccent", Size = Offset(30, 30), Parent = Row })
	Corner(IconBox, 0.6)
	local Image = IconLabel(Data.BigIcon or Data.Icon or "bell", 16, "AccentColor", {
		AnchorPoint = V2(0.5, 0.5), Position = Scale(0.5, 0.5), Parent = IconBox,
	})
	if Data.IconColor then
		Apply(Image, { ImageColor3 = Data.IconColor })
	end
	local TextBoxHolder = Box(Row, { LayoutOrder = 1 })
	Flex(TextBoxHolder)
	List(TextBoxHolder, 2)
	local Title = New("TextLabel", {
		FontFace = "FontBold", AutomaticSize = Enum.AutomaticSize.Y, Size = Scale(1, 0), TextWrapped = true,
		Text = Data.Title or "", Visible = Data.Title ~= nil, Parent = TextBoxHolder,
	})
	local Description = New("TextLabel", {
		TextColor3 = Data.Title and "SubColor" or "FontColor", TextSize = 13, AutomaticSize = Enum.AutomaticSize.Y,
		Size = Scale(1, 0), TextWrapped = true, Text = Data.Description, Visible = Data.Description ~= "", Parent = TextBoxHolder,
	})
	if Data.TitleColor then
		Apply(Title, { TextColor3 = Data.TitleColor })
	end
	if Data.DescriptionColor then
		Apply(Description, { TextColor3 = Data.DescriptionColor })
	end

	local Bar = New("Frame", {
		AnchorPoint = V2(0, 1), Position = UDim2.new(0, 12, 1, -5), Size = UDim2.new(1, -24, 0, 2),
		BackgroundColor3 = "TrackColor", Visible = (not Data.Persist and not OnInstance) or type(Data.Steps) == "number", Parent = Holder,
	})
	Corner(Bar, 0, UDim.new(1, 0))
	local Fill = New("Frame", { BackgroundColor3 = "AccentColor", Size = Scale(Data.Steps and 0 or 1, 1), Parent = Bar })
	Corner(Fill, 0, UDim.new(1, 0))

	function Data:Resize() end
	function Data:ChangeTitle(Text)
		Data.Title = tostring(Text)
		Title.Text, Title.Visible = Data.Title, true
	end
	function Data:ChangeDescription(Text)
		Data.Description = tostring(Text)
		Description.Text, Description.Visible = Data.Description, Data.Description ~= ""
	end
	function Data:ChangeStep(Step)
		if Data.Steps then
			Tween(Fill, { Size = Scale(math.clamp(Step or 0, 0, Data.Steps) / Data.Steps, 1) })
		end
	end
	function Data:Destroy(Reason)
		if Data.Destroyed then
			return
		end
		Data.Destroyed = true
		if type(Data.Callback) == "function" then
			task.spawn(pcall, Data.Callback, Reason or "script")
		end
		Library.Notifications[Slot] = nil
		if Library.Unloaded then
			return
		end
		Tween(Holder, { Position = Scale(NotifyLeft() and -1.2 or 1.2, 0) }, Library.NotifyTweenInfo)
		task.delay(0.18, function()
			local Height = Slot.AbsoluteSize.Y / Library.DPIScale
			Slot.AutomaticSize = Enum.AutomaticSize.None
			Slot.Size = UDim2.new(1, 0, 0, Height)
			Tween(Slot, { Size = UDim2.new(1, 0, 0, -8) })
			task.wait(0.18)
			Slot:Destroy()
		end)
	end

	if Data.SoundId then
		local Sound = Instance.new("Sound")
		Sound.SoundId = tonumber(Data.SoundId) and "rbxassetid://" .. Data.SoundId or Data.SoundId
		Sound.Volume = tonumber(Data.Volume) or 3
		Sound.PlayOnRemove = true
		Sound.Parent = SoundService
		Sound:Destroy()
	end

	Data.Holder = Holder
	Library.Notifications[Slot] = Data
	local Click = New("TextButton", { BackgroundTransparency = 1, Size = Scale(1, 1), ZIndex = 5, Parent = Holder })
	Click.MouseButton1Click:Connect(function()
		if not Data.Persist and not OnInstance then
			Data:Destroy("click")
		end
	end)
	Tween(Holder, { Position = UDim2.new() }, Library.NotifyTweenInfo)

	if OnInstance then
		Data.Time.Destroying:Once(function()
			Data:Destroy("instance")
		end)
	elseif not Data.Persist then
		if not Data.Steps then
			Tween(Fill, { Size = Scale(0, 1) }, TweenInfo.new(Data.Time, Enum.EasingStyle.Linear))
		end
		task.delay(Data.Time, function()
			Data:Destroy("timer")
		end)
	end
	return Data
end

for Name, Style in { Success = { "check-circle", Color(82, 214, 140) }, Error = { "x", Color(255, 92, 104) },
	Warning = { "info", Color(255, 184, 76) }, Info = { "info", "AccentColor" } } do
	Library[Name] = function(_, Title, Description, Time)
		return Library:Notify({ Title = Title, Description = Description, Time = Time, Icon = Style[1], IconColor = Style[2] })
	end
end


--// 7. Addons: KeyPicker, ColorPicker, Settings \\------------------------------------------

function Library:OnUnload(Callback)
	table.insert(Library.UnloadSignals, Callback)
end

function Library:UpdateAddons(Parent)
	for _, Addon in Parent and Parent.Addons or {} do
		Addon:Update()
	end
end

local DependencyQueued = false
function Library:UpdateDependencyBoxes(Immediate)
	if not Immediate then
		if not DependencyQueued then
			DependencyQueued = true
			task.defer(Library.UpdateDependencyBoxes, Library, true)
		end
		return
	end
	DependencyQueued = false
	if not Library.Unloaded then
		for _, Depbox in Library.DependencyBoxes do
			Depbox:Update()
		end
	end
end

local function RemoveFrom(Table, Value)
	local Index = table.find(Table, Value)
	if Index then
		table.remove(Table, Index)
	end
end

-- Shared by everything that can be created and destroyed.
local function DestroyObject(Object, Store)
	if Object.Destroyed then
		return
	end
	Object.Destroyed = true
	for _, Connection in Object.Connections or {} do
		Connection:Disconnect()
	end
	for Index = #(Object.Addons or {}), 1, -1 do
		Object.Addons[Index]:Destroy()
	end
	if Object.TooltipTable then
		Object.TooltipTable:Destroy()
	end
	if Object.Menu and Object.Menu.Destroy then
		Object.Menu:Destroy()
	end
	if Object.Holder then
		Object.Holder:Destroy()
	end
	if Object.Parent and Object.Parent.Elements then
		RemoveFrom(Object.Parent.Elements, Object)
	end
	if Store and Object.Idx ~= nil and Store[Object.Idx] == Object then
		Store[Object.Idx] = nil
	end
end

local MouseKeys = {
	MB1 = Enum.UserInputType.MouseButton1, MB2 = Enum.UserInputType.MouseButton2, MB3 = Enum.UserInputType.MouseButton3,
}
local ModifierKeys = {
	LAlt = Enum.KeyCode.LeftAlt, RAlt = Enum.KeyCode.RightAlt, LCtrl = Enum.KeyCode.LeftControl,
	RCtrl = Enum.KeyCode.RightControl, LShift = Enum.KeyCode.LeftShift, RShift = Enum.KeyCode.RightShift,
	Tab = Enum.KeyCode.Tab, CapsLock = Enum.KeyCode.CapsLock,
}
local MouseNames, ModifierNames = {}, {}
for Name, Input in MouseKeys do
	MouseNames[Input] = Name
end
for Name, Key in ModifierKeys do
	ModifierNames[Key] = Name
end

local function KeyFromName(Name)
	if not Name or Name == "None" then
		return true, nil
	end
	return pcall(function()
		return MouseKeys[Name] or Enum.KeyCode[Name]
	end)
end

local function ModifiersHeld(Modifiers)
	for _, Name in Modifiers do
		if ModifierKeys[Name] and not UserInputService:IsKeyDown(ModifierKeys[Name]) then
			return false
		end
	end
	return true
end

-- Keybind list overlay
local KeyPickers = {}
do
	local Frame, Container, Label, Line = Library:AddDraggableMenu("Keybinds")
	Frame.AnchorPoint, Frame.Position, Frame.Visible = V2(0, 0.5), UDim2.new(0, 12, 0.5, 0), false
	Library.KeybindFrame, Library.KeybindContainer = Frame, Container

	local SettingsFrame, SettingsContainer = Library:AddDraggableMenu("Visible keybinds")
	SettingsFrame.Visible = false

	local Tools = New("Frame", {
		AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, 12, 0.5, 0), Size = Offset(52, 24), BackgroundTransparency = 1, Parent = Label,
	})
	List(Tools, 8, "X", { HorizontalAlignment = Enum.HorizontalAlignment.Right })
	Pad(Tools, 0, 0, 10, 0)
	local function Tool(Icon, Order, Func)
		local Button = New("ImageButton", { Size = Offset(15, 15), ImageColor3 = "SubColor", LayoutOrder = Order, Parent = Tools })
		UseIcon(Button, Icon)
		Button.MouseButton1Click:Connect(Func)
		return Button
	end

	local Menu = {
		VisibilityControl = false, Collapsed = false, SettingsOpen = false, Frame = Frame, Container = Container,
		SettingsFrame = SettingsFrame, SettingsContainer = SettingsContainer,
	}
	Library.KeybindMenu = Menu
	local SettingsButton = Tool("settings", 1, function()
		Menu:ToggleSettings()
	end)
	SettingsButton.Visible = false
	local Chevron = Tool("chevron-down", 2, function()
		Menu:ToggleCollapsed()
	end)

	function Menu:RefreshSettings()
		for _, Child in SettingsContainer:GetChildren() do
			if Child:IsA("GuiObject") then
				Child:Destroy()
			end
		end
		for _, Picker in KeyPickers do
			if not Picker.NoUI then
				local Row = New("TextButton", {
					BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), TextXAlignment = Enum.TextXAlignment.Left,
					Text = Picker.Text, TextTransparency = Picker.MenuVisible and 0 or 0.55, Parent = SettingsContainer,
				})
				IconLabel("check", 14, "AccentColor", {
					AnchorPoint = V2(1, 0.5), Position = Scale(1, 0.5), Visible = Picker.MenuVisible, Parent = Row,
				})
				Row.MouseButton1Click:Connect(function()
					Picker:SetMenuVisibility(not Picker.MenuVisible)
				end)
			end
		end
	end
	function Menu:SetCollapsed(Collapsed)
		Menu.Collapsed = Collapsed == true
		Container.Visible, Line.Visible = not Menu.Collapsed, not Menu.Collapsed
		UseIcon(Chevron, Menu.Collapsed and "chevron-right" or "chevron-down")
	end
	function Menu:ToggleCollapsed()
		Menu:SetCollapsed(not Menu.Collapsed)
	end
	function Menu:SetSettingsOpen(Open)
		if Open and not Menu.VisibilityControl then
			return
		end
		Menu.SettingsOpen = Open == true
		SettingsFrame.Visible = Menu.SettingsOpen
		if Open then
			Menu:RefreshSettings()
			SettingsFrame.Position = Offset(Frame.AbsolutePosition.X + Frame.AbsoluteSize.X + 8, Frame.AbsolutePosition.Y)
		end
	end
	function Menu:ToggleSettings()
		Menu:SetSettingsOpen(not Menu.SettingsOpen)
	end
	function Menu:SetVisibilityControl(Enabled)
		Menu.VisibilityControl = Enabled == true
		SettingsButton.Visible = Menu.VisibilityControl
		if not Enabled then
			Menu:SetSettingsOpen(false)
		end
	end
	function Menu:Destroy()
		Frame:Destroy()
		SettingsFrame:Destroy()
	end
end

local function CreateKeybindRow(Picker, ParentObj)
	local Holder = New("TextButton", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), Parent = Library.KeybindContainer })
	List(Holder, 8, "X")
	local Dot = New("Frame", { Size = Offset(7, 7), BackgroundColor3 = "TrackColor", Parent = Holder })
	Corner(Dot, 0, UDim.new(1, 0))
	local Label = New("TextLabel", { Size = Scale(0, 1), TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, Parent = Holder })
	Flex(Label)
	local Key = New("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X, Size = Offset(0, 18), TextSize = 12, TextColor3 = "SubColor", BackgroundTransparency = 0,
		BackgroundColor3 = "MainColor", LayoutOrder = 2, Parent = Holder,
	})
	Pad(Key, 6, 0)
	Corner(Key, 0.35)

	local Row = { Normal = true, Holder = Holder, Label = Label, Checkbox = Dot, Loaded = true }
	function Row:Display(State)
		Tween(Dot, { BackgroundColor3 = State and "AccentColor" or "TrackColor" })
		Apply(Label, { TextColor3 = State and "FontColor" or "SubColor" })
	end
	function Row:SetText(Text)
		Label.Text = Text
	end
	function Row:SetKey(Text)
		Key.Text = Text
	end
	function Row:SetVisibility(Visible)
		Holder.Visible = Visible
	end
	function Row:SetNormal(Normal)
		Row.Normal = Normal
	end
	Holder.MouseButton1Click:Connect(function()
		if not Row.Normal and not ParentObj.Disabled then
			Picker.Toggled = not Picker.Toggled
			Picker:DoClick()
			Picker:Update()
		end
	end)
	table.insert(Library.KeybindToggles, Row)
	return Row
end

local Addons = {}
Addons.__index = Addons

function Addons:AddKeyPicker(Idx, Info)
	if self.Destroyed then
		return nil
	end
	Info = Library:Validate(Info, {
		Text = "KeyPicker", Default = "None", DefaultModifiers = {}, Blacklisted = {}, BlacklistedModifiers = {},
		Whitelisted = {}, WhitelistedModifiers = {}, Mode = "Toggle", Modes = { "Always", "Toggle", "Hold" }, SyncToggleState = false,
	})
	local ParentObj = self
	local ForButton = ParentObj.Type == "Button" or ParentObj.Type == "SubButton"
	if ForButton then
		assert(Info.Mode == "Press", "KeyPicker on Buttons can only be applied with the 'Press' mode.")
	end
	if Info.Mode == "Press" then
		assert(ForButton or ParentObj.Type == "Label", "KeyPicker with the mode 'Press' can be only applied on Labels and Buttons.")
		Info.SyncToggleState, Info.Modes = false, { "Press" }
	elseif Info.SyncToggleState then
		Info.Modes = { "Toggle", "Hold" }
		if not table.find(Info.Modes, Info.Mode) then
			Info.Mode = "Toggle"
		end
	end
	if typeof(Info.Default) == "EnumItem" then
		Info.Default = MouseNames[Info.Default] or Info.Default.Name
	end

	local Picker = {
		Connections = {}, Text = Info.Text, Value = Info.Default, Modifiers = Info.DefaultModifiers, DisplayValue = Info.Default,
		Blacklisted = Info.Blacklisted, BlacklistedModifiers = Info.BlacklistedModifiers,
		Whitelisted = Info.Whitelisted, WhitelistedModifiers = Info.WhitelistedModifiers,
		Toggled = false, Mode = Info.Mode, SyncToggleState = Info.SyncToggleState,
		NoUI = Info.NoUI == true, MenuVisible = Info.NoUI ~= true,
		Callback = Info.Callback or Noop, ChangedCallback = Info.ChangedCallback or Noop,
		Changed = Info.Changed or Noop, Clicked = Info.Clicked or Noop,
		Type = "KeyPicker", Idx = Idx, Picking = false, ParentObj = ParentObj, WaitForCallback = Info.WaitForCallback,
	}
	if Picker.SyncToggleState then
		Picker.Toggled = ParentObj.Value == true
	end

	local Chip = New("TextButton", {
		AutomaticSize = Enum.AutomaticSize.X, Size = Offset(28, 22), BackgroundColor3 = "MainColor", TextSize = 12,
		TextColor3 = "SubColor", LayoutOrder = 50, Parent = ParentObj.AddonHolder,
	})
	Pad(Chip, 8, 0)
	Corner(Chip, 0.4)
	local ChipStroke = Stroke(Chip)
	Hover(Chip, "MainColor", "HoverColor")
	Picker.Holder = Chip

	local Menu = CreatePopup(Chip, {
		Size = Offset(110, 0), AlignRight = true,
		Build = function(Frame)
			Pad(Frame, 5)
			List(Frame, 2)
			for _, Mode in Info.Modes do
				local Row = New("TextButton", { Name = Mode, BackgroundColor3 = "CardColor", Size = UDim2.new(1, 0, 0, 26), TextSize = 13, Text = Mode, Parent = Frame })
				Corner(Row, 0.4)
				Hover(Row, "CardColor", "HoverColor")
				Row.MouseButton1Click:Connect(function()
					Picker:SetValue({ Picker.Value, Mode, Picker.Modifiers })
					Picker.Menu:Close()
				end)
			end
		end,
		OnOpen = function(Frame)
			for _, Row in Frame:GetChildren() do
				if Row:IsA("TextButton") then
					Apply(Row, { TextColor3 = Row.Name == Picker.Mode and "AccentColor" or "SubColor" })
				end
			end
		end,
	})
	Picker.Menu = Menu
	local Row = not Picker.NoUI and CreateKeybindRow(Picker, ParentObj) or nil

	local function RefreshDisplayValue()
		Picker.DisplayValue = #Picker.Modifiers > 0 and table.concat(Picker.Modifiers, " + ") .. " + " .. Picker.Value or Picker.Value
	end
	RefreshDisplayValue()

	function Picker:Display(Text)
		if not Library.Unloaded then
			Chip.Text = Text or Picker.DisplayValue
		end
	end

	function Picker:GetState()
		if Picker.Mode == "Always" then
			return true
		elseif Picker.Mode == "Hold" then
			local Key = Picker.Value
			if Key == "None" or Key == "Unknown" or Picker.Picking or UserInputService:GetFocusedTextBox() or not ModifiersHeld(Picker.Modifiers) then
				return false
			end
			if MouseKeys[Key] then
				return not Library.Toggled and UserInputService:IsMouseButtonPressed(MouseKeys[Key])
			end
			return UserInputService:IsKeyDown(Enum.KeyCode[Key])
		end
		return Picker.Toggled
	end

	function Picker:Update()
		Picker:Display()
		local Disabled = ParentObj.Disabled == true
		Chip.Active, Chip.TextTransparency = not Disabled, Disabled and 0.6 or 0
		if Disabled then
			Menu:Close()
		end
		local State = Picker:GetState()
		if Picker.SyncToggleState and not Disabled and ParentObj.Value ~= State then
			ParentObj:SetValue(State)
		end
		if Row then
			Row:SetNormal(not (Library.ShowToggleFrameInKeybinds and Picker.Mode == "Toggle"))
			Row:SetText(Picker.Text)
			Row:SetKey(Picker.DisplayValue)
			Row:SetVisibility(Picker.MenuVisible and Picker.Value ~= "None" and not Disabled)
			Row:Display(State)
		end
	end

	function Picker:OnChanged(Func)
		Picker.Changed = Func
	end
	function Picker:OnClick(Func)
		Picker.Clicked = Func
	end

	function Picker:DoClick()
		if Picker.Picking or ParentObj.Disabled then
			return
		end
		if Picker.Mode == "Press" then
			if Picker.Toggled and Picker.WaitForCallback then
				return
			end
			Picker.Toggled = true
		end
		Library:SafeCallback(Picker.Callback, Picker.Toggled)
		Library:SafeCallback(Picker.Clicked, Picker.Toggled)
		if ForButton then
			Library:SafeCallback(ParentObj.Func, Picker.Toggled)
		end
		if Library.ToggleKeybind == Picker then
			Library:Toggle()
		end
		if Picker.Mode == "Press" then
			Picker.Toggled = false
		end
	end

	function Picker:RunChanged(Valid, KeyCode)
		if ParentObj.Disabled then
			return
		end
		if Valid == nil or KeyCode == nil then
			Valid, KeyCode = KeyFromName(Picker.Value)
		end
		local Held = {}
		for _, Name in Picker.Modifiers do
			table.insert(Held, ModifierKeys[Name])
		end
		Library:SafeCallback(Picker.ChangedCallback, KeyCode, Held)
		Library:SafeCallback(Picker.Changed, KeyCode, Held)
	end

	function Picker:SetValue(Data)
		if type(Data) ~= "table" then
			Data = { Data }
		end
		local Key, Mode, Modifiers = Data[1], Data[2], Data[3]
		if typeof(Key) == "EnumItem" then
			Key = MouseNames[Key] or Key.Name
		end
		local Valid, KeyCode = KeyFromName(Key)
		Picker.Value = Key == nil and "None" or Valid and Key or "Unknown"
		if type(Modifiers) == "table" then
			local Clean = {}
			for _, Name in Modifiers do
				if ModifierKeys[Name] and not table.find(Clean, Name) then
					table.insert(Clean, Name)
				end
			end
			Picker.Modifiers = Clean
		end
		RefreshDisplayValue()
		if table.find(Info.Modes, Mode) then
			Picker.Mode = Mode
		end
		Picker:Update()
		Picker:RunChanged(Valid, KeyCode)
	end

	function Picker:SetText(Text)
		Picker.Text = Text
		Picker:Update()
	end

	function Picker:SetMenuVisibility(Visible)
		Picker.MenuVisible = Visible
		Picker:Update()
		if Library.KeybindMenu and Library.KeybindMenu.SettingsOpen then
			Library.KeybindMenu:RefreshSettings()
		end
	end

	local function Allowed(Name, IsModifier)
		local White = IsModifier and Picker.WhitelistedModifiers or Picker.Whitelisted
		local Black = IsModifier and Picker.BlacklistedModifiers or Picker.Blacklisted
		return (#White == 0 or table.find(White, Name) ~= nil) and not table.find(Black, Name)
	end

	-- Wait for a key. A held modifier plus a key makes a combo; a modifier alone is a key.
	Chip.MouseButton1Click:Connect(function()
		if Picker.Picking or Library.IsPicking or ParentObj.Disabled then
			return
		end
		Picker.Picking, Library.IsPicking, ParentObj.AnyKeyPickerPicking = true, true, true
		Picker:Display("...")
		Tween(ChipStroke, { Color = "AccentColor" })

		local Held, Key = {}, nil
		local Began, Ended, Finished
		local function Finish(NewKey, Modifiers)
			if Finished then
				return
			end
			Finished = true
			Began:Disconnect()
			Ended:Disconnect()
			if Library.Unloaded or Picker.Destroyed then
				Library.IsPicking = false
				return
			end
			Tween(ChipStroke, { Color = "OutlineColor" })
			if NewKey then
				Picker.Toggled = ParentObj.Type == "Toggle" and ParentObj.Value or false
				Picker:SetValue({ NewKey, Picker.Mode, Modifiers })
			else
				Picker:Display()
			end
			task.wait(0.15) -- do not trigger the new bind with the same press
			Picker.Picking, Library.IsPicking, ParentObj.AnyKeyPickerPicking = false, false, false
		end
		Began = UserInputService.InputBegan:Connect(function(Input)
			if UserInputService:GetFocusedTextBox() then
				return Finish(nil)
			end
			if Input.KeyCode == Enum.KeyCode.Escape then
				return Finish("None", {})
			end
			local Modifier = ModifierNames[Input.KeyCode]
			if Modifier then
				if Allowed(Modifier, true) then
					table.insert(Held, Modifier)
				end
				return
			end
			Key = MouseNames[Input.UserInputType] or (Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode.Name) or nil
			if Key and Allowed(Key, false) then
				Finish(Key, Held)
			end
		end)
		Ended = UserInputService.InputEnded:Connect(function(Input)
			local Modifier = ModifierNames[Input.KeyCode]
			if Modifier and table.find(Held, Modifier) then
				Finish(Input.KeyCode.Name, {})
			end
		end)
	end)
	Chip.MouseButton2Click:Connect(function()
		if not ParentObj.Disabled and #Info.Modes > 1 then
			Menu:Toggle()
		end
	end)

	function Picker:Destroy()
		RemoveFrom(KeyPickers, Picker)
		if Row then
			RemoveFrom(Library.KeybindToggles, Row)
			Row.Holder:Destroy()
		end
		RemoveFrom(ParentObj.Addons, Picker)
		DestroyObject(Picker, Options)
	end

	table.insert(KeyPickers, Picker)
	table.insert(ParentObj.Addons, Picker)
	Picker.Default, Picker.DefaultModifiers = Picker.Value, table.clone(Picker.Modifiers)
	Options[Idx] = Picker
	Picker:Update()
	return self
end

-- One listener serves every keybind.
Library:GiveSignal(UserInputService.InputBegan:Connect(function(Input)
	if Library.Unloaded or Library.IsPicking or UserInputService:GetFocusedTextBox() then
		return
	end
	local Mouse = MouseNames[Input.UserInputType]
	local Key = Mouse or (Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode.Name)
	if not Key or (Mouse and Library.Toggled) then
		return
	end
	for _, Picker in table.clone(KeyPickers) do
		if Picker.Value == Key and Picker.Mode ~= "Always" and not Picker.ParentObj.Disabled and ModifiersHeld(Picker.Modifiers) then
			if Picker.Mode == "Toggle" then
				Picker.Toggled = not Picker.Toggled
			end
			if Picker.Mode ~= "Hold" then
				task.spawn(Picker.DoClick, Picker)
			end
			if not Library.Unloaded then
				Picker:Update()
			end
		end
	end
end))
Library:GiveSignal(UserInputService.InputEnded:Connect(function(Input)
	local Key = MouseNames[Input.UserInputType] or Input.KeyCode.Name
	for _, Picker in KeyPickers do
		if Picker.Mode == "Hold" and (Picker.Value == Key or ModifierNames[Input.KeyCode]) then
			Picker:Update()
		end
	end
end))

local RainbowPickers = {}
Library:GiveSignal(RunService.Heartbeat:Connect(function()
	if next(RainbowPickers) then
		local Hue = (os.clock() * 0.2) % 1
		for Picker in RainbowPickers do
			Picker.Hue, Picker.Sat, Picker.Vib = Hue, math.max(Picker.Sat, 0.5), math.max(Picker.Vib, 0.6)
			Picker:Update()
		end
	end
end))

function Addons:AddColorPicker(Idx, Info)
	if self.Destroyed then
		return nil
	end
	Info = Library:Validate(Info, { Default = Color3.new(1, 1, 1) })
	local ParentObj = self
	local Picker = {
		Connections = {}, Destroyed = false, Value = Info.Default, Transparency = Info.Transparency or 0, Title = Info.Title,
		Callback = Info.Callback or Noop, Changed = Info.Changed or Noop, Type = "ColorPicker", Idx = Idx, Rainbow = false,
	}
	Picker.Hue, Picker.Sat, Picker.Vib = Info.Default:ToHSV()

	local Swatch = New("TextButton", { BackgroundColor3 = Info.Default, Size = Offset(28, 20), LayoutOrder = 40, Parent = ParentObj.AddonHolder })
	Corner(Swatch, 0.4)
	Stroke(Swatch, "FontColor", 0.8)
	Picker.Holder = Swatch

	local Ui -- parts of the menu, once it has been opened
	local function Bar(Parent, Order, OnMove)
		local Track = New("TextButton", { BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, 0, 0, 12), LayoutOrder = Order, Parent = Parent })
		Corner(Track, 0, UDim.new(1, 0))
		local Knob = New("Frame", {
			AnchorPoint = V2(0.5, 0.5), Size = Offset(16, 16), BackgroundColor3 = Color3.new(1, 1, 1), Position = Scale(0, 0.5), Parent = Track,
		})
		Corner(Knob, 0, UDim.new(1, 0))
		Stroke(Knob, "DarkColor", 0.6)
		Track.InputBegan:Connect(function(Input)
			if IsClick(Input) then
				TrackDrag(Input, function(Point)
					OnMove(math.clamp((Point.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1))
				end)
			end
		end)
		return Track, Knob
	end

	local Menu = CreatePopup(Swatch, {
		Size = Offset(232, 0), AlignRight = true,
		Build = function(Frame)
			Ui = {}
			Pad(Frame, 12)
			List(Frame, 10)
			New("TextLabel", {
				FontFace = "FontBold", Size = UDim2.new(1, 0, 0, 16), Text = Picker.Title or ParentObj.Text or "Color",
				TextTruncate = Enum.TextTruncate.AtEnd, Parent = Frame,
			})
			-- Saturation and brightness square
			Ui.Map = New("TextButton", { Size = UDim2.new(1, 0, 0, 130), LayoutOrder = 1, Parent = Frame })
			Corner(Ui.Map, 0.5)
			for Index, Shade in { Color3.new(1, 1, 1), Color3.new(0, 0, 0) } do
				local Layer2 = New("Frame", { BackgroundColor3 = Shade, Size = Scale(1, 1), ZIndex = Index, Parent = Ui.Map })
				Corner(Layer2, 0.5)
				New("UIGradient", {
					Rotation = Index == 2 and -90 or 0, Transparency = NumberSequence.new(0, 1), Parent = Layer2,
				})
			end
			Ui.Dot = New("Frame", { AnchorPoint = V2(0.5, 0.5), Size = Offset(12, 12), BackgroundTransparency = 1, ZIndex = 5, Parent = Ui.Map })
			Corner(Ui.Dot, 0, UDim.new(1, 0))
			New("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2, Parent = Ui.Dot })
			Ui.Map.InputBegan:Connect(function(Input)
				if IsClick(Input) then
					TrackDrag(Input, function(Point)
						local At, Size = Ui.Map.AbsolutePosition, Ui.Map.AbsoluteSize
						Picker.Sat = math.clamp((Point.X - At.X) / Size.X, 0, 1)
						Picker.Vib = 1 - math.clamp((Point.Y - At.Y) / Size.Y, 0, 1)
						Picker:Update()
					end)
				end
			end)
			-- Hue
			local Hue
			Hue, Ui.HueKnob = Bar(Frame, 2, function(X)
				Picker.Hue = math.min(X, 0.999)
				Picker:Update()
			end)
			local Keys = {}
			for Step = 0, 6 do
				table.insert(Keys, ColorSequenceKeypoint.new(Step / 6, Color3.fromHSV(math.min(Step / 6, 0.999), 1, 1)))
			end
			New("UIGradient", { Color = ColorSequence.new(Keys), Parent = Hue })
			-- Transparency, when the script asked for it
			if Info.Transparency then
				Ui.Alpha, Ui.AlphaKnob = Bar(Frame, 3, function(X)
					Picker.Transparency = X
					Picker:Update()
				end)
				Ui.AlphaGradient = New("UIGradient", { Parent = Ui.Alpha })
			end
			-- Hex and RGB fields
			local Fields = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 28), LayoutOrder = 4, Parent = Frame })
			List(Fields, 8, "X", { HorizontalFlex = Enum.UIFlexAlignment.Fill })
			local function Field(Order, Parse)
				local Input = New("TextBox", {
					BackgroundColor3 = "MainColor", Size = Scale(0, 1), TextSize = 13, LayoutOrder = Order,
					TextXAlignment = Enum.TextXAlignment.Center, Parent = Fields,
				})
				Corner(Input, 0.4)
				Stroke(Input)
				Input.FocusLost:Connect(function()
					local Success, NewColor = pcall(Parse, Input.Text)
					if Success and typeof(NewColor) == "Color3" then
						Picker:SetValueRGB(NewColor, Picker.Transparency)
					else
						Picker:Display()
					end
				end)
				return Input
			end
			Ui.HexBox = Field(1, function(Text)
				return Color3.fromHex(string.match(Text, "%x+"))
			end)
			Ui.RgbBox = Field(2, function(Text)
				local R, G, B = string.match(Text, "(%d+)%D+(%d+)%D+(%d+)")
				return Color(math.min(tonumber(R), 255), math.min(tonumber(G), 255), math.min(tonumber(B), 255))
			end)
			-- Copy, paste and rainbow
			local Actions = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 5, Parent = Frame })
			List(Actions, 6, "X", { HorizontalFlex = Enum.UIFlexAlignment.Fill })
			local function Action(Text, Func)
				local Button = New("TextButton", { BackgroundColor3 = "MainColor", Size = Scale(0, 1), TextSize = 12, Text = Text, Parent = Actions })
				Corner(Button, 0.4)
				Hover(Button, "MainColor", "HoverColor")
				Button.MouseButton1Click:Connect(Func)
				return Button
			end
			Action("Copy", function()
				Library.CopiedColor = { Picker.Value, Picker.Transparency }
				if setclipboard then
					pcall(setclipboard, "#" .. Picker.Value:ToHex())
				end
			end)
			Action("Paste", function()
				if Library.CopiedColor then
					Picker:SetValueRGB(Library.CopiedColor[1], Library.CopiedColor[2])
				end
			end)
			Ui.Rainbow = Action("Rainbow", function()
				Picker:SetRainbow(not Picker.Rainbow)
			end)
			Picker:Display()
		end,
	})
	Picker.Menu, Picker.ColorMenu, Picker.ContextMenu = Menu, Menu, Menu

	function Picker:SetHSVFromRGB(NewColor)
		local H, S, V = NewColor:ToHSV()
		Picker.Hue, Picker.Sat, Picker.Vib = (S == 0 or V == 0) and Picker.Hue or H, S, V
	end

	function Picker:Display()
		if Library.Unloaded then
			return
		end
		Picker.Value = Color3.fromHSV(Picker.Hue, Picker.Sat, Picker.Vib)
		Swatch.BackgroundColor3 = Picker.Value
		Swatch.BackgroundTransparency = math.min(Picker.Transparency, 0.9)
		if Ui and Ui.RgbBox and (Menu.Active or Ui.HexBox.Text == "") then
			Ui.Map.BackgroundColor3 = Color3.fromHSV(Picker.Hue, 1, 1)
			Ui.Dot.Position = Scale(Picker.Sat, 1 - Picker.Vib)
			Ui.HueKnob.Position = Scale(Picker.Hue, 0.5)
			Ui.HexBox.Text = "#" .. Picker.Value:ToHex()
			Ui.RgbBox.Text = string.format("%d, %d, %d", math.round(Picker.Value.R * 255), math.round(Picker.Value.G * 255), math.round(Picker.Value.B * 255))
			if Ui.Alpha then
				Ui.AlphaKnob.Position = Scale(Picker.Transparency, 0.5)
				Ui.AlphaGradient.Color = ColorSequence.new(Picker.Value, Scheme.MainColor)
			end
			if Ui.Rainbow then
				Apply(Ui.Rainbow, { TextColor3 = Picker.Rainbow and "AccentColor" or "FontColor" })
			end
		end
	end

	function Picker:RunChanged()
		if not ParentObj.Disabled then
			Library:SafeCallback(Picker.Callback, Picker.Value, Picker.Transparency)
			Library:SafeCallback(Picker.Changed, Picker.Value, Picker.Transparency)
		end
	end
	function Picker:Update()
		Picker:Display()
		Swatch.Active = not ParentObj.Disabled
		if ParentObj.Disabled then
			Menu:Close()
		end
		Picker:RunChanged()
	end
	function Picker:OnChanged(Func)
		Picker.Changed = Func
	end
	function Picker:SetValueRGB(NewColor, Transparency)
		Picker.Transparency = Info.Transparency and Transparency or 0
		Picker:SetHSVFromRGB(NewColor)
		Picker:Update()
	end
	function Picker:SetValue(HSV, Transparency)
		Picker:SetValueRGB(typeof(HSV) == "Color3" and HSV or Color3.fromHSV(HSV[1], HSV[2], HSV[3]), Transparency)
	end
	function Picker:SetRainbow(Enabled)
		Picker.Rainbow = Enabled == true
		RainbowPickers[Picker] = Picker.Rainbow or nil
		Picker:Display()
	end
	function Picker:Destroy()
		RainbowPickers[Picker] = nil
		RemoveFrom(ParentObj.Addons, Picker)
		DestroyObject(Picker, Options)
	end

	Swatch.MouseButton1Click:Connect(function()
		if not ParentObj.Disabled then
			Menu:Toggle()
			Picker:Display()
		end
	end)
	table.insert(ParentObj.Addons, Picker)
	Picker.Default = Picker.Value
	Options[Idx] = Picker
	Picker:Display()
	return self
end

local BaseGroupbox = {}
BaseGroupbox.__index = BaseGroupbox

-- A gear that opens a small panel with its own elements.
function Addons:AddSettings(Info)
	if self.Destroyed then
		return nil
	end
	if self.Settings and not self.Settings.Destroyed then
		return self.Settings
	end
	local ParentObj = self
	local Settings = setmetatable({
		Connections = {}, Destroyed = false, Elements = {}, DependencyBoxes = {}, Width = Info and Info.Width or 250,
		Type = "Settings", Parent = ParentObj, Tab = ParentObj.Parent and ParentObj.Parent.Tab,
	}, BaseGroupbox)
	local Gear = New("ImageButton", { Size = Offset(17, 17), ImageColor3 = "SubColor", LayoutOrder = 60, Parent = ParentObj.AddonHolder })
	UseIcon(Gear, "settings")
	local Menu = CreatePopup(Gear, {
		Size = Offset(Settings.Width, 0), AlignRight = true, Eager = true,
		Build = function(Frame)
			Pad(Frame, 12)
			List(Frame, 8)
			Settings.Container = Frame
		end,
		ActiveCallback = function(Active)
			Tween(Gear, { ImageColor3 = Active and "AccentColor" or "SubColor" })
		end,
	})
	Settings.Menu, Settings.Gear, Settings.Holder = Menu, Gear, Gear
	Gear.MouseButton1Click:Connect(function()
		if not ParentObj.Disabled then
			Menu:Toggle()
		end
	end)
	function Settings:Resize() end
	function Settings:SetWidth(Width)
		Settings.Width = Width or 250
		Menu:SetSize(Offset(Settings.Width, 0))
	end
	function Settings:Open()
		Menu:Open()
	end
	function Settings:Close()
		Menu:Close()
	end
	function Settings:Toggle()
		Menu:Toggle()
	end
	function Settings:Update()
		Gear.ImageTransparency = ParentObj.Disabled and 0.6 or 0
		if ParentObj.Disabled then
			Menu:Close()
		end
	end
	function Settings:Destroy()
		RemoveFrom(ParentObj.Addons, Settings)
		for Index = #Settings.Elements, 1, -1 do
			Settings.Elements[Index]:Destroy()
		end
		DestroyObject(Settings)
		ParentObj.Settings = nil
	end
	ParentObj.Settings = Settings
	table.insert(ParentObj.Addons, Settings)
	return Settings
end

--// 8. Elements \\--------------------------------------------------------------------------

-- Elements can be made the Obsidian way, Box:AddToggle("Flag", { Text = ... }), or with one
-- table, Box:AddToggle({ Flag = "Flag", Title = ... }).
local AutoIndex = 0
local function ReadArgs(Idx, Info)
	if type(Idx) == "table" and Info == nil then
		Info = Idx
		Idx = Info.Flag or Info.Idx
	end
	Info = Info or {}
	if Idx == nil then
		AutoIndex += 1
		Idx = "Element" .. AutoIndex
	end
	if Info.Text == nil then
		Info.Text = Info.Title or Info.Name
	end
	Info.Tooltip = Info.Tooltip or Info.Description
	return Idx, Info
end

local Element = setmetatable({}, Addons)
Element.__index = Element

function Element:OnChanged(Func)
	self.Changed = Func
end
function Element:RunChanged()
	if not self.Disabled then
		Library:SafeCallback(self.Callback, self.Value)
		Library:SafeCallback(self.Changed, self.Value)
	end
end
function Element:SetVisible(Visible)
	self.Visible = Visible
	self.Holder.Visible = Visible
end
function Element:SetText(Text)
	self.Text = Text
	if self.TextLabel then
		self.TextLabel.Text, self.TextLabel.Visible = Text or "", Text ~= nil
	end
	if self.Display then
		self:Display()
	end
end
function Element:SetDisabled(Disabled)
	self.Disabled = Disabled
	if self.TooltipTable then
		self.TooltipTable.Disabled = Disabled
	end
	if self.Menu then
		self.Menu:Close()
	end
	self:UpdateColors()
	Library:UpdateAddons(self)
	Library:UpdateDependencyBoxes()
end
function Element:UpdateColors()
	if self.TextLabel then
		self.TextLabel.TextTransparency = self.Disabled and 0.55 or 0
	end
end
function Element:Set(Value)
	self:SetValue(Value)
end
function Element:Get()
	return self.Value
end
function Element:Destroy()
	DestroyObject(self, self.Store)
end

local function CreateElement(Group, Type, Idx, Info, Store)
	local Object = setmetatable({
		Connections = {}, Destroyed = false, Text = Info.Text, Type = Type, Idx = Idx, Store = Store, Parent = Group, Addons = {},
		Tooltip = Info.Tooltip, DisabledTooltip = Info.DisabledTooltip, TooltipTable = nil,
		Callback = Info.Callback or Noop, Changed = Info.Changed or Noop,
		Disabled = Info.Disabled == true, Visible = Info.Visible ~= false, Risky = Info.Risky == true,
	}, Element)
	return Object
end

local function FinishElement(Object, HoverTarget)
	if type(Object.Tooltip) == "string" or type(Object.DisabledTooltip) == "string" then
		Object.TooltipTable = Library:AddTooltip(Object.Tooltip, Object.DisabledTooltip, HoverTarget or Object.Holder)
		Object.TooltipTable.Disabled = Object.Disabled
	end
	Object.Holder.Visible = Object.Visible
	Object:UpdateColors()
	table.insert(Object.Parent.Elements, Object)
	if Object.Store and Object.Idx ~= nil then
		Object.Store[Object.Idx] = Object
	end
	return Object
end

-- Row with a label on the left and room for addons on the right.
local function CreateRow(Object, ClassName, Height)
	local Holder = New(ClassName, { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, Height), Parent = Object.Parent.Container })
	List(Holder, 8, "X")
	local Label = New("TextLabel", {
		Size = Scale(0, 1), Text = Object.Text or "", TextTruncate = Enum.TextTruncate.AtEnd,
		TextColor3 = Object.Risky and "RedColor" or "FontColor", Visible = Object.Text ~= nil, Parent = Holder,
	})
	Flex(Label)
	local Right = New("Frame", {
		BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1), LayoutOrder = 1, Parent = Holder,
	})
	List(Right, 7, "X", { HorizontalAlignment = Enum.HorizontalAlignment.Right })
	Object.Holder, Object.TextLabel, Object.Label, Object.AddonHolder = Holder, Label, Label, Right
	Object.Container = Object.Parent.Container
	return Holder, Right
end

local function CreateToggle(Group, Idx, Info, IsCheckbox)
	Idx, Info = ReadArgs(Idx, Info)
	local Toggle = CreateElement(Group, "Toggle", Idx, Info, Toggles)
	Toggle.Text, Toggle.Value = Info.Text or "Toggle", Info.Default == true
	local Holder, Right = CreateRow(Toggle, "TextButton", 26)

	local Track = New("Frame", {
		Size = IsCheckbox and Offset(20, 20) or Offset(36, 20), BackgroundColor3 = "TrackColor", LayoutOrder = 100, Parent = Right,
	})
	local Mark
	if IsCheckbox then
		Corner(Track, 0.45)
		Mark = IconLabel("check", 14, "OnAccent", { AnchorPoint = V2(0.5, 0.5), Position = Scale(0.5, 0.5), Parent = Track })
	else
		Corner(Track, 0, UDim.new(1, 0))
		Mark = New("Frame", { AnchorPoint = V2(0, 0.5), Size = Offset(14, 14), BackgroundColor3 = "SubColor", Parent = Track })
		Corner(Mark, 0, UDim.new(1, 0))
	end

	function Toggle:Display(Instant)
		if Library.Unloaded then
			return
		end
		local On = Toggle.Value
		local Set = Instant and Apply or Tween
		Set(Track, { BackgroundColor3 = On and "AccentColor" or "TrackColor", BackgroundTransparency = Toggle.Disabled and 0.6 or 0 })
		if IsCheckbox then
			Set(Mark, { ImageTransparency = On and 0 or 1 })
		else
			Set(Mark, {
				Position = On and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
				BackgroundColor3 = On and "OnAccent" or "SubColor",
			})
		end
	end
	function Toggle:UpdateColors()
		Element.UpdateColors(Toggle)
		Toggle:Display(true)
	end
	function Toggle:SetValue(Value)
		Toggle.Value = Value
		Toggle:Display()
		for _, Addon in Toggle.Addons do
			if Addon.Type == "KeyPicker" and Addon.SyncToggleState then
				Addon.Toggled = Value
				Addon:Update()
			end
		end
		if not Toggle.Disabled then
			Library:UpdateDependencyBoxes()
		end
		if not Toggle.AnyKeyPickerPicking then
			Toggle:RunChanged()
		end
	end
	Holder.MouseButton1Click:Connect(function()
		if not Toggle.Disabled then
			Toggle:SetValue(not Toggle.Value)
		end
	end)
	Toggle.Default = Toggle.Value
	return FinishElement(Toggle)
end

function BaseGroupbox:AddToggle(Idx, Info)
	if self.Destroyed then
		return nil
	end
	return CreateToggle(self, Idx, Info, Library.ForceCheckbox)
end

function BaseGroupbox:AddCheckbox(Idx, Info)
	if self.Destroyed then
		return nil
	end
	return CreateToggle(self, Idx, Info, true)
end

function BaseGroupbox:AddLabel(...)
	if self.Destroyed then
		return nil
	end
	local First, Second, Third = ...
	local Info
	if type(First) == "table" or type(Second) == "table" then
		Info = table.clone(type(First) == "table" and First or Second)
		Info.Idx = type(Second) == "table" and First or Info.Idx
		Info.Text = Info.Text or Info.Title or ""
	else
		Info = { Text = First or "", DoesWrap = Second == true, Idx = Third }
	end
	local Label = CreateElement(self, "Label", Info.Idx, Info, Info.Idx and Labels or nil)
	Label.DoesWrap = Info.DoesWrap == true
	local Holder, Right = CreateRow(Label, "Frame", Label.DoesWrap and 0 or 22)
	local Text = Label.TextLabel
	Text.TextSize = Info.Size or 14
	if self.IsKeyTab then
		Text.TextXAlignment = Enum.TextXAlignment.Center
	end
	if Label.DoesWrap then
		Holder.AutomaticSize, Text.AutomaticSize, Text.Size = Enum.AutomaticSize.Y, Enum.AutomaticSize.Y, UDim2.new()
		Apply(Text, { TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextColor3 = "SubColor" })
		Right.Visible = false
	end
	function Label:Display() end
	if not Info.Idx then
		table.insert(Labels, Label)
	end
	return FinishElement(Label)
end

function BaseGroupbox:AddParagraph(Title, Content)
	if type(Title) == "table" then
		Title, Content = Title.Title or Title.Text, Title.Content or Title.Description
	end
	return self:AddLabel(string.format("<b>%s</b>\n%s", Title or "", Content or ""), true)
end

function BaseGroupbox:AddTitle(Text)
	return self:AddLabel("<b>" .. tostring(Text) .. "</b>")
end

function BaseGroupbox:AddDivider(Info)
	if self.Destroyed then
		return nil
	end
	Info = type(Info) == "table" and Info or { Text = Info }
	local Divider = CreateElement(self, "Divider", nil, { Text = Info.Text })
	Divider.MarginTop, Divider.MarginBottom = Info.MarginTop or Info.Margin or 0, Info.MarginBottom or Info.Margin or 0
	local Holder = New("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, (Info.Text and 16 or 5) + Divider.MarginTop + Divider.MarginBottom),
		Parent = self.Container,
	})
	Pad(Holder, 0, Divider.MarginTop, 0, Divider.MarginBottom)
	List(Holder, 8, "X")
	if Info.Text then
		New("TextLabel", {
			AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1), TextSize = 12, TextColor3 = "FaintColor", Text = Info.Text, Parent = Holder,
		})
	end
	Flex(New("Frame", { BackgroundColor3 = "OutlineColor", Size = Offset(0, 1), LayoutOrder = 1, Parent = Holder }))
	Divider.Holder = Holder
	return FinishElement(Divider)
end

local function CreateButton(Group, Args, MainButton)
	local First, Second, Third = table.unpack(Args, 1, 3)
	local Info
	if type(First) == "table" or type(Second) == "table" then
		Info = table.clone(type(First) == "table" and First or Second)
		Info.Idx = type(Second) == "table" and First or Info.Idx
	else
		Info = { Text = First, Func = Second, Idx = Third }
	end
	Info.Text = Info.Text or Info.Title or Info.Name or ""
	Info.Tooltip = Info.Tooltip or Info.Description

	local Button = CreateElement(Group, MainButton and "SubButton" or "Button", Info.Idx, Info, Info.Idx and Buttons or nil)
	Button.Func = Info.Func or Info.Callback or Noop
	Button.DoubleClick, Button.Icon = Info.DoubleClick, Info.Icon or Info.IconName
	Button.Locked = false

	local Row = MainButton and MainButton.Row or New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32), Parent = Group.Container })
	if not MainButton then
		List(Row, 8, "X", { HorizontalFlex = Enum.UIFlexAlignment.Fill })
	end
	Button.Row = Row
	local Base = New("TextButton", { BackgroundColor3 = "ButtonColor", Size = Scale(0, 1), LayoutOrder = MainButton and 1 or 0, Parent = Row })
	Corner(Base, 0.55)
	Button.Stroke = Stroke(Base)
	Hover(Base, "ButtonColor", "ButtonHover")
	Glow(Base, "DarkColor", 2, 0, true)
	Glow(Base, "DarkColor", 12, 0.5)
	Glow(Base, "AccentColor", 14, 0.6)

	local Content = New("Frame", { BackgroundTransparency = 1, Size = Scale(1, 1), Parent = Base })
	Pad(Content, 10, 0)
	List(Content, 7, "X", { HorizontalAlignment = Enum.HorizontalAlignment.Center })
	Button.IconImage = IconLabel(Button.Icon, 15, Button.Risky and "ButtonRisk" or "ButtonIcon", { Visible = Button.Icon ~= nil, Parent = Content })
	Button.Label = New("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1), Text = Button.Text, Visible = Button.Text ~= "",
		TextColor3 = Button.Risky and "ButtonRisk" or "ButtonText", LayoutOrder = 1, Parent = Content,
	})
	Button.AddonHolder = New("Frame", {
		AnchorPoint = V2(1, 0), Position = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1),
		BackgroundTransparency = 1, Parent = Base,
	})
	List(Button.AddonHolder, 6, "X")
	Button.Base, Button.TextLabel = Base, Button.Label
	Button.Holder = MainButton and Base or Row

	function Button:UpdateColors()
		local Faded = Button.Disabled and 0.6 or 0
		Button.Label.TextTransparency, Button.IconImage.ImageTransparency = Faded, Faded
		Base.BackgroundTransparency = Button.Disabled and 0.5 or 0
	end
	function Button:SetText(Text)
		Button.Text = Text
		Button.Label.Text, Button.Label.Visible = Text, Text ~= ""
	end
	function Button:SetIcon(Icon)
		Button.Icon = Icon
		UseIcon(Button.IconImage, Icon)
		Button.IconImage.Visible = Icon ~= nil and Icon ~= ""
	end
	function Button:SetVisible(Visible)
		Button.Visible, Base.Visible = Visible, Visible
		local Other = Button.SubButton or MainButton
		Row.Visible = Visible or (Other ~= nil and Other.Visible)
	end
	if not MainButton then
		function Button:AddButton(...)
			Button.SubButton = CreateButton(Group, { ... }, Button)
			return Button.SubButton
		end
	end

	Base.MouseButton1Click:Connect(function()
		if Button.Disabled then
			return
		end
		if Button.DoubleClick and not Button.Locked then
			-- First click asks, second click runs.
			Button.Locked = true
			Button.Label.Text = "Are you sure?"
			Apply(Button.Label, { TextColor3 = "ButtonIcon" })
			task.delay(1.5, function()
				if Button.Locked and not Button.Destroyed then
					Button.Locked = false
					Button.Label.Text = Button.Text
					Apply(Button.Label, { TextColor3 = Button.Risky and "ButtonRisk" or "ButtonText" })
				end
			end)
			return
		elseif Button.DoubleClick then
			Button.Locked = false
			Button.Label.Text = Button.Text
			Apply(Button.Label, { TextColor3 = Button.Risky and "ButtonRisk" or "ButtonText" })
		end
		Library:SafeCallback(Button.Func)
	end)
	if not Info.Idx then
		table.insert(Buttons, Button)
	end
	FinishElement(Button, Base)
	Button:SetVisible(Button.Visible)
	return Button
end

function BaseGroupbox:AddButton(...)
	if self.Destroyed then
		return nil
	end
	return CreateButton(self, { ... })
end

-- Label on top, field below: used by inputs and dropdowns.
local function CreateField(Object, FieldClass)
	local Holder = Box(Object.Parent.Container)
	List(Holder, 6)
	local Label = New("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16), Text = Object.Text or "", Visible = Object.Text ~= nil,
		TextTruncate = Enum.TextTruncate.AtEnd, Parent = Holder,
	})
	local Field = New(FieldClass, { BackgroundColor3 = "MainColor", BackgroundTransparency = FieldAlpha, Size = UDim2.new(1, 0, 0, 32), LayoutOrder = 1, Parent = Holder })
	Corner(Field, 0.55)
	local Line = Stroke(Field)
	Glow(Field, "WhiteColor", 2, 0.7, true)
	Glow(Field, "DarkColor", 5, 0.5)
	local Right = New("Frame", {
		AnchorPoint = V2(1, 0), Position = UDim2.new(1, -8, 0, 0), AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1),
		BackgroundTransparency = 1, Parent = Field,
	})
	List(Right, 6, "X", { HorizontalAlignment = Enum.HorizontalAlignment.Right })
	Object.Holder, Object.TextLabel, Object.Label, Object.Container, Object.AddonHolder = Holder, Label, Label, Field, Right
	return Field, Line, Right
end

function BaseGroupbox:AddInput(Idx, Info)
	if self.Destroyed then
		return nil
	end
	Idx, Info = ReadArgs(Idx, Info)
	Info = Library:Validate(Info, { Text = "Input", Default = "", ClearTextOnFocus = true, Placeholder = "", EmptyReset = "---" })
	local Input = CreateElement(self, "Input", Idx, Info, Options)
	Input.Value, Input.Finished, Input.Numeric = tostring(Info.Default), Info.Finished == true, Info.Numeric == true
	Input.ClearTextOnFocus, Input.ClearTextOnBlur = Info.ClearTextOnFocus, Info.ClearTextOnBlur == true
	Input.Placeholder, Input.AllowEmpty, Input.EmptyReset = Info.Placeholder, Info.AllowEmpty ~= false, Info.EmptyReset
	Input.VerifyValue = Info.VerifyValue

	local Field, Line = CreateField(Input, "Frame")
	local TextBox = New("TextBox", {
		BackgroundTransparency = 1, Position = Offset(11, 0), Size = UDim2.new(1, -22, 1, 0), Text = Input.Value, ClipsDescendants = true,
		PlaceholderText = Info.Placeholder, ClearTextOnFocus = Input.ClearTextOnFocus and not Input.Disabled,
		TextEditable = not Input.Disabled, Parent = Field,
	})
	Input.TextBox = TextBox

	function Input:UpdateColors()
		Element.UpdateColors(Input)
		TextBox.TextTransparency, TextBox.TextEditable = Input.Disabled and 0.6 or 0, not Input.Disabled
		TextBox.ClearTextOnFocus = Input.ClearTextOnFocus and not Input.Disabled
	end
	function Input:SetValue(Text)
		Text = tostring(Text)
		if not Input.AllowEmpty and string.match(Text, "^%s*$") then
			Text = Input.EmptyReset
		end
		if Info.MaxLength and #Text > Info.MaxLength then
			Text = string.sub(Text, 1, Info.MaxLength)
		end
		if Input.Numeric and #Text > 0 and not tonumber(Text) then
			Text = Input.Value
		end
		if type(Input.VerifyValue) == "function" and Text ~= Input.EmptyReset and Input.VerifyValue(Text) ~= true then
			Text = Input.EmptyReset
		end
		Input.Value, TextBox.Text = Text, Text
		Input:RunChanged()
	end

	if Input.Finished then
		TextBox.FocusLost:Connect(function(Enter)
			if Enter then
				Input:SetValue(TextBox.Text)
			elseif Input.ClearTextOnBlur then
				TextBox.Text = Input.Value
			end
		end)
	else
		TextBox:GetPropertyChangedSignal("Text"):Connect(function()
			local Text = TextBox.Text
			-- Let "-" and "1." be typed on the way to a number.
			if Text ~= Input.Value and not (Input.Numeric and not tonumber(Text) and string.match(Text, "^%-?%d*%.?%d*$")) then
				Input:SetValue(Text)
			end
		end)
		TextBox.FocusLost:Connect(function()
			TextBox.Text = Input.Value
		end)
	end
	TextBox.Focused:Connect(function()
		Tween(Line, { Color = "AccentColor" })
	end)
	TextBox.FocusLost:Connect(function()
		Tween(Line, { Color = "OutlineColor" })
	end)
	Input.Default = Input.Value
	return FinishElement(Input, Field)
end
BaseGroupbox.AddTextbox = BaseGroupbox.AddInput

function BaseGroupbox:AddSlider(Idx, Info)
	if self.Destroyed then
		return nil
	end
	Idx, Info = ReadArgs(Idx, Info)
	if Info.Increment and Info.Rounding == nil then
		Info.Rounding = #(string.match(tostring(Info.Increment), "%.(%d+)") or "")
	end
	Info = Library:Validate(Info, { Text = "Slider", Min = 0, Max = 100, Rounding = 0, Prefix = "", Suffix = "", AllowRightClickInput = true })
	local Slider = CreateElement(self, "Slider", Idx, Info, Options)
	for _, Key in { "Min", "Max", "Prefix", "Suffix", "Compact", "Rounding", "HideMax", "AllowRightClickInput" } do
		Slider[Key] = Info[Key]
	end
	Slider.Value = tonumber(Info.Default) or Info.Min

	local Holder = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 38), Parent = self.Container })
	local Label = New("TextLabel", {
		Size = UDim2.new(1, -90, 0, 20), Text = Slider.Text, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Holder,
	})
	local ValueBox = New("TextBox", {
		AnchorPoint = V2(1, 0), Position = Scale(1, 0), Size = Offset(0, 20), AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1, TextSize = 13, TextColor3 = "SubColor", TextXAlignment = Enum.TextXAlignment.Right,
		TextEditable = Info.AllowRightClickInput, Parent = Holder,
	})
	local Hit = New("TextButton", { BackgroundTransparency = 1, Position = Offset(0, 20), Size = UDim2.new(1, 0, 0, 18), Parent = Holder })
	local Track = New("Frame", {
		AnchorPoint = V2(0, 0.5), Position = Scale(0, 0.5), Size = UDim2.new(1, 0, 0, 6), BackgroundColor3 = "TrackColor", Parent = Hit,
	})
	Corner(Track, 0, UDim.new(1, 0))
	local Fill = New("Frame", { BackgroundColor3 = "AccentColor", Size = Scale(0, 1), Parent = Track })
	Corner(Fill, 0, UDim.new(1, 0))
	local Knob = New("Frame", { AnchorPoint = V2(0.5, 0.5), Size = Offset(14, 14), BackgroundColor3 = "WhiteColor", Parent = Track })
	Corner(Knob, 0, UDim.new(1, 0))
	Stroke(Knob, "AccentColor", 0.3)
	Slider.Holder, Slider.TextLabel, Slider.Label, Slider.Container = Holder, Label, Label, Hit
	local Typing = false

	function Slider:UpdateColors()
		Element.UpdateColors(Slider)
		ValueBox.TextTransparency = Slider.Disabled and 0.6 or 0
		ValueBox.TextEditable = Info.AllowRightClickInput and not Slider.Disabled
		Apply(Fill, { BackgroundColor3 = Slider.Disabled and "OutlineColor" or "AccentColor" })
		Knob.BackgroundTransparency = Slider.Disabled and 0.6 or 0
	end
	function Slider:Display()
		if Library.Unloaded then
			return
		end
		local Text = Info.FormatDisplayValue and Info.FormatDisplayValue(Slider, Slider.Value)
		if not Text then
			Text = Slider.Prefix .. tostring(Slider.Value) .. Slider.Suffix
			if not (Slider.HideMax or Slider.Compact) then
				Text ..= "/" .. Slider.Prefix .. tostring(Slider.Max) .. Slider.Suffix
			end
		end
		if not Typing then
			ValueBox.Text = tostring(Text)
		end
		local Range = Slider.Max - Slider.Min
		local X = Range == 0 and 0 or math.clamp((Slider.Value - Slider.Min) / Range, 0, 1)
		Fill.Size, Knob.Position = Scale(X, 1), Scale(X, 0.5)
	end
	function Slider:SetValue(Value)
		local Number = tonumber(Value)
		if not Number or Number == Slider.Value then
			return
		end
		Slider.Value = math.clamp(Number, Slider.Min, Slider.Max)
		Slider:Display()
		Slider:RunChanged()
	end
	function Slider:SetMax(Value)
		assert(Value > Slider.Min, "Max value cannot be less than the current min value.")
		Slider:SetValue(math.clamp(Slider.Value, Slider.Min, Value))
		Slider.Max = Value
		Slider:Display()
	end
	function Slider:SetMin(Value)
		assert(Value < Slider.Max, "Min value cannot be greater than the current max value.")
		Slider:SetValue(math.clamp(Slider.Value, Value, Slider.Max))
		Slider.Min = Value
		Slider:Display()
	end
	function Slider:SetPrefix(Prefix)
		Slider.Prefix = Prefix
		Slider:Display()
	end
	function Slider:SetSuffix(Suffix)
		Slider.Suffix = Suffix
		Slider:Display()
	end
	local function Round(Value)
		if Info.Increment then
			Value = Slider.Min + math.round((Value - Slider.Min) / Info.Increment) * Info.Increment
		end
		return tonumber(string.format("%." .. Slider.Rounding .. "f", Value))
	end
	Hit.InputBegan:Connect(function(Input)
		if Slider.Disabled then
			return
		elseif Input.UserInputType == Enum.UserInputType.MouseButton2 and Info.AllowRightClickInput then
			ValueBox:CaptureFocus()
		elseif IsClick(Input) then
			Tween(Knob, { Size = Offset(17, 17) })
			TrackDrag(Input, function(Point)
				if not Slider.Disabled then
					local X = math.clamp((Point.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
					Slider:SetValue(Round(Slider.Min + (Slider.Max - Slider.Min) * X))
				end
			end, function()
				Tween(Knob, { Size = Offset(14, 14) })
			end)
		end
	end)
	ValueBox.Focused:Connect(function()
		Typing = true
		ValueBox.Text = tostring(Slider.Value)
	end)
	ValueBox.FocusLost:Connect(function()
		Typing = false
		local Number = tonumber(ValueBox.Text)
		if Number then
			Slider:SetValue(Round(Number))
		end
		Slider:Display()
	end)
	Slider.Default = Slider.Value
	Slider:Display()
	return FinishElement(Slider)
end

function Library:DropdownDivider(Title)
	return { DropdownDivider = true, Title = Title }
end

local function IsDivider(Value)
	return type(Value) == "table" and Value.DropdownDivider == true
end

local function IsArray(Table)
	local Count = 0
	for _ in Table do
		Count += 1
	end
	return Count == #Table
end

local function ListPlayers(ExcludeLocal)
	local Result = Players:GetPlayers()
	if ExcludeLocal then
		RemoveFrom(Result, LocalPlayer)
	end
	table.sort(Result, function(A, B)
		return string.lower(A.Name) < string.lower(B.Name)
	end)
	return Result
end

local function ListTeams()
	local Result = Teams:GetTeams()
	table.sort(Result, function(A, B)
		return string.lower(A.Name) < string.lower(B.Name)
	end)
	return Result
end

local ROW = 28 -- height of a dropdown entry

function BaseGroupbox:AddDropdown(Idx, Info)
	if self.Destroyed then
		return nil
	end
	Idx, Info = ReadArgs(Idx, Info)
	Info = Library:Validate(Info, { Values = {}, DisabledValues = {}, ValueImages = {}, Multi = false, MaxVisibleDropdownItems = 8 })
	if Info.SpecialType == "Player" then
		Info.Values, Info.AllowNull = ListPlayers(Info.ExcludeLocalPlayer), true
	elseif Info.SpecialType == "Team" then
		Info.Values, Info.AllowNull = ListTeams(), true
	end

	local Dropdown = CreateElement(self, "Dropdown", Idx, Info, Options)
	for _, Key in { "Values", "DisabledValues", "ValueImages", "FormatValue", "FormatDisplayValue", "FormatListValue", "Multi",
		"SpecialType", "ExcludeLocalPlayer", "EnablePlayerImages" } do
		Dropdown[Key] = Info[Key]
	end
	Dropdown.DragSelect, Dropdown.KeepDisabledValuePosition = Info.DragSelect == true, Info.KeepDisabledValuePosition == true
	if Info.Multi then
		Dropdown.Value = {}
	end

	local Field, Line, Right = CreateField(Dropdown, "TextButton")
	local Shown = New("TextLabel", {
		Position = Offset(11, 0), Size = UDim2.new(1, -40, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = Field,
	})
	local Chevron = TurningIcon("chevron-down", 15, "SubColor", { LayoutOrder = 100, Parent = Right })
	Hover(Field, "MainColor", "HoverColor")

	local Entries, Rows = {}, {}
	local ListFrame, SearchBox

	local function ImageFor(Key, Label)
		if Dropdown.EnablePlayerImages and typeof(Key) == "Instance" and Key:IsA("Player") then
			return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48", Key.UserId)
		end
		return Dropdown.ValueImages and (Dropdown.ValueImages[Key] or Dropdown.ValueImages[Label])
	end

	local function RebuildEntries()
		table.clear(Entries)
		local Array, Last = IsArray(Dropdown.Values), {}
		local Query = SearchBox and string.lower(SearchBox.Text) or ""
		for Index, Raw in Dropdown.Values do
			if IsDivider(Raw) then
				if Query == "" then
					table.insert(Entries, { Divider = true, Label = Raw.Title or "" })
				end
				continue
			end
			local Key = Array and Raw or Index
			local Format = Dropdown.FormatListValue or Dropdown.FormatValue
			local Entry = {
				Key = Key, Label = tostring(Format and Format(Raw) or Raw), Image = ImageFor(Key, Raw),
				Disabled = table.find(Dropdown.DisabledValues, Key) ~= nil or table.find(Dropdown.DisabledValues, Raw) ~= nil,
			}
			if Query == "" or string.find(string.lower(Entry.Label), Query, 1, true) then
				table.insert(Entry.Disabled and not Dropdown.KeepDisabledValuePosition and Last or Entries, Entry)
			end
		end
		if not Array then
			table.sort(Entries, function(A, B)
				return A.Label < B.Label
			end)
		end
		table.move(Last, 1, #Last, #Entries + 1, Entries)
	end

	local function IsSelected(Key)
		if Info.Multi then
			return Dropdown.Value[Key] == true
		end
		return Dropdown.Value == Key
	end

	-- Only the rows you can see exist, so lists with thousands of values stay fast.
	local function RefreshRows()
		if not ListFrame then
			return
		end
		local First = math.floor(ListFrame.CanvasPosition.Y / Library.DPIScale / ROW)
		for Index, Row in Rows do
			local Position = First + Index
			local Entry = Entries[Position]
			Row.Entry = Entry
			Row.Button.Visible = Entry ~= nil
			if Entry then
				local Selected = not Entry.Divider and IsSelected(Entry.Key)
				Row.Button.Position = Offset(0, (Position - 1) * ROW)
				Row.Label.Text = Entry.Label
				Row.Label.Position = Offset(Entry.Image and 32 or 9, 0)
				Row.Label.TextTransparency = Entry.Disabled and 0.6 or 0
				Apply(Row.Label, { TextColor3 = Entry.Divider and "FaintColor" or Selected and "AccentColor" or "FontColor" })
				Apply(Row.Button, { BackgroundTransparency = Selected and 0 or 1, BackgroundColor3 = Selected and "SoftAccent" or "HoverColor" })
				Row.Check.Visible = Selected
				Row.Image.Visible = Entry.Image ~= nil
				if Entry.Image then
					UseIcon(Row.Image, Entry.Image)
				end
			end
		end
	end

	local function RefreshSize(Count)
		if ListFrame then
			Count = Count or #Entries
			ListFrame.Size = UDim2.new(1, 0, 0, math.clamp(Count, 1, Info.MaxVisibleDropdownItems) * ROW)
			ListFrame.CanvasSize = Offset(0, Count * ROW)
			for _, Row in Rows do -- leave room for the scroll bar only when there is one
				Row.Button.Size = UDim2.new(1, Count > Info.MaxVisibleDropdownItems and -6 or 0, 0, ROW - 2)
			end
		end
	end

	local Menu
	local function Choose(Entry)
		if not Entry or Entry.Divider or Entry.Disabled then
			return
		end
		local Selected = IsSelected(Entry.Key)
		if Info.Multi then
			local Count = Dropdown:GetActiveValues(true)
			if Selected and Count == 1 and not Info.AllowNull then
				return
			end
			Dropdown.Value[Entry.Key] = not Selected and true or nil
		else
			if Selected and not Info.AllowNull then
				Menu:Close()
				return
			end
			Dropdown.Value = not Selected and Entry.Key or nil
			Menu:Close()
		end
		Dropdown:Display()
		RefreshRows()
		Library:UpdateDependencyBoxes()
		Dropdown:RunChanged()
	end

	Menu = CreatePopup(Field, {
		Size = function()
			return Offset(math.max(Field.AbsoluteSize.X / Library.DPIScale, 140), 0)
		end,
		Build = function(Frame)
			Pad(Frame, 5)
			List(Frame, 5)
			if Info.Searchable then
				SearchBox = New("TextBox", {
					BackgroundColor3 = "MainColor", Size = UDim2.new(1, 0, 0, 28), PlaceholderText = "Search...", TextSize = 13, Parent = Frame,
				})
				Pad(SearchBox, 9, 0)
				Corner(SearchBox, 0.4)
				SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
					Dropdown:BuildDropdownList()
				end)
				SearchBox.FocusLost:Connect(function(Enter)
					if Enter and SearchBox.Text ~= "" then
						Choose(Entries[1])
					end
				end)
			end
			ListFrame = New("ScrollingFrame", { LayoutOrder = 1, Parent = Frame })
			for _ = 1, Info.MaxVisibleDropdownItems + 1 do
				local Row = {}
				Row.Button = New("TextButton", { Size = UDim2.new(1, -5, 0, ROW - 2), BackgroundTransparency = 1, Parent = ListFrame })
				Corner(Row.Button, 0.4)
				Row.Image = New("ImageLabel", { AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Size = Offset(18, 18), Parent = Row.Button })
				Row.Label = New("TextLabel", { Size = UDim2.new(1, -36, 1, 0), TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Row.Button })
				Row.Check = IconLabel("check", 13, "AccentColor", { AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Parent = Row.Button })
				Row.Button.MouseEnter:Connect(function()
					if Row.Entry and not Row.Entry.Divider and not Row.Entry.Disabled then
						Row.Button.BackgroundTransparency = 0
					end
				end)
				Row.Button.MouseLeave:Connect(function()
					if Row.Entry and not (not Row.Entry.Divider and IsSelected(Row.Entry.Key)) then
						Row.Button.BackgroundTransparency = 1
					end
				end)
				Row.Button.MouseButton1Click:Connect(function()
					Choose(Row.Entry)
				end)
				table.insert(Rows, Row)
			end
			ListFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(RefreshRows)
		end,
		OnOpen = function()
			if SearchBox then
				SearchBox.Text = ""
			end
			Dropdown:BuildDropdownList()
		end,
		ActiveCallback = function(Active)
			Tween(Chevron, { Rotation = Active and 180 or 0 })
			Tween(Line, { Color = Active and "AccentColor" or "OutlineColor" })
		end,
	})
	Dropdown.Menu = Menu

	function Dropdown:UpdateColors()
		Element.UpdateColors(Dropdown)
		Shown.TextTransparency = Dropdown.Disabled and 0.6 or 0
		Chevron.ImageTransparency = Dropdown.Disabled and 0.6 or 0
	end
	function Dropdown:Display()
		if Library.Unloaded then
			return
		end
		local Format = Dropdown.FormatDisplayValue or Dropdown.FormatValue
		local Array, Text = IsArray(Dropdown.Values), ""
		if Info.Multi then
			local Parts = {}
			for Index, Raw in Dropdown.Values do
				local Key = Array and Raw or Index
				if not IsDivider(Raw) and Dropdown.Value[Key] then
					table.insert(Parts, tostring(Format and Format(Raw) or Raw))
				end
			end
			if not Array then
				table.sort(Parts)
			end
			Text = table.concat(Parts, ", ")
		elseif Dropdown.Value ~= nil then
			local Value = Array and Dropdown.Value or Dropdown.Values[Dropdown.Value]
			Text = tostring(Value)
			Text = tostring(Format and Format(Text) or Text)
		end
		Shown.Text = Text == "" and "---" or Text
	end
	function Dropdown:GetActiveValues(ReturnCount)
		local Result = {}
		if Info.Multi then
			for Value in Dropdown.Value do
				table.insert(Result, Value)
			end
		elseif Dropdown.Value ~= nil then
			table.insert(Result, Dropdown.Value)
		end
		return ReturnCount == true and #Result or Result
	end
	function Dropdown:RefreshPool()
		RefreshRows()
	end
	function Dropdown:RecalculateListSize(Count)
		RefreshSize(Count)
	end
	function Dropdown:BuildDropdownList()
		if ListFrame then
			RebuildEntries()
			ListFrame.CanvasPosition = Vector2.zero
			RefreshSize()
			RefreshRows()
		end
	end

	local function Exists(Value)
		if Value == nil or IsDivider(Value) then
			return false
		elseif IsArray(Dropdown.Values) then
			return table.find(Dropdown.Values, Value) ~= nil
		end
		return Dropdown.Values[Value] ~= nil
	end
	function Dropdown:SetValue(Value)
		if Info.Multi then
			if type(Value) == "string" then
				Value = Value == "" and {} or { [Value] = true }
			end
			local Result = {}
			for Key, Active in Value or {} do
				if type(Active) ~= "boolean" then
					Result[Active] = true
				elseif Active and Exists(Key) then
					Result[Key] = true
				end
			end
			Dropdown.Value = Result
		elseif Exists(Value) then
			Dropdown.Value = Value
		elseif not Value then
			Dropdown.Value = nil
		end
		Dropdown:Display()
		RefreshRows()
		if not Dropdown.Disabled then
			Library:UpdateDependencyBoxes()
		end
		Dropdown:RunChanged()
	end
	function Dropdown:SetValues(Values)
		Dropdown.Values = Values or Dropdown.Values
		local Changed = false
		if Info.Multi then
			for Key in table.clone(Dropdown.Value) do
				if not Exists(Key) then
					Dropdown.Value[Key], Changed = nil, true
				end
			end
		elseif Dropdown.Value ~= nil and not Exists(Dropdown.Value) then
			Dropdown.Value, Changed = nil, true
		end
		Dropdown:BuildDropdownList()
		Dropdown:Display()
		if Changed then
			Library:UpdateDependencyBoxes()
			Dropdown:RunChanged()
		end
	end
	Dropdown.Refresh = Dropdown.SetValues
	function Dropdown:AddValues(Values)
		Values = type(Values) == "table" and Values or { Values }
		local Array = IsArray(Dropdown.Values)
		for Key, Value in Values do
			if Array then
				table.insert(Dropdown.Values, Value)
			else
				Dropdown.Values[IsArray(Values) and Value or Key] = Value
			end
		end
		Dropdown:BuildDropdownList()
	end
	function Dropdown:SetDisabledValues(Values)
		Dropdown.DisabledValues = Values
		Dropdown:BuildDropdownList()
	end
	function Dropdown:AddDisabledValues(Values)
		for _, Value in type(Values) == "table" and Values or { Values } do
			table.insert(Dropdown.DisabledValues, Value)
		end
		Dropdown:BuildDropdownList()
	end
	function Dropdown:SetValueImages(Images)
		Dropdown.ValueImages = Images
		Dropdown:BuildDropdownList()
	end
	function Dropdown:AddValueImages(Images)
		for Key, Image in Images do
			Dropdown.ValueImages[Key] = Image
		end
		Dropdown:BuildDropdownList()
	end
	function Dropdown:SetDragSelect(Value)
		Dropdown.DragSelect = Value == true and Info.Multi
	end

	Field.MouseButton1Click:Connect(function()
		if not Dropdown.Disabled then
			Menu:Toggle()
		end
	end)

	-- Defaults: a value, a list of values, or a number index.
	local DefaultValues = {}
	if type(Info.Default) == "table" then
		for _, Value in Info.Default do
			if Exists(Value) then
				table.insert(DefaultValues, Value)
			end
		end
	elseif type(Info.Default) == "number" and Dropdown.Values[Info.Default] ~= nil and not IsDivider(Dropdown.Values[Info.Default]) then
		table.insert(DefaultValues, Dropdown.Values[Info.Default])
	elseif Exists(Info.Default) then
		table.insert(DefaultValues, Info.Default)
	end
	for _, Value in DefaultValues do
		if Info.Multi then
			Dropdown.Value[Value] = true
		else
			Dropdown.Value = Value
			break
		end
	end
	Dropdown.Default, Dropdown.DefaultValues = DefaultValues, Dropdown.Values
	Dropdown:Display()
	return FinishElement(Dropdown, Field)
end

-- Kovarite extras: a standalone keybind and color row, and a progress bar.
function BaseGroupbox:AddKeyPicker(Idx, Info)
	Idx, Info = ReadArgs(Idx, Info)
	self:AddLabel(Info.Text or "Keybind"):AddKeyPicker(Idx, Info)
	return Options[Idx]
end
BaseGroupbox.AddKeybind = BaseGroupbox.AddKeyPicker

function BaseGroupbox:AddColorPicker(Idx, Info)
	Idx, Info = ReadArgs(Idx, Info)
	self:AddLabel(Info.Text or "Color"):AddColorPicker(Idx, Info)
	return Options[Idx]
end

function BaseGroupbox:AddProgress(Idx, Info)
	Idx, Info = ReadArgs(Idx, Info)
	local Progress = CreateElement(self, "Progress", Idx, Info, Options)
	Progress.Min, Progress.Max, Progress.Value = Info.Min or 0, Info.Max or 100, Info.Default or 0
	local Holder = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32), Parent = self.Container })
	Progress.Holder = Holder
	Progress.TextLabel = New("TextLabel", { Size = UDim2.new(1, -60, 0, 18), Text = Info.Text or "", Parent = Holder })
	local ValueLabel = New("TextLabel", {
		Size = UDim2.new(1, 0, 0, 18), TextXAlignment = Enum.TextXAlignment.Right, TextSize = 13, TextColor3 = "SubColor", Parent = Holder,
	})
	local Track = New("Frame", { Position = UDim2.new(0, 0, 1, -8), Size = UDim2.new(1, 0, 0, 6), BackgroundColor3 = "TrackColor", Parent = Holder })
	Corner(Track, 0, UDim.new(1, 0))
	local Fill = New("Frame", { BackgroundColor3 = Info.Color or "AccentColor", Size = Scale(0, 1), Parent = Track })
	Corner(Fill, 0, UDim.new(1, 0))
	function Progress:SetValue(Value)
		Progress.Value = math.clamp(tonumber(Value) or 0, Progress.Min, Progress.Max)
		local X = (Progress.Value - Progress.Min) / math.max(Progress.Max - Progress.Min, 1e-6)
		ValueLabel.Text = Info.Suffix and tostring(Progress.Value) .. Info.Suffix or math.round(X * 100) .. "%"
		Tween(Fill, { Size = Scale(X, 1) })
		Progress:RunChanged()
	end
	Progress:SetValue(Progress.Value)
	return FinishElement(Progress)
end

-- Media elements share a rounded frame with a fixed height.
local function CreateMedia(Group, Type, Idx, Info)
	local Object = CreateElement(Group, Type, Idx, Info, Options)
	Object.Height = Info.Height or 200
	Object.Holder = New("Frame", {
		BackgroundColor3 = "MainColor", Size = UDim2.new(1, 0, 0, Object.Height), ClipsDescendants = true, Parent = Group.Container,
	})
	Corner(Object.Holder, 0.6)
	function Object:SetHeight(Height)
		Object.Height = Height
		Object.Holder.Size = UDim2.new(1, 0, 0, Height)
	end
	return Object
end

function BaseGroupbox:AddImage(Idx, Info)
	Idx, Info = ReadArgs(Idx, Info)
	Info = Library:Validate(Info, {
		Image = "", Transparency = 0, BackgroundTransparency = 0, Color = Color3.new(1, 1, 1), RectOffset = Vector2.zero,
		RectSize = Vector2.zero, ScaleType = Enum.ScaleType.Fit, Height = 200,
	})
	local Image = CreateMedia(self, "Image", Idx, Info)
	Image.Holder.BackgroundTransparency = Info.BackgroundTransparency
	Image.ImageLabel = New("ImageLabel", { Size = Scale(1, 1), Parent = Image.Holder })
	Corner(Image.ImageLabel, 0.6)
	for Method, Property in { Color = "ImageColor3", RectOffset = "ImageRectOffset", RectSize = "ImageRectSize", ScaleType = "ScaleType", Transparency = "ImageTransparency" } do
		Image["Set" .. Method] = function(_, Value)
			Image[Method] = Value
			Image.ImageLabel[Property] = Value
		end
		Image["Set" .. Method](Image, Info[Method])
	end
	function Image:SetImage(NewImage)
		Image.Image = NewImage
		local Icon = Library:GetCustomIcon(NewImage)
		Image.ImageLabel.Image = Icon and Icon.Url or tostring(NewImage)
		if Icon and Icon.ImageRectSize ~= Vector2.zero then
			SetIcon(Image.ImageLabel, Icon)
		end
	end
	Image:SetImage(Info.Image)
	return FinishElement(Image)
end

function BaseGroupbox:AddVideo(Idx, Info)
	Idx, Info = ReadArgs(Idx, Info)
	Info = Library:Validate(Info, { Video = "", Looped = false, Playing = false, Volume = 1, Height = 200 })
	local Video = CreateMedia(self, "Video", Idx, Info)
	Video.VideoFrame = New("VideoFrame", { BackgroundTransparency = 1, Size = Scale(1, 1), Parent = Video.Holder })
	for Method in { Video = true, Looped = true, Volume = true, Playing = true } do
		Video["Set" .. Method] = function(_, Value)
			Video[Method] = Value
			Video.VideoFrame[Method] = Value
		end
		Video["Set" .. Method](Video, Info[Method])
	end
	function Video:Play()
		Video:SetPlaying(true)
	end
	function Video:Pause()
		Video:SetPlaying(false)
	end
	return FinishElement(Video)
end

function BaseGroupbox:AddUIPassthrough(Idx, Info)
	Idx, Info = ReadArgs(Idx, Info)
	assert(typeof(Info.Instance) == "Instance" and Info.Instance:IsA("GuiBase2d"), "Instance must inherit from GuiBase2d")
	Info.Height = Info.Height or 24
	local Passthrough = CreateMedia(self, "UIPassthrough", Idx, Info)
	Passthrough.Holder.BackgroundTransparency = 1
	function Passthrough:SetInstance(NewInstance)
		if Passthrough.Instance then
			Passthrough.Instance.Parent = nil
		end
		Passthrough.Instance = NewInstance
		NewInstance.Parent = Passthrough.Holder
	end
	Passthrough:SetInstance(Info.Instance)
	return FinishElement(Passthrough)
end

function BaseGroupbox:AddViewport(Idx, Info)
	Idx, Info = ReadArgs(Idx, Info)
	Info = Library:Validate(Info, { Clone = true, AutoFocus = true, Interactive = false, Height = 200 })
	local Viewport = CreateMedia(self, "Viewport", Idx, Info)
	Viewport.Interactive, Viewport.AutoFocus = Info.Interactive, Info.AutoFocus
	Viewport.Camera = Info.Camera or Instance.new("Camera")
	local Frame = New("ViewportFrame", { BackgroundTransparency = 1, Size = Scale(1, 1), CurrentCamera = Viewport.Camera, Parent = Viewport.Holder })
	Viewport.Camera.Parent = Frame
	Viewport.ViewportFrame = Frame

	local function Bounds()
		local Object = Viewport.Object
		if not Object then
			return CFrame.new(), Vector3.one
		elseif Object:IsA("Model") then
			return Object:GetBoundingBox()
		end
		return Object.CFrame, Object.Size
	end
	function Viewport:Focus()
		local Center, Size = Bounds()
		local Distance = Size.Magnitude / 2 / math.tan(math.rad(Viewport.Camera.FieldOfView / 2))
		Viewport.Camera.CFrame = CFrame.lookAt(Center.Position + Vector3.new(0.6, 0.4, 1).Unit * Distance, Center.Position)
	end
	function Viewport:SetObject(Object, Clone)
		if Viewport.Object then
			Viewport.Object:Destroy()
		end
		Viewport.Object = Clone and Object:Clone() or Object
		Viewport.Object.Parent = Frame
		if Viewport.AutoFocus then
			Viewport:Focus()
		end
	end
	function Viewport:SetCamera(Camera)
		Viewport.Camera, Frame.CurrentCamera = Camera, Camera
	end
	function Viewport:SetCameraCFrame(NewCFrame)
		Viewport.Camera.CFrame = NewCFrame
	end
	function Viewport:GetCameraCFrame()
		return Viewport.Camera.CFrame
	end
	function Viewport:LookAt(Target)
		Viewport.Camera.CFrame = CFrame.lookAt(Viewport.Camera.CFrame.Position, Target or Bounds().Position)
	end
	function Viewport:GetDistance()
		return (Viewport.Camera.CFrame.Position - Bounds().Position).Magnitude
	end
	function Viewport:SetDistance(Distance)
		local Center = Bounds().Position
		local Direction = (Viewport.Camera.CFrame.Position - Center).Unit
		Viewport.Camera.CFrame = CFrame.lookAt(Center + Direction * math.max(Distance, 0.5), Center)
	end
	function Viewport:Zoom(Amount)
		Viewport:SetDistance(Viewport:GetDistance() - Amount)
	end
	function Viewport:Rotate(Yaw, Pitch)
		local Center = Bounds().Position
		local Relative = CFrame.new(Center):ToObjectSpace(Viewport.Camera.CFrame)
		local Turned = CFrame.new(Center) * CFrame.Angles(0, math.rad(Yaw), 0) * Relative
		if Pitch and Pitch ~= 0 then
			Turned = CFrame.new(Center) * CFrame.fromAxisAngle(Turned.RightVector, math.rad(Pitch)) * CFrame.new(-Center) * Turned
		end
		Viewport.Camera.CFrame = CFrame.lookAt(Turned.Position, Center)
	end
	function Viewport:SetFieldOfView(FieldOfView)
		Viewport.Camera.FieldOfView = FieldOfView
	end
	function Viewport:SetInteractive(Interactive)
		Viewport.Interactive = Interactive
	end
	local Last
	Frame.InputBegan:Connect(function(Input)
		if Viewport.Interactive and IsClick(Input) then
			Last = Input.Position
			TrackDrag(Input, function(Point)
				local Delta = Point - Last
				Last = Point
				Viewport:Rotate(-Delta.X * 0.6, -Delta.Y * 0.6)
			end)
		end
	end)
	Frame.InputChanged:Connect(function(Input)
		if Viewport.Interactive and Input.UserInputType == Enum.UserInputType.MouseWheel then
			Viewport:Zoom(Input.Position.Z * 2)
		end
	end)
	if Info.Object then
		Viewport:SetObject(Info.Object, Info.Clone)
	end
	return FinishElement(Viewport)
end

-- Boxes that only show while other elements have certain values.
local function SetupDependencyBox(Depbox)
	Depbox.Visible, Depbox.Dependencies = false, {}
	Depbox.Holder.Visible = false
	function Depbox:Resize() end
	function Depbox:Update()
		local Show = true
		for _, Dependency in Depbox.Dependencies do
			local Target, Wanted = Dependency[1], Dependency[2]
			local Value = Target.Value
			if Target.Disabled then
				Show = false
			elseif Target.Type == "Toggle" then
				Show = Show and Value == Wanted
			elseif Target.Type == "Dropdown" then
				Show = Show and (type(Value) == "table" and Value[Wanted] == true or Value == Wanted)
			end
		end
		Depbox.Visible, Depbox.Holder.Visible = Show, Show
	end
	function Depbox:SetupDependencies(Dependencies)
		for _, Dependency in Dependencies do
			assert(type(Dependency) == "table", "Dependency should be a table.")
			assert(Dependency[1] ~= nil, "Dependency is missing element.")
			assert(Dependency[2] ~= nil, "Dependency is missing expected value.")
		end
		Depbox.Dependencies = Dependencies
		Depbox:Update()
	end
	table.insert(Library.DependencyBoxes, Depbox)
	return Depbox
end

local function DestroyBox(Object, ...)
	for _, Name in { "Elements", "DependencyBoxes" } do
		local Children = Object[Name] or {}
		for Index = #Children, 1, -1 do
			Children[Index]:Destroy()
		end
	end
	for _, Store in { ... } do
		RemoveFrom(Store, Object)
	end
	DestroyObject(Object)
end

function BaseGroupbox:AddDependencyBox()
	if self.Destroyed then
		return nil
	end
	local Group = self
	local Holder = Box(Group.Container)
	List(Holder, 8)
	local Depbox = SetupDependencyBox(setmetatable({
		Connections = {}, Destroyed = false, Holder = Holder, Container = Holder, Elements = {}, DependencyBoxes = {}, Tab = Group.Tab,
		BoxHolder = Group.BoxHolder,
	}, BaseGroupbox))
	table.insert(Group.DependencyBoxes, Depbox)
	function Depbox:Destroy()
		DestroyBox(Depbox, Group.DependencyBoxes, Library.DependencyBoxes)
	end
	return Depbox
end

local function CardAlpha()
	return Library.Glass and 0.6 or Library.HasPicture and 0.12 or 0
end

local function Card(Parent)
	local Holder = Box(Parent, { BackgroundColor3 = "CardColor", BackgroundTransparency = CardAlpha })
	Corner(Holder, 0.75)
	Stroke(Holder)
	return Holder
end

function BaseGroupbox:AddDependencyGroupbox()
	if self.Destroyed then
		return nil
	end
	local Group = self
	local Holder = Card(Group.BoxHolder)
	Pad(Holder, 13)
	List(Holder, 8)
	local Depbox = SetupDependencyBox(setmetatable({
		Connections = {}, Destroyed = false, BoxHolder = Group.BoxHolder, Holder = Holder, Container = Holder, Tab = Group.Tab,
		Elements = {}, DependencyBoxes = {},
	}, BaseGroupbox))
	table.insert(Group.Tab.DependencyGroupboxes, Depbox)
	function Depbox:Destroy()
		DestroyBox(Depbox, Group.Tab.DependencyGroupboxes, Library.DependencyBoxes)
	end
	return Depbox
end

function BaseGroupbox:SetVisible(Visible)
	self.Visible = Visible
	self.Holder.Visible = Visible
end
function BaseGroupbox:Show()
	self:SetVisible(true)
end
function BaseGroupbox:Hide()
	self:SetVisible(false)
end
function BaseGroupbox:Resize() end


--// 9. Groupboxes and tabboxes \\-----------------------------------------------------------

local function ReadSide(Side)
	if type(Side) == "string" then
		Side = string.lower(Side)
		if Side == "left" or Side == "full" then
			return 1
		elseif Side == "right" then
			return 2
		end
		error(string.format("Invalid side: %s", Side))
	end
	return Side == 2 and 2 or 1
end

-- Puts Object.Container in a frame that can limit its height and scroll.
local function CreateBody(Object, Parent, Order)
	local Clip = Box(Parent, { LayoutOrder = Order, ClipsDescendants = true })
	local Container = Box(Clip)
	Pad(Container, 13, 11, 13, 13)
	List(Container, 9)
	Object.Container, Object.Clip = Container, Clip

	function Object:SetMaxHeight(MaxHeight)
		Object.MaxHeight = MaxHeight
		local Old = Object.Clip
		Object.Clip = MaxHeight and New("ScrollingFrame", {
			AutomaticSize = Enum.AutomaticSize.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, Size = Scale(1, 0),
			LayoutOrder = Order, Visible = Old.Visible,
		}) or Box(nil, { LayoutOrder = Order, ClipsDescendants = true, Visible = Old.Visible })
		if MaxHeight then
			New("UISizeConstraint", { MaxSize = V2(math.huge, MaxHeight), Parent = Object.Clip })
		end
		Object.Clip.Parent = Old.Parent
		Container.Parent = Object.Clip
		Old:Destroy()
	end
	if Object.MaxHeight then
		Object:SetMaxHeight(Object.MaxHeight)
	end
end

-- Lets a card be pulled out of the window into its own floating panel.
local function AddPopOut(Object, Info, Handle)
	Object.PoppedOut, Object.PopOutEnabled = false, Info.PopOut ~= false
	Object.PopOutWidth, Object.PopOutMaxHeight = Info.PopOutWidth, Info.MaxPopOutHeight

	function Object:RefreshPopOutPlaceholder() end
	function Object:SetPopOutWidth(Width)
		Object.PopOutWidth = Width
		if Object.PopOutFloat then
			Object.PopOutFloat.Size = Offset(Width or 280, 0)
		end
	end
	function Object:SetMaxPopOutHeight(Height)
		Object.PopOutMaxHeight = Height
	end
	function Object:SetPoppedOut(Value, FloatPosition)
		if not Object.PopOutEnabled or Object.Destroyed then
			return
		end
		if Value and not Object.PoppedOut then
			Object.PoppedOut = true
			local At, Size = Object.Holder.AbsolutePosition, Object.Holder.AbsoluteSize
			local Width = Object.PopOutWidth or math.max(240, Size.X / Library.DPIScale)
			Object.PopOutFloat = Box(Floats, { Size = Offset(Width, 0), Position = FloatPosition or Offset(At.X + 24, At.Y + 24) })
			AddScale(Object.PopOutFloat)
			Object.PopOutPlaceholder = New("TextButton", {
				BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), TextColor3 = "FaintColor", TextSize = 13,
				Text = (Object.Name or "Panel") .. " is floating. Click to bring it back.", TextWrapped = true, Parent = Object.BoxHolder,
			})
			Corner(Object.PopOutPlaceholder, 0.75)
			Stroke(Object.PopOutPlaceholder)
			Object.PopOutPlaceholder.MouseButton1Click:Connect(function()
				Object:SetPoppedOut(false)
			end)
			Object.Holder.Parent = Object.PopOutFloat
			Object.PopOutDrag = Library:MakeDraggable(Object.PopOutFloat, Handle, true)
		elseif Value and FloatPosition then
			Object.PopOutFloat.Position = FloatPosition
		elseif not Value and Object.PoppedOut then
			Object.PoppedOut = false
			Object.PopOutDrag:Disconnect()
			Object.Holder.Parent = Object.BoxHolder
			RemoveFrom(Library.DraggableElements, Object.PopOutFloat)
			Object.PopOutFloat:Destroy()
			Object.PopOutPlaceholder:Destroy()
			Object.PopOutFloat, Object.PopOutPlaceholder = nil, nil
		end
	end
	function Object:TogglePoppedOut()
		Object:SetPoppedOut(not Object.PoppedOut)
	end
end

local function PopOutButton(Object, Parent)
	local Button = New("ImageButton", {
		Size = Offset(14, 14), ImageColor3 = "FaintColor", LayoutOrder = 8, Visible = Object.PopOutEnabled, Parent = Parent,
	})
	UseIcon(Button, "picture-in-picture-2")
	Library:AddTooltip("Float this panel", nil, Button)
	Button.MouseButton1Click:Connect(function()
		Object:TogglePoppedOut()
	end)
	return Button
end

local function CreateGroupbox(Tab, Info)
	Info.Name = Info.Name or Info.Title or "Groupbox"
	Info.IconName = Info.IconName or Info.Icon
	local Column = Tab.Sides[ReadSide(Info.Side)]
	local BoxHolder = Box(Column)
	List(BoxHolder, 10)
	local Holder = Card(BoxHolder)
	List(Holder)

	local Groupbox = setmetatable({
		Type = "Groupbox", Connections = {}, Destroyed = false, Name = Info.Name, Description = Info.Description,
		Visible = Info.Visible ~= false, Collapsed = false, MaxHeight = Info.MaxHeight, BoxHolder = BoxHolder, Holder = Holder,
		Tab = Tab, Elements = {}, DependencyBoxes = {},
	}, BaseGroupbox)

	local Header = New("TextButton", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = Holder })
	Pad(Header, 13, 11)
	List(Header, 9, "X")
	local Icon = IconLabel(Info.IconName, 16, "AccentColor", { Visible = Info.IconName ~= nil, Parent = Header })
	local Titles = Box(Header, { Size = UDim2.new(), LayoutOrder = 1 })
	Flex(Titles)
	List(Titles, 1)
	local Title = New("TextLabel", {
		FontFace = "FontBold", Size = UDim2.new(1, 0, 0, 18), Text = Info.Name, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Titles,
	})
	local Description = New("TextLabel", {
		TextColor3 = "FaintColor", TextSize = 12, Size = Scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
		Text = Info.Description or "", Visible = Info.Description ~= nil, LayoutOrder = 1, Parent = Titles,
	})
	local Line = New("Frame", { BackgroundColor3 = "OutlineColor", Size = UDim2.new(1, 0, 0, 1), LayoutOrder = 1, Parent = Holder })
	CreateBody(Groupbox, Holder, 2)
	AddPopOut(Groupbox, Info, Header)
	PopOutButton(Groupbox, Header)
	local Chevron = TurningIcon("chevron-down", 15, "FaintColor", { LayoutOrder = 9, Visible = not Info.DisableCollapsing, Parent = Header })
	Chevron.Rotation = 180

	local Moving
	function Groupbox:SetCollapsed(Collapsed, Instant)
		Collapsed = Collapsed == true
		if Groupbox.Collapsed == Collapsed then
			return
		end
		Groupbox.Collapsed = Collapsed
		Tween(Chevron, { Rotation = Collapsed and 0 or 180 }, Library.RotatingChevronTweenInfo)
		if Moving then
			Moving:Cancel()
			Moving = nil
		end
		local Clip, Height = Groupbox.Clip, Groupbox.Container.AbsoluteSize.Y / Library.DPIScale
		if Instant or not Library.Animations.Groupbox or Height == 0 or Groupbox.MaxHeight then
			Clip.AutomaticSize, Clip.Size = Enum.AutomaticSize.Y, Scale(1, 0)
			Clip.Visible, Line.Visible = not Collapsed, not Collapsed
			return
		end
		Clip.Size, Clip.AutomaticSize = UDim2.new(1, 0, 0, Collapsed and Height or 0), Enum.AutomaticSize.None
		Clip.Visible, Line.Visible = true, true
		Moving = Tween(Clip, { Size = UDim2.new(1, 0, 0, Collapsed and 0 or Height) }, Library.GroupboxTweenInfo)
		Moving.Completed:Once(function(State)
			if State == Enum.PlaybackState.Completed and not Groupbox.Destroyed then
				Clip.Visible, Line.Visible = not Collapsed, not Collapsed
				Clip.AutomaticSize, Clip.Size = Enum.AutomaticSize.Y, Scale(1, 0)
			end
		end)
	end
	function Groupbox:ToggleCollapsed()
		Groupbox:SetCollapsed(not Groupbox.Collapsed)
	end
	function Groupbox:SetDescription(Text)
		Groupbox.Description = Text
		Description.Text, Description.Visible = Text or "", Text ~= nil
	end
	function Groupbox:SetTitle(Text)
		Title.Text = Text
	end
	function Groupbox:SetIcon(NewIcon)
		UseIcon(Icon, NewIcon)
		Icon.Visible = NewIcon ~= nil
	end
	function Groupbox:SetVisible(Visible)
		Groupbox.Visible, BoxHolder.Visible = Visible, Visible
		if Groupbox.PopOutFloat then
			Groupbox.PopOutFloat.Visible = Visible
		end
	end
	function Groupbox:RefreshBoxHolderLayout() end
	function Groupbox:Destroy()
		Groupbox:SetPoppedOut(false)
		DestroyBox(Groupbox)
		BoxHolder:Destroy()
		if Tab.Groupboxes[Info.Name] == Groupbox then
			Tab.Groupboxes[Info.Name] = nil
		end
	end

	local Pressed
	Header.MouseButton1Down:Connect(function(X, Y)
		Pressed = V2(X, Y)
	end)
	Header.MouseButton1Up:Connect(function(X, Y) -- ignore the click that ends a drag
		if not Info.DisableCollapsing and Pressed and (V2(X, Y) - Pressed).Magnitude < 6 then
			Groupbox:ToggleCollapsed()
		end
		Pressed = nil
	end)

	Groupbox:SetVisible(Groupbox.Visible)
	if Info.Collapsed then
		Groupbox:SetCollapsed(true, true)
	end
	Tab.Groupboxes[Info.Name] = Groupbox
	table.insert(Tab.Boxes, Groupbox)
	return Groupbox
end

local function CreateTabbox(Tab, Info, ParentBox)
	Info = type(Info) == "table" and Info or { Name = Info }
	local BoxHolder = Box(ParentBox and ParentBox.Container or Tab.Sides[ReadSide(Info.Side)])
	List(BoxHolder, 10)
	local Holder = Card(BoxHolder)
	List(Holder)
	local Header = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 42), Active = true, Parent = Holder })
	Pad(Header, 6, 6, 13)
	List(Header, 10, "X")
	local TabButtons = New("Frame", { BackgroundTransparency = 1, Size = Scale(0, 1), Parent = Header })
	Flex(TabButtons)
	List(TabButtons, 4, "X", { HorizontalFlex = Enum.UIFlexAlignment.Fill })
	New("Frame", { BackgroundColor3 = "OutlineColor", Size = UDim2.new(1, 0, 0, 1), LayoutOrder = 1, Parent = Holder })

	local Tabbox = {
		Type = "Tabbox", Name = Info.Name, Visible = true, Destroyed = false, Connections = {}, MaxHeight = Info.MaxHeight, ActiveTab = nil,
		BoxHolder = BoxHolder, Holder = Holder, Tabs = {}, ParentBox = ParentBox, List = {},
	}
	AddPopOut(Tabbox, Info, Header)
	PopOutButton(Tabbox, Header)

	function Tabbox:Resize() end
	function Tabbox:UpdateCorners() end
	function Tabbox:SetMaxHeight(MaxHeight)
		Tabbox.MaxHeight = MaxHeight
		for _, SubTab in Tabbox.List do
			SubTab:SetMaxHeight(MaxHeight)
		end
	end
	function Tabbox:SetVisible(Visible)
		Tabbox.Visible, BoxHolder.Visible = Visible, Visible
	end
	function Tabbox:AddTab(Name, IconName, MaxHeight)
		local SubTab = setmetatable({
			Type = "SubTab", Name = Name, MaxHeight = MaxHeight or Tabbox.MaxHeight, Connections = {}, Destroyed = false,
			Tab = Tab, Tabbox = Tabbox, Elements = {}, DependencyBoxes = {}, BoxHolder = BoxHolder,
		}, BaseGroupbox)
		local Button = New("TextButton", { BackgroundColor3 = "MainColor", BackgroundTransparency = 1, Size = Scale(0, 1), LayoutOrder = #Tabbox.List, Parent = TabButtons })
		Corner(Button, 0.5)
		List(Button, 6, "X", { HorizontalAlignment = Enum.HorizontalAlignment.Center })
		local Image = IconLabel(IconName, 14, "SubColor", { Visible = IconName ~= nil, Parent = Button })
		local Label = New("TextLabel", {
			AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1), Text = Name or "", TextSize = 13, TextColor3 = "SubColor",
			LayoutOrder = 1, Visible = Name ~= nil, Parent = Button,
		})
		SubTab.ButtonHolder = Button
		CreateBody(SubTab, Holder, 2)
		SubTab.Holder = SubTab.Clip
		SubTab.Clip.Visible = false

		function SubTab:Show()
			if Tabbox.ActiveTab == SubTab then
				return
			elseif Tabbox.ActiveTab then
				Tabbox.ActiveTab:Hide()
			end
			Tabbox.ActiveTab = SubTab
			SubTab.Clip.Visible = true
			Tween(Button, { BackgroundTransparency = 0 })
			Tween(Label, { TextColor3 = "FontColor" })
			Tween(Image, { ImageColor3 = "AccentColor" })
		end
		function SubTab:Hide()
			SubTab.Clip.Visible = false
			Tween(Button, { BackgroundTransparency = 1 })
			Tween(Label, { TextColor3 = "SubColor" })
			Tween(Image, { ImageColor3 = "SubColor" })
			if Tabbox.ActiveTab == SubTab then
				Tabbox.ActiveTab = nil
			end
		end
		function SubTab:SetVisible(Visible)
			Button.Visible = Visible
		end
		function SubTab:UpdateCorners() end
		function SubTab:Destroy()
			SubTab.Holder = SubTab.Clip
			DestroyBox(SubTab, Tabbox.List)
			Button:Destroy()
			Tabbox.Tabs[Name] = nil
			if Tabbox.ActiveTab == SubTab then
				Tabbox.ActiveTab = nil
				if Tabbox.List[1] then
					Tabbox.List[1]:Show()
				end
			end
		end
		Button.MouseButton1Click:Connect(function()
			SubTab:Show()
		end)
		if Name ~= nil then
			Tabbox.Tabs[Name] = SubTab
		end
		table.insert(Tabbox.List, SubTab)
		if not Tabbox.ActiveTab then
			SubTab:Show()
		end
		return SubTab, #Tabbox.List
	end
	function Tabbox:Destroy()
		Tabbox:SetPoppedOut(false)
		for Index = #Tabbox.List, 1, -1 do
			Tabbox.List[Index]:Destroy()
		end
		DestroyObject(Tabbox)
		BoxHolder:Destroy()
	end
	if ParentBox then
		table.insert(ParentBox.Elements, Tabbox)
	else
		table.insert(Tab.Boxes, Tabbox)
		if Info.Name then
			Tab.Tabboxes[Info.Name] = Tabbox
		else
			table.insert(Tab.Tabboxes, Tabbox)
		end
	end
	return Tabbox
end

function BaseGroupbox:AddTabbox(Info)
	return CreateTabbox(self.Tab, Info, self)
end

--// 10. Window, tabs, dialogs, search \\----------------------------------------------------

function Library:SetTheme(Theme, Instant)
	local Data = type(Theme) == "table" and Theme or Themes[Theme]
	if not Data then
		return false, "Theme not found"
	end
	ReturnTheme()
	if type(Theme) == "string" then
		Library.ThemeName = Theme
	end
	local Keys = { "BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor" }
	local From, To = {}, {}
	for Index, Key in Keys do
		local Value = Data[Index] or Data[Key]
		From[Key] = Scheme[Key]
		To[Key] = type(Value) == "string" and Hex(Value) or Value or Scheme[Key]
	end
	if Library.Window then
		Library.Window:SetBackgroundImage(typeof(Data[6]) == "Vector2" and { Url = ART, ImageRectOffset = Data[6], ImageRectSize = V2(508, 252) } or Data[6] or "")
	end

	-- Themes can bring their own glass and font. The old ones come back with the next theme.
	local Saved = Library.BeforeTheme
	if Data.Glass or Data.Font then
		Library.BeforeTheme = Saved or { Glass = Library.Glass, Font = Scheme.Font }
		Scheme.Font = Data.Font and Font.fromEnum(Data.Font) or Library.BeforeTheme.Font
		Library.GlassTheme = Data.Glass == true
		Library:SetGlass(Data.Glass or Library.BeforeTheme.Glass)
	elseif Saved then
		Library.BeforeTheme = nil
		Scheme.Font = Saved.Font
		Library.GlassTheme = false
		Library:SetGlass(Saved.Glass)
	end

	local Run, Last = {}, table.clone(From)
	Library.ThemeRun = Run -- a newer theme change cancels this one
	local function Step(Alpha)
		for Key in To do
			if Scheme[Key] ~= Last[Key] then -- someone else changed a color mid-fade: let them win
				Library.ThemeRun = nil
				return
			end
		end
		for Key in To do
			Last[Key] = From[Key]:Lerp(To[Key], Alpha)
			Scheme[Key] = Last[Key]
		end
		Library:UpdateColorsUsingRegistry()
	end
	if Instant or not Library.Toggled then
		Step(1)
	else
		task.spawn(function()
			local Start, Alpha = os.clock(), 0
			while Alpha < 1 and Library.ThemeRun == Run and not Library.Unloaded do
				Alpha = math.min((os.clock() - Start) / 0.22, 1)
				Step(TweenService:GetValue(Alpha, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
				task.wait(0.03)
			end
		end)
	end
	-- Keep ThemeManager's color pickers in step.
	for Key, Value in To do
		local Picker = Options[Key]
		if Picker and Picker.Type == "ColorPicker" then
			Picker:SetHSVFromRGB(Value)
			Picker:Display()
		end
	end
	local ThemeList = Options.ThemeManager_ThemeList
	if ThemeList and type(Theme) == "string" and table.find(ThemeList.Values, Theme) then
		ThemeList.Value = Theme
		ThemeList:Display()
	end
	return true
end

function Library:AddTheme(Name, Data)
	if not Themes[Name] then
		table.insert(ThemeOrder, Name)
	end
	Themes[Name] = Data
end

function Library:SetGlass(Enabled)
	Library.Glass = Enabled == true
	Library:UpdateColorsUsingRegistry()
end

-- Blur behind the window. UIBlur is Roblox's own and starts working by itself once it is out of beta.
-- Until then a thin glass part in front of the camera, cut to the window's size, gets the same look.
local BlurPart, BlurFocus
local BlurBinding = "KovariteBlur" .. string.sub(tostring({}), 10)

function Library:ClearBlur()
	if BlurPart then
		BlurPart:Destroy()
		BlurFocus:Destroy()
		BlurPart, BlurFocus = nil, nil
	end
end

-- Low graphics settings can't blur, and the glass part would only add glare there. Automatic can't be read, so it counts as fine.
local function CanBlur()
	local Success, Level = pcall(function()
		return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end)
	return not Success or Level == 0 or Level >= Library.MinBlurQuality
end

local function SetupBlur(Main)
	local Built, Native = pcall(Instance.new, "UIBlur")
	if Built then
		Native.Enabled, Native.Parent = false, Main
	end
	RunService:BindToRenderStep(BlurBinding, Enum.RenderPriority.Last.Value, function()
		if Library.Unloaded then
			RunService:UnbindFromRenderStep(BlurBinding)
			return
		end
		local Camera, Size = workspace.CurrentCamera, Main.AbsoluteSize
		local Show = Library.Glass and Library.GlassBlur and Main.Visible and Camera ~= nil and Size.X > 30 and Size.Y > 30
		if Built and Native.Enabled ~= Show then
			Native.Enabled = Show
		end
		if not Show or not CanBlur() then
			Library:ClearBlur()
			return
		end
		if not (BlurPart and BlurPart.Parent and BlurFocus.Parent) then
			Library:ClearBlur()
			BlurPart = Instance.new("Part")
			BlurPart.Anchored, BlurPart.CanCollide, BlurPart.CanQuery, BlurPart.CanTouch, BlurPart.CastShadow = true, false, false, false, false
			BlurPart.Material, BlurPart.Transparency, BlurPart.Color = Enum.Material.Glass, 0.98, Color3.new(1, 1, 1)
			BlurFocus = Instance.new("DepthOfFieldEffect")
			BlurFocus.FarIntensity, BlurFocus.NearIntensity, BlurFocus.FocusDistance, BlurFocus.InFocusRadius = 0, 1, 51.6, 50
			BlurPart.Parent, BlurFocus.Parent = Camera, Camera
		end
		local View, Depth = Camera.ViewportSize, 0.25
		local Unit = 2 * Depth * math.tan(math.rad(Camera.FieldOfView) / 2) / View.Y -- studs per pixel at that depth
		local Middle = Main.AbsolutePosition + Size / 2 + GuiService:GetGuiInset() - View / 2
		BlurPart.Size = Vector3.new((Size.X - 6) * Unit, (Size.Y - 6) * Unit, 0.001) -- a bit smaller, so it stays inside the round corners
		BlurPart.CFrame = Camera.CFrame * CFrame.new(Middle.X * Unit, -Middle.Y * Unit, -Depth)
	end)
end

local function SetAlwaysOnTop(Enabled)
	pcall(function()
		if sethiddenproperty then
			sethiddenproperty(ScreenGui, "OnTopOfCoreBlur", Enabled)
		end
	end)
end

function Library:SetBackgroundImage(Image)
	Scheme.BackgroundImage = Image
	if Library.Window then
		Library.Window:SetBackgroundImage(Image)
	end
end

function Library:CreateWindow(Info)
	ReturnTheme()
	Info = Library:Validate(Info, {
		Title = "Kovarite", Footer = "", AutoShow = true, Center = true, Resizable = true, AlwaysOnTop = false, GlobalSearch = true,
		IconSize = Offset(28, 28), NotifySide = "Right", ShowCustomCursor = false, ShowMobileButtons = true, MobileButtonsSide = "Left",
		UnlockMouseWhileOpen = true, EnableCompacting = true, SidebarCompacted = false, MinContainerWidth = 256, SidebarCompactWidth = 60,
		SidebarWidth = 190, MinSidebarWidth = 140, Animations = {}, Profile = true, ThemePicker = true,
	})

	-- Running the same script again replaces its old window.
	local Running = getgenv().KovariteWindows or {}
	getgenv().KovariteWindows = Running
	if Running[Info.Title] and Running[Info.Title] ~= Library and not Running[Info.Title].Unloaded then
		pcall(Running[Info.Title].Unload, Running[Info.Title])
	end
	Running[Info.Title] = Library

	Library:SetNotifySide(Info.NotifySide)
	Library.ShowCustomCursor = Info.ShowCustomCursor
	Library.ToggleKeybind = Info.ToggleKeybind or Library.ToggleKeybind
	Library.GlobalSearch = Info.GlobalSearch
	for Name, Value in Info.Animations do
		Library.Animations[Name] = Value
	end
	if Info.Font then
		Scheme.Font = Info.Font
	end
	if Info.CornerRadius then
		Library:SetCornerRadius(Info.CornerRadius)
	end
	Library:UpdateColorsUsingRegistry()

	local Window = { AlwaysOnTop = Info.AlwaysOnTop, Snapping = Info.Snapping, Tabs = Library.Tabs, TabList = {} }
	Library.Window = Window

	-- Fit the window to the screen it opens on.
	local Screen = ScreenGui.AbsoluteSize
	if Screen.X < 100 then
		Screen = workspace.CurrentCamera.ViewportSize
	end
	local Size = Info.Size or Offset(820, 540)
	if typeof(Size) == "Vector2" then
		Size = Offset(Size.X, Size.Y)
	end
	local Width, Height = Size.X.Scale * Screen.X + Size.X.Offset, Size.Y.Scale * Screen.Y + Size.Y.Offset
	Width, Height = math.min(Width, Screen.X - 16), math.min(Height, Screen.Y - 16)
	Library.MinSize = V2(math.min(Library.MinSize.X, Width), math.min(Library.MinSize.Y, Height))

	local Main = New("Frame", {
		Name = "Window", BackgroundColor3 = "BackgroundColor", Active = true, Visible = false, Size = Offset(Width, Height),
		AnchorPoint = Info.Center and V2(0.5, 0.5) or Vector2.zero, Position = Info.Center and Scale(0.5, 0.5) or Info.Position or Offset(12, 12),
		BackgroundTransparency = function()
			return Library.Glass and 0.48 or 0
		end, Parent = ScreenGui,
	})
	Corner(Main, 1)
	Stroke(Main)
	AddScale(Main)
	Window.MainFrame, Library.WindowContainer = Main, Main
	SetupBlur(Main)
	Glow(Main, "DarkColor", 20, 0.4)
	Glow(Main, "WhiteColor", 4, 0.5, true)

	local Picture = New("ImageLabel", {
		Size = Scale(1, 1), ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.62, ZIndex = 0, Visible = false, Parent = Main,
	})
	Corner(Picture, 1)

	-- Sidebar
	local Sidebar = New("Frame", {
		BackgroundColor3 = "SideColor", BackgroundTransparency = function()
			return Library.Glass and 0.6 or Library.HasPicture and 0.1 or 0
		end, Parent = Main,
	})
	local SideCorner = New("UICorner", { CornerRadius = UDim.new(0, 0), Parent = Sidebar })
	Library.SpecificCorners[SideCorner] = { "TopLeftRadius", "BottomLeftRadius" }
	pcall(function()
		for _, Side in Library.SpecificCorners[SideCorner] do
			SideCorner[Side] = UDim.new(0, Library.CornerRadius)
		end
	end)
	local SideLine = New("Frame", { AnchorPoint = V2(1, 0), Position = Scale(1, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = "OutlineColor", Parent = Sidebar })

	local Brand = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 58), Active = true, Parent = Sidebar })
	local BrandPad = Pad(Brand, 16, 0)
	List(Brand, 10, "X")
	local Logo = IconLabel(Info.Icon or "kovarite", 28, Info.Icon and Color3.new(1, 1, 1) or "FontColor", { Size = Info.IconSize, Parent = Brand })
	local Title = New("TextLabel", {
		FontFace = "FontBold", TextSize = 18, Size = Scale(0, 1), Text = Info.Title, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, Parent = Brand,
	})
	Flex(Title)
	Glow(Title, "AccentColor", 8, 0.35, false, Enum.ApplyShadowMode.Text)

	local Profile = New("Frame", {
		AnchorPoint = V2(0, 1), Position = Scale(0, 1), Size = UDim2.new(1, -1, 0, 60), BackgroundTransparency = 1, Visible = Info.Profile, Parent = Sidebar,
	})
	Library:MakeLine(Profile, { Position = Offset(14, 0), Size = UDim2.new(1, -28, 0, 1) })
	local ProfileRow = New("Frame", { BackgroundTransparency = 1, Size = Scale(1, 1), Parent = Profile })
	local ProfilePad = Pad(ProfileRow, 14, 0)
	List(ProfileRow, 10, "X")
	local Avatar = New("ImageLabel", {
		BackgroundTransparency = 0, BackgroundColor3 = "MainColor", Size = Offset(32, 32),
		Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100", LocalPlayer.UserId), Parent = ProfileRow,
	})
	Corner(Avatar, 0, UDim.new(1, 0))
	local Names = New("Frame", { BackgroundTransparency = 1, Size = Offset(0, 32), LayoutOrder = 1, Parent = ProfileRow })
	Flex(Names)
	New("TextLabel", { FontFace = "FontBold", Size = UDim2.new(1, 0, 0, 16), TextSize = 13, Text = LocalPlayer.DisplayName, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Names })
	New("TextLabel", {
		Position = Offset(0, 16), Size = UDim2.new(1, 0, 0, 15), TextSize = 12, TextColor3 = "FaintColor", Text = "@" .. LocalPlayer.Name,
		TextTruncate = Enum.TextTruncate.AtEnd, Parent = Names,
	})

	local TabHolder = New("ScrollingFrame", {
		Position = Offset(0, 58), Size = UDim2.new(1, -1, 1, Info.Profile and -118 or -66), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 0, Parent = Sidebar,
	})
	Pad(TabHolder, 10, 4)
	List(TabHolder, 3)

	-- Header
	local Body = New("Frame", { BackgroundTransparency = 1, Parent = Main })
	local Header = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 58), Active = true, Parent = Body })
	Pad(Header, 16, 0)
	List(Header, 12, "X")
	Library:MakeLine(Body, { Position = Offset(0, 57), Size = UDim2.new(1, 0, 0, 1) })

	local function HeaderButton(Icon, Order, Tip, Func)
		local Button = New("ImageButton", { Size = Offset(17, 17), ImageColor3 = "SubColor", LayoutOrder = Order, Parent = Header })
		UseIcon(Button, Icon)
		Library:AddTooltip(Tip, nil, Button)
		Button.MouseEnter:Connect(function()
			Tween(Button, { ImageColor3 = "FontColor" })
		end)
		Button.MouseLeave:Connect(function()
			Tween(Button, { ImageColor3 = "SubColor" })
		end)
		Button.MouseButton1Click:Connect(Func)
		return Button
	end

	if Info.EnableCompacting then
		HeaderButton("sidebar", 0, "Collapse sidebar", function()
			Window:SetCompact(not Window:IsSidebarCompacted())
		end)
	end
	local PageInfo = New("Frame", { BackgroundTransparency = 1, Size = Offset(0, 36), LayoutOrder = 1, Parent = Header })
	Flex(PageInfo)
	List(PageInfo, 0, nil, { VerticalAlignment = Enum.VerticalAlignment.Center })
	local PageTitle = New("TextLabel", { FontFace = "FontBold", TextSize = 16, Size = UDim2.new(1, 0, 0, 19), TextTruncate = Enum.TextTruncate.AtEnd, Parent = PageInfo })
	local PageText = New("TextLabel", {
		TextSize = 12, TextColor3 = "FaintColor", Size = UDim2.new(1, 0, 0, 15), TextTruncate = Enum.TextTruncate.AtEnd, Visible = false,
		LayoutOrder = 1, Parent = PageInfo,
	})

	local SearchHolder = New("Frame", {
		BackgroundColor3 = "MainColor", BackgroundTransparency = FieldAlpha, Size = Offset(math.clamp(Width * 0.24, 120, 210), 32), LayoutOrder = 2, Visible = not Info.DisableSearch, Parent = Header,
	})
	Corner(SearchHolder, 0.6)
	local SearchStroke = Stroke(SearchHolder)
	IconLabel("search", 14, "FaintColor", { AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Parent = SearchHolder })
	local SearchBox = New("TextBox", {
		BackgroundTransparency = 1, Position = Offset(31, 0), Size = UDim2.new(1, -38, 1, 0), TextSize = 13, PlaceholderText = "Search",
		ClipsDescendants = true, Parent = SearchHolder,
	})

	-- Theme picker
	if Info.ThemePicker then
		local ThemeButton
		local ThemeMenu
		ThemeButton = HeaderButton("palette", 3, "Themes", function()
			ThemeMenu:Toggle()
		end)
		ThemeMenu = CreatePopup(ThemeButton, {
			Size = Offset(286, 0), AlignRight = true, Offset = { 0, 14 },
			Build = function(Frame)
				Pad(Frame, 12)
				List(Frame, 10)
				New("TextLabel", { FontFace = "FontBold", Size = UDim2.new(1, 0, 0, 16), Text = "Themes", Parent = Frame })
				local Grid = New("ScrollingFrame", { Size = UDim2.new(1, 0, 0, 230), AutomaticCanvasSize = Enum.AutomaticSize.Y, LayoutOrder = 1, Parent = Frame })
				Pad(Grid, 1, 1, 6, 1)
				New("UIGridLayout", { CellSize = UDim2.new(0.3333, -6, 0, 50), CellPadding = Offset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Grid })
				for Index, Name in ThemeOrder do
					local Data = Themes[Name]
					local Swatch = New("TextButton", { BackgroundColor3 = Hex(Data[1]), LayoutOrder = Index, Parent = Grid })
					Corner(Swatch, 0.5)
					New("UIStroke", { Color = Hex(Data[4]), Parent = Swatch })
					if typeof(Data[6]) == "Vector2" then
						local Art = New("ImageLabel", {
							Image = ART, ImageRectOffset = Data[6], ImageRectSize = V2(508, 252), ScaleType = Enum.ScaleType.Crop,
							ImageTransparency = 0.4, Size = Scale(1, 1), Parent = Swatch,
						})
						Corner(Art, 0.5)
					end
					for Dot, Shade in { Data[3], Data[2] } do
						local Circle = New("Frame", { BackgroundColor3 = Hex(Shade), Size = Offset(12, 12), Position = Offset(8 + (Dot - 1) * 16, 8), Parent = Swatch })
						Corner(Circle, 0, UDim.new(1, 0))
					end
					New("TextLabel", { Position = Offset(8, 27), Size = UDim2.new(1, -10, 0, 16), TextSize = 12, TextColor3 = Hex(Data[5]), Text = Name, Parent = Swatch })
					Swatch.MouseButton1Click:Connect(function()
						Library:SetTheme(Name)
					end)
				end
				local GlassButton = New("TextButton", { BackgroundColor3 = "MainColor", Size = UDim2.new(1, 0, 0, 30), Text = "Glass effect", TextSize = 13, LayoutOrder = 2, Parent = Frame,
					TextColor3 = function()
						return Library.Glass and Scheme.AccentColor or Scheme.FontColor
					end,
				})
				Corner(GlassButton, 0.5)
				Hover(GlassButton, "MainColor", "HoverColor")
				GlassButton.MouseButton1Click:Connect(function()
					Library:SetGlass(not Library.Glass)
				end)
			end,
		})
	end
	HeaderButton("minus", 4, "Hide", function()
		Library:Toggle(false)
		local Key = Library.ToggleKeybind
		Library:Notify({ Title = "Menu hidden", Description = string.format("Press %s to open it again.", Key and (Key.Value and type(Key.Value) == "string" and Key.Value or Key.Name) or "the menu key"), Time = 3, Icon = "keyboard" })
	end)
	HeaderButton("x", 5, "Close", function()
		Window:AddDialog("KovariteClose", {
			Title = "Close " .. Window.Title .. "?", Description = "This unloads the script's menu. Run the script again to get it back.",
			FooterButtons = {
				Cancel = { Title = "Cancel", Variant = "Ghost", Order = 1 },
				Close = { Title = "Close", Variant = "Destructive", Order = 2, Callback = function()
					Library:Unload()
				end },
			},
		})
	end)

	local Pages = New("Frame", { BackgroundTransparency = 1, Position = Offset(0, 58), Size = UDim2.new(1, 0, 1, -88), ClipsDescendants = true, Parent = Body })

	-- Footer
	local FooterBar = New("Frame", { BackgroundTransparency = 1, AnchorPoint = V2(0, 1), Position = Scale(0, 1), Size = UDim2.new(1, 0, 0, 30), Active = true, Parent = Body })
	Library:MakeLine(FooterBar, { Position = UDim2.new(), Size = UDim2.new(1, 0, 0, 1) })
	local Footer = New("TextLabel", {
		Position = Offset(16, 0), Size = UDim2.new(1, -60, 1, 0), TextSize = 12, TextColor3 = "FaintColor", Text = Info.Footer,
		TextTruncate = Enum.TextTruncate.AtEnd, Parent = FooterBar,
	})
	if Info.Resizable then
		local Grip = New("ImageButton", { AnchorPoint = V2(1, 1), Position = UDim2.new(1, -7, 1, -7), Size = Offset(14, 14), ImageColor3 = "FaintColor", Parent = FooterBar })
		UseIcon(Grip, "move-diagonal-2")
		Library:MakeResizable(Main, Grip)
	end
	for _, Handle in { Brand, Header, FooterBar } do
		Library:MakeDraggable(Main, Handle, false, true)
	end

	-- Sidebar width
	local SideWidth, Compact, SideLabels = Info.SidebarWidth, false, { Title, Names }
	local function Layout()
		local Shown = Compact and Info.SidebarCompactWidth or SideWidth
		Sidebar.Size = UDim2.new(0, Shown, 1, 0)
		Body.Position, Body.Size = Offset(Shown, 0), UDim2.new(1, -Shown, 1, 0)
		for _, Label in SideLabels do
			Label.Visible = not Compact
		end
		BrandPad.PaddingLeft = UDim.new(0, Compact and math.max(0, (Shown - Info.IconSize.X.Offset) / 2) or 16)
		BrandPad.PaddingRight = UDim.new(0, Compact and 0 or 12)
		ProfilePad.PaddingLeft = UDim.new(0, Compact and math.max(0, (Shown - 32) / 2) or 14)
		SearchHolder.Size = Offset(math.clamp((Main.Size.X.Offset - Shown) * 0.32, 84, 210), 32)
	end
	function Window:IsSidebarCompacted()
		return Compact
	end
	function Window:GetSidebarWidth()
		return Compact and Info.SidebarCompactWidth or SideWidth
	end
	function Window:SetSidebarWidth(NewWidth)
		Compact = Info.EnableCompacting and NewWidth <= Info.SidebarCompactWidth
		if not Compact then
			SideWidth = math.max(NewWidth, Info.MinSidebarWidth)
		end
		Layout()
	end
	function Window:SetCompact(State)
		Compact = State == true
		Layout()
	end
	if Info.EnableSidebarResize then
		local Grabber = New("TextButton", { BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0), Position = Scale(0.5, 0), Size = UDim2.new(0, 10, 1, 0), Parent = SideLine })
		Grabber.InputBegan:Connect(function(Input)
			if IsClick(Input) then
				TrackDrag(Input, function(Point)
					local Wanted = (Point.X - Main.AbsolutePosition.X) / Library.DPIScale
					Wanted = math.min(Wanted, Main.AbsoluteSize.X / Library.DPIScale - Info.MinContainerWidth)
					Window:SetSidebarWidth(Wanted < Info.MinSidebarWidth * 0.7 and Info.SidebarCompactWidth or Wanted)
				end)
			end
		end)
	end
	Compact = Info.EnableCompacting and (Info.SidebarCompacted or Info.Compact == true or Width < 600)
	Layout()
	-- Collapse the sidebar while the window is narrow, and bring it back when there is room.
	local Narrow, WasCompact = Width < 600, Info.SidebarCompacted or Info.Compact == true
	Main:GetPropertyChangedSignal("Size"):Connect(function()
		local Now = Main.Size.X.Offset < 600
		if Now ~= Narrow and Info.EnableCompacting then
			Narrow = Now
			if Now then
				WasCompact, Compact = Compact, true
			else
				Compact = WasCompact
			end
		end
		Layout()
	end)

	-- Window methods
	Window.Title = Info.Title
	function Window:ChangeTitle(Text)
		assert(type(Text) == "string", "Expected string for title got: " .. typeof(Text))
		Window.Title, Title.Text = Text, Text
	end
	Window.SetTitle = Window.ChangeTitle
	function Window:RefreshTitleSize() end
	function Window:SetFooter(Text)
		assert(type(Text) == "string", "Expected string for footer got: " .. typeof(Text))
		Footer.Text = Text
	end
	function Window:SetIcon(Icon)
		UseIcon(Logo, Icon)
	end
	function Window:SetAlwaysOnTop(Enabled)
		Window.AlwaysOnTop = Enabled == true
		SetAlwaysOnTop(Window.AlwaysOnTop)
	end
	function Window:SetCornerRadius(Radius)
		Library:SetCornerRadius(math.clamp(Radius, 0, 20))
	end
	function Window:SetSnapping(Enabled)
		Window.Snapping = Enabled == true
	end
	function Window:SetAnimations(Animations, Time, SwipeOffset, SwipeFrom)
		for Name, Value in Animations or {} do
			Library.Animations[Name] = Value
		end
		if Time then
			Library.TabTransitionInfo = TweenInfo.new(math.max(0, Time), Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		end
		Library.TabSwipeOffset = SwipeOffset or Library.TabSwipeOffset
		Library.TabSwipeFrom = SwipeFrom or Library.TabSwipeFrom
	end
	function Window:SetBackgroundImage(Image)
		if type(Image) == "string" and string.match(Image, "^https?://") and not string.find(Image, "roblox%.com/asset") then
			-- Web images are downloaded once and kept in the workspace folder.
			local Name = string.gsub(Image, "[^%w%.]", "_")
			Name = string.sub(Name, -80)
			if not ImageAssets[Name] then
				ImageAssets[Name] = { Id = 0, Url = Image, Path = "Kovarite/custom_assets/" .. Name }
				Library.ImageManager.DownloadAsset(Name)
			end
			Image = ImageAssets[Name].Custom or ""
		end
		local Icon = Image ~= "" and Library:GetCustomIcon(Image) or nil
		SetIcon(Picture, Icon)
		Picture.Visible, Library.HasPicture = Icon ~= nil, Icon ~= nil
		Library:UpdateColorsUsingRegistry()
	end
	function Window:ShowTabInfo(Name, Text)
		PageTitle.Text, PageText.Text, PageText.Visible = Name or "", Text or "", Text ~= nil and Text ~= ""
	end
	function Window:HideTabInfo()
		Window:ShowTabInfo("", nil)
	end

	-- Tabs --------------------------------------------------------------------------------

	local TabCount = 0
	local function ReadTabInfo(...)
		local First = ...
		if type(First) == "table" then
			local Data = table.clone(First)
			Data.Name = Data.Name or Data.Title or "Tab"
			return Data
		end
		local Name, Icon, Text, Order = ...
		return { Name = Name or "Tab", Icon = Icon, Description = Text, Order = tonumber(Order) }
	end

	-- Button and behavior shared by normal, key and custom tabs.
	local function CreateTabBase(TabInfo, ParentTab)
		TabCount += 1
		local Tab = {
			Name = TabInfo.Name, Description = TabInfo.Description, Connections = {}, Destroyed = false, Window = Window, Boxes = {},
			Groupboxes = {}, Tabboxes = {}, DependencyGroupboxes = {}, Elements = {}, DependencyBoxes = {}, Sides = {}, SubTabs = {},
			IsSubTab = ParentTab ~= nil, ParentTab = ParentTab, HasSubTabs = TabInfo.SubTabs == true and not ParentTab, Visible = true,
		}
		Tab.Key = ParentTab and ParentTab.Name .. "/" .. Tab.Name or Tab.Name

		local Button, Label, Icon, Mark
		if ParentTab then
			Button = New("TextButton", { BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1), LayoutOrder = TabInfo.Order or #ParentTab.SubTabs, Parent = ParentTab.SubTabBar })
			Pad(Button, 10, 0)
			List(Button, 7, "X")
		else
			Button = New("TextButton", { BackgroundColor3 = "SoftAccent", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36), LayoutOrder = TabInfo.Order or TabCount, Parent = TabHolder })
			Corner(Button, 0.6)
			Pad(Button, 11, 0)
			List(Button, 11, "X")
		end
		Icon = IconLabel(TabInfo.Icon or (not ParentTab and "circle") or nil, ParentTab and 14 or 17, "SubColor", { Visible = TabInfo.Icon ~= nil or not ParentTab, LayoutOrder = 1, Parent = Button })
		Label = New("TextLabel", { Size = Scale(0, 1), Text = Tab.Name, TextColor3 = "SubColor", TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 2, Parent = Button })
		if ParentTab then
			Label.AutomaticSize, Label.TextTruncate = Enum.AutomaticSize.X, Enum.TextTruncate.None
		else
			Flex(Label)
			Label.Visible = not Compact
			table.insert(SideLabels, Label)
		end
		Mark = Label
		Tab.Button = Button
		Tab.Container = New("Frame", { BackgroundTransparency = 1, Size = Scale(1, 1), Visible = false, Parent = ParentTab and ParentTab.SubPages or Pages })

		local function SetActive(Active)
			if not ParentTab then
				Tween(Button, { BackgroundTransparency = Active and 0 or 1 })
			end
			Tween(Icon, { ImageColor3 = Active and "AccentColor" or "SubColor" })
			Tween(Mark, { TextColor3 = Active and (ParentTab and "AccentColor" or "FontColor") or "SubColor" })
		end

		function Tab:Hover(Hovering)
			local Active = ParentTab and ParentTab.ActiveSubTab == Tab or Library.ActiveTab == Tab
			if not Active then
				Tween(Label, { TextColor3 = Hovering and "FontColor" or "SubColor" })
			end
		end
		function Tab:Show()
			if Library.Unloaded or Tab.Destroyed then
				return
			end
			if ParentTab then
				ParentTab:Show()
				if ParentTab.ActiveSubTab == Tab then
					return
				elseif ParentTab.ActiveSubTab then
					ParentTab.ActiveSubTab:Hide()
				end
				ParentTab.ActiveSubTab = Tab
			else
				if Library.ActiveTab == Tab then
					return
				elseif Library.ActiveTab then
					Library.PreviousTab = Library.ActiveTab
					Library.ActiveTab:Hide()
				end
				Library.ActiveTab = Tab
				Window:ShowTabInfo(Tab.Name, Tab.Description)
			end
			CloseMenus()
			SetActive(true)
			Tab.Container.Visible = true
			if Library.Animations.TabSwitch then
				Tab.Container.Position = Offset(0, Library.TabSwipeOffset)
				Tween(Tab.Container, { Position = UDim2.new() }, Library.TabTransitionInfo)
			end
			if Tab.OnShow then
				task.spawn(Tab.OnShow)
			end
		end
		function Tab:Hide()
			SetActive(false)
			Tab.Container.Visible = false
			if ParentTab then
				ParentTab.ActiveSubTab = nil
			elseif Library.ActiveTab == Tab then
				Library.ActiveTab = nil
			end
		end
		Tab.Select = Tab.Show
		function Tab:SetVisible(Visible)
			Tab.Visible, Button.Visible = Visible, Visible
			if not Visible and Library.ActiveTab == Tab then
				Tab:Hide()
				for _, Other in Window.TabList do
					if Other.Visible and Other ~= Tab then
						Other:Show()
						break
					end
				end
			end
		end
		function Tab:SetOrder(Order)
			Button.LayoutOrder = Order
		end
		function Tab:SetTooltip(Text)
			if Tab.TooltipTable then
				Tab.TooltipTable:Destroy()
				Tab.TooltipTable = nil
			end
			Tab.Tooltip = Text
			if type(Text) == "string" then
				Tab.TooltipTable = Library:AddTooltip(Text, nil, Button)
			end
		end
		function Tab:SetName(Text)
			Label.Text = Text
		end
		function Tab:RefreshSides() end
		function Tab:Resize() end
		function Tab:UpdateCorners() end
		function Tab:Destroy()
			if Tab.Destroyed then
				return
			end
			Tab:SetVisible(false)
			for _, Name in { "SubTabs", "Boxes" } do
				for Index = #Tab[Name], 1, -1 do
					Tab[Name][Index]:Destroy()
				end
			end
			RemoveFrom(SideLabels, Label)
			RemoveFrom(Window.TabList, Tab)
			if ParentTab then
				RemoveFrom(ParentTab.SubTabs, Tab)
			end
			Tab.Holder = Tab.Container
			DestroyBox(Tab)
			Button:Destroy()
			Library.Tabs[Tab.Key] = nil
		end

		Button.MouseEnter:Connect(function()
			Tab:Hover(true)
		end)
		Button.MouseLeave:Connect(function()
			Tab:Hover(false)
		end)
		Button.MouseButton1Click:Connect(function()
			Tab:Show()
		end)
		Tab:SetTooltip(TabInfo.Tooltip)
		Library.Tabs[Tab.Key] = Tab
		table.insert(ParentTab and ParentTab.SubTabs or Window.TabList, Tab)
		return Tab
	end

	-- A scrolling page with two columns that stack when the window is narrow.
	local function BuildPage(Tab)
		local Scroll = New("ScrollingFrame", { Size = UDim2.new(1, -4, 1, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = Tab.Container })
		Pad(Scroll, 16, 14, 12, 16)
		List(Scroll, 12)
		Tab.Scroll = Scroll

		local Warning = Box(Scroll, { BackgroundTransparency = 0.88, Visible = false })
		Corner(Warning, 0.75)
		local WarningStroke = Stroke(Warning, "RedColor", 0.4)
		Pad(Warning, 13, 11)
		List(Warning, 3)
		local WarningTitle = New("TextLabel", { FontFace = "FontBold", Size = Scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Parent = Warning })
		local WarningText = New("TextLabel", { Size = Scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextSize = 13, LayoutOrder = 1, Parent = Warning })
		Tab.WarningBox = { IsNormal = false, LockSize = false, Visible = false, Title = "WARNING", Text = "" }
		function Tab:UpdateWarningBox(New2)
			for Key, Value in New2 do
				Tab.WarningBox[Key] = Value
			end
			local State = Tab.WarningBox
			local Tone = State.IsNormal and "AccentColor" or "RedColor"
			Warning.Visible, WarningTitle.Text, WarningText.Text = State.Visible, State.Title, State.Text
			Apply(Warning, { BackgroundColor3 = Tone })
			Apply(WarningStroke, { Color = Tone })
			Apply(WarningTitle, { TextColor3 = Tone })
		end

		local Columns = Box(Scroll, { LayoutOrder = 1 })
		local ColumnLayout = List(Columns, 12)
		for Index = 1, 2 do
			Tab.Sides[Index] = Box(Columns, { LayoutOrder = Index })
			List(Tab.Sides[Index], 12)
		end
		local Stacked
		local function Arrange()
			local Narrow = Main.Size.X.Offset - Window:GetSidebarWidth() < 440
			if Narrow ~= Stacked then
				Stacked = Narrow
				ColumnLayout.FillDirection = Narrow and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
				for _, Column in Tab.Sides do
					Column.Size = Narrow and Scale(1, 0) or UDim2.new(0.5, -6, 0, 0)
				end
			end
		end
		Arrange()
		table.insert(Tab.Connections, Pages:GetPropertyChangedSignal("AbsoluteSize"):Connect(Arrange))
		Tab.RefreshSides = Arrange

		function Tab:AddGroupbox(BoxInfo)
			return CreateGroupbox(Tab, type(BoxInfo) == "table" and BoxInfo or { Name = BoxInfo })
		end
		Tab.AddSection = Tab.AddGroupbox
		for Side, Method in { "Left", "Right" } do
			Tab["Add" .. Method .. "Groupbox"] = function(_, Name, IconName, Visible, Collapsed, DisableCollapsing)
				local BoxInfo = type(Name) == "table" and Name or {
					Name = Name, IconName = IconName, Visible = Visible, Collapsed = Collapsed, DisableCollapsing = DisableCollapsing,
				}
				BoxInfo.Side = Side
				return CreateGroupbox(Tab, BoxInfo)
			end
			Tab["Add" .. Method .. "Tabbox"] = function(_, Name)
				local BoxInfo = type(Name) == "table" and Name or { Name = Name }
				BoxInfo.Side = Side
				return CreateTabbox(Tab, BoxInfo)
			end
		end
		function Tab:AddTabbox(BoxInfo)
			return CreateTabbox(Tab, BoxInfo)
		end
	end

	local function CreateTab(ParentTab, ...)
		local TabInfo = ReadTabInfo(...)
		local Tab = CreateTabBase(TabInfo, ParentTab)
		if Tab.HasSubTabs then
			Tab.SubTabBar = New("ScrollingFrame", {
				Size = UDim2.new(1, 0, 0, 38), ScrollingDirection = Enum.ScrollingDirection.X, AutomaticCanvasSize = Enum.AutomaticSize.X,
				ScrollBarThickness = 0, Parent = Tab.Container,
			})
			Pad(Tab.SubTabBar, 8, 0)
			List(Tab.SubTabBar, 2, "X")
			Library:MakeLine(Tab.Container, { Position = Offset(0, 38), Size = UDim2.new(1, 0, 0, 1) })
			Tab.SubPages = New("Frame", { BackgroundTransparency = 1, Position = Offset(0, 39), Size = UDim2.new(1, 0, 1, -39), ClipsDescendants = true, Parent = Tab.Container })
			function Tab:AddSubTab(...)
				local SubTab = CreateTab(Tab, ...)
				if #Tab.SubTabs == 1 then
					local Previous = Library.ActiveTab
					Tab.ActiveSubTab = SubTab
					SubTab.Container.Visible = true
					Tween(SubTab.Button:FindFirstChildOfClass("TextLabel"), { TextColor3 = "AccentColor" })
					Library.ActiveTab = Previous
				end
				return SubTab
			end
			for _, Method in { "AddGroupbox", "AddLeftGroupbox", "AddRightGroupbox", "AddTabbox", "AddLeftTabbox", "AddRightTabbox", "UpdateWarningBox" } do
				Tab[Method] = function()
					error(string.format("Tab '%s' uses SubTabs, call %s on a subtab instead", Tab.Name, Method))
				end
			end
		else
			BuildPage(Tab)
		end
		if not ParentTab and not Library.ActiveTab then
			Tab:Show()
		end
		return Tab
	end

	function Window:AddTab(...)
		return CreateTab(nil, ...)
	end

	function Window:AddCategory(Name)
		TabCount += 1
		local Label = New("TextLabel", { Size = UDim2.new(1, 0, 0, 28), TextSize = 12, TextColor3 = "FaintColor", Text = Name, TextYAlignment = Enum.TextYAlignment.Bottom, LayoutOrder = TabCount, Visible = not Compact, Parent = TabHolder })
		Pad(Label, 11, 0, 0, 5)
		table.insert(SideLabels, Label)
	end

	function Window:AddKeyTab(...)
		local TabInfo = ReadTabInfo(...)
		TabInfo.Icon = TabInfo.Icon or "key"
		local Tab = setmetatable(CreateTabBase(TabInfo), BaseGroupbox)
		Tab.IsKeyTab, Tab.Tab = true, Tab
		local Page = Tab.Container
		local Scroll = New("ScrollingFrame", { Size = Scale(1, 1), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = Page })
		Pad(Scroll, 40, 20)
		List(Scroll, 10, nil, { HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center })
		Tab.Container = Scroll
		function Tab:AddKeyBox(Callback)
			assert(type(Callback) == "function", "Callback must be a function")
			local Row = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0.8, 0, 0, 36), Parent = Scroll })
			List(Row, 8, "X")
			local Input = New("TextBox", { BackgroundColor3 = "MainColor", Size = Scale(0, 1), PlaceholderText = "Key", ClipsDescendants = true, Parent = Row })
			Flex(Input)
			Pad(Input, 12, 0)
			Corner(Input, 0.6)
			Stroke(Input)
			local Button = New("TextButton", { BackgroundColor3 = "AccentColor", TextColor3 = "OnAccent", FontFace = "FontBold", Size = UDim2.new(0, 90, 1, 0), Text = "Submit", LayoutOrder = 1, Parent = Row })
			Corner(Button, 0.6)
			Button.MouseButton1Click:Connect(function()
				Library:SafeCallback(Callback, Input.Text)
			end)
		end
		local Hide = Tab.Hide
		function Tab:Hide()
			Hide(Tab)
			Page.Visible = false
		end
		local Show = Tab.Show
		function Tab:Show()
			Page.Visible = true
			Show(Tab)
		end
		if not Library.ActiveTab then
			Tab:Show()
		end
		return Tab
	end

	function Window:AddCustomTab(...)
		local Tab = CreateTabBase(ReadTabInfo(...))
		Tab.IsCustomTab = true
		if not Library.ActiveTab then
			Tab:Show()
		end
		return Tab.Container, Tab
	end

	-- Dialogs -------------------------------------------------------------------------------

	function Window:AddDialog(Idx, DialogInfo)
		if type(Idx) == "table" then
			Idx, DialogInfo = "Dialog", Idx
		end
		DialogInfo = Library:Validate(DialogInfo, { Title = "Dialog", Description = "", AutoDismiss = true, OutsideClickDismiss = true })
		if Library.Dialogues[Idx] then
			Library.Dialogues[Idx]:Dismiss()
		end
		CloseMenus()
		local Dim = New("TextButton", { BackgroundColor3 = "DarkColor", BackgroundTransparency = 1, Size = Scale(1, 1), ZIndex = 90, Parent = Main })
		Corner(Dim, 1)
		Tween(Dim, { BackgroundTransparency = 0.45 })
		local Frame = New("TextButton", {
			AnchorPoint = V2(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 12), Size = UDim2.new(1, -40, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = "CardColor", Parent = Dim,
		})
		New("UISizeConstraint", { MaxSize = V2(400, math.huge), Parent = Frame })
		Corner(Frame, 0.85)
		Stroke(Frame)
		Pad(Frame, 20, 18)
		List(Frame, 12)
		Tween(Frame, { Position = Scale(0.5, 0.5) }, Library.WindowAnimationInfo)

		local Head = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), Parent = Frame })
		List(Head, 9, "X")
		IconLabel(DialogInfo.Icon, 18, "AccentColor", { Visible = DialogInfo.Icon ~= nil, Parent = Head })
		local TitleLabel = New("TextLabel", {
			FontFace = "FontBold", TextSize = 17, Size = Scale(0, 1), Text = DialogInfo.Title, TextColor3 = DialogInfo.TitleColor or "FontColor",
			TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, Parent = Head,
		})
		Flex(TitleLabel)
		local TextLabel = New("TextLabel", {
			Size = Scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Text = DialogInfo.Description, LayoutOrder = 1,
			TextColor3 = DialogInfo.DescriptionColor or "SubColor", Visible = DialogInfo.Description ~= "", Parent = Frame,
		})
		local Container = Box(Frame, { LayoutOrder = 2 })
		List(Container, 9)
		local ButtonRow = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 3, Visible = false, Parent = Frame })
		List(ButtonRow, 8, "X", { HorizontalAlignment = Enum.HorizontalAlignment.Right })

		local Dialog = setmetatable({
			Destroyed = false, Elements = {}, DependencyBoxes = {}, Container = Container, OutsideClickDismiss = DialogInfo.OutsideClickDismiss,
			Holder = Dim, Buttons = {},
		}, BaseGroupbox)

		function Dialog:Resize() end
		function Dialog:SetTitle(Text)
			TitleLabel.Text = Text
		end
		function Dialog:SetDescription(Text)
			TextLabel.Text, TextLabel.Visible = Text, Text ~= ""
		end
		function Dialog:RemoveFooterButton(ButtonIdx)
			if Dialog.Buttons[ButtonIdx] then
				Dialog.Buttons[ButtonIdx].Frame:Destroy()
				Dialog.Buttons[ButtonIdx] = nil
			end
		end
		function Dialog:AddFooterButton(ButtonIdx, ButtonInfo)
			Dialog:RemoveFooterButton(ButtonIdx)
			local Variant = ButtonInfo.Variant or "Primary"
			local Back = Variant == "Primary" and "AccentColor" or Variant == "Destructive" and "DestructiveColor" or "MainColor"
			local Fore = Variant == "Primary" and "OnAccent" or Variant == "Destructive" and "WhiteColor" or "FontColor"
			local Button = New("TextButton", {
				BackgroundColor3 = Back, BackgroundTransparency = Variant == "Ghost" and 1 or 0, TextColor3 = Fore, AutomaticSize = Enum.AutomaticSize.X,
				Size = Scale(0, 1), Text = ButtonInfo.Title or tostring(ButtonIdx), LayoutOrder = ButtonInfo.Order or 0, Parent = ButtonRow,
			})
			Corner(Button, 0.6)
			Pad(Button, 16, 0)
			ButtonRow.Visible = true
			local Entry = { Frame = Button, Disabled = false }
			Dialog.Buttons[ButtonIdx] = Entry
			function Entry:SetDisabled(Disabled)
				Entry.Disabled = Disabled
				Button.TextTransparency = Disabled and 0.6 or 0
			end
			Button.MouseButton1Click:Connect(function()
				if Entry.Disabled or Dialog.Destroyed then
					return
				end
				if ButtonInfo.Callback then
					Library:SafeCallback(ButtonInfo.Callback, Dialog)
				end
				if DialogInfo.AutoDismiss then
					Dialog:Dismiss()
				end
			end)
			if ButtonInfo.WaitTime and ButtonInfo.WaitTime > 0 then
				Entry:SetDisabled(true)
				task.spawn(function()
					for Left = math.ceil(ButtonInfo.WaitTime), 1, -1 do
						Button.Text = string.format("%s (%d)", ButtonInfo.Title or tostring(ButtonIdx), Left)
						task.wait(1)
					end
					Button.Text = ButtonInfo.Title or tostring(ButtonIdx)
					Entry:SetDisabled(false)
				end)
			end
		end
		function Dialog:SetButtonDisabled(ButtonIdx, Disabled)
			if Dialog.Buttons[ButtonIdx] then
				Dialog.Buttons[ButtonIdx]:SetDisabled(Disabled)
			end
		end
		function Dialog:SetButtonOrder(ButtonIdx, Order)
			if Dialog.Buttons[ButtonIdx] then
				Dialog.Buttons[ButtonIdx].Frame.LayoutOrder = Order
			end
		end
		function Dialog:Dismiss()
			if Dialog.Destroyed then
				return
			end
			if Library.ActiveDialog == Dialog then
				Library.ActiveDialog = nil
			end
			if Library.Dialogues[Idx] == Dialog then
				Library.Dialogues[Idx] = nil
			end
			CloseMenus()
			for Index = #Dialog.Elements, 1, -1 do
				Dialog.Elements[Index]:Destroy()
			end
			Dialog.Destroyed = true
			Dim:Destroy()
		end
		Dim.MouseButton1Click:Connect(function()
			if Dialog.OutsideClickDismiss then
				Dialog:Dismiss()
			end
		end)
		for ButtonIdx, ButtonInfo in DialogInfo.FooterButtons or {} do
			Dialog:AddFooterButton(ButtonIdx, ButtonInfo)
		end
		Library.ActiveDialog, Library.Dialogues[Idx] = Dialog, Dialog
		return Dialog
	end

	-- Search --------------------------------------------------------------------------------

	local Results, ResultRows = {}, {}
	local SearchMenu

	local function FindMatches(Query)
		table.clear(Results)
		local function Visit(BoxObject, Path, Reveal)
			for _, Item in BoxObject.Elements or {} do
				if Item.Type == "Tabbox" then
					for _, SubTab in Item.List do
						Visit(SubTab, Path, function()
							Reveal()
							SubTab:Show()
						end)
					end
				elseif Item.Text and Item.Visible and Item.Type ~= "Divider" and #Results < 40 then
					local Plain = string.gsub(Item.Text, "<[^>]*>", "")
					local At = string.find(string.lower(Plain), Query, 1, true)
					if At then
						table.insert(Results, { Text = Plain, Path = Path, Item = Item, Reveal = Reveal, Rank = At })
					end
				end
			end
			for _, Depbox in BoxObject.DependencyBoxes or {} do
				if Depbox.Visible then
					Visit(Depbox, Path, Reveal)
				end
			end
		end
		local function VisitTab(Tab)
			for _, SubTab in Tab.SubTabs do
				VisitTab(SubTab)
			end
			for _, BoxObject in Tab.Boxes do
				local function Reveal()
					Tab:Show()
					if BoxObject.SetCollapsed then
						BoxObject:SetCollapsed(false, true)
					end
				end
				if BoxObject.Type == "Tabbox" then
					Visit({ Elements = { BoxObject } }, Tab.Name, Reveal)
				elseif BoxObject.Visible then
					Visit(BoxObject, Tab.Name .. "  ›  " .. BoxObject.Name, Reveal)
				end
			end
		end
		for _, Tab in Library.GlobalSearch and Window.TabList or { Library.ActiveTab } do
			if Tab.Visible then
				VisitTab(Tab)
			end
		end
		table.sort(Results, function(A, B)
			return A.Rank == B.Rank and A.Text < B.Text or A.Rank < B.Rank
		end)
	end

	local function OpenResult(Result)
		if not Result then
			return
		end
		SearchMenu:Close()
		SearchBox.Text = ""
		SearchBox:ReleaseFocus()
		Result.Reveal()
		task.wait() -- let the page lay out before scrolling to the element
		task.wait()
		local Holder, Scroll = Result.Item.Holder, Library.ActiveTab and (Library.ActiveTab.ActiveSubTab or Library.ActiveTab).Scroll
		if Scroll and Holder.Parent then
			Scroll.CanvasPosition += V2(0, Holder.AbsolutePosition.Y - Scroll.AbsolutePosition.Y - 70)
			local Glow = New("UIStroke", { Color = "AccentColor", Thickness = 2, Parent = Holder })
			Tween(Glow, { Transparency = 1 }, TweenInfo.new(1.4)).Completed:Once(function()
				Glow:Destroy()
			end)
		end
	end

	SearchMenu = CreatePopup(SearchHolder, {
		AlignRight = true, Size = Offset(290, 0),
		Build = function(Frame)
			Pad(Frame, 6)
			List(Frame, 2)
			for Index = 1, 7 do
				local Row = New("TextButton", { BackgroundColor3 = "CardColor", Size = UDim2.new(1, 0, 0, 40), LayoutOrder = Index, Parent = Frame })
				Corner(Row, 0.45)
				Hover(Row, "CardColor", "HoverColor")
				local Name = New("TextLabel", { Position = Offset(10, 4), Size = UDim2.new(1, -20, 0, 17), TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Row })
				local Path = New("TextLabel", { Position = Offset(10, 20), Size = UDim2.new(1, -20, 0, 14), TextSize = 11, TextColor3 = "FaintColor", TextTruncate = Enum.TextTruncate.AtEnd, Parent = Row })
				Row.MouseButton1Click:Connect(function()
					OpenResult(Results[Index])
				end)
				ResultRows[Index] = { Row = Row, Name = Name, Path = Path }
			end
		end,
	})

	function Library:UpdateSearch(Text)
		Library.SearchText = Text
		Library.Searching = string.match(Text, "%S") ~= nil
		if not Library.Searching then
			SearchMenu:Close()
			return
		end
		FindMatches(string.lower(string.match(Text, "^%s*(.-)%s*$")))
		SearchMenu:Open()
		for Index, Row in ResultRows do
			local Result = Results[Index]
			Row.Row.Visible = Result ~= nil or Index == 1
			Row.Name.Text = Result and Result.Text or "Nothing found"
			Row.Path.Text = Result and Result.Path or "Try another word"
		end
	end
	SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		Library:UpdateSearch(SearchBox.Text)
	end)
	SearchBox.Focused:Connect(function()
		Tween(SearchStroke, { Color = "AccentColor" })
	end)
	SearchBox.FocusLost:Connect(function(Enter)
		Tween(SearchStroke, { Color = "OutlineColor" })
		if Enter then
			OpenResult(Results[1])
		end
	end)

	-- Show and hide -------------------------------------------------------------------------

	-- Opening and closing fade the window and scale it around its center. Fading everything at once
	-- needs a CanvasGroup, which blurs text, so the window only sits in one while it is moving.
	local Group, GroupScale, Motion
	local function EndMotion()
		Motion = nil
		if Group then
			Library.MovingWindow = true
			Main.Parent = ScreenGui
			Library.MovingWindow = false
			Group:Destroy()
			Group, GroupScale = nil, nil
		end
	end
	function Window:Animate(Opening, OnDone)
		if not Library.Animations.ToggleWindow then
			EndMotion()
			Main.Visible = Opening
			if OnDone then
				OnDone()
			end
			return
		end
		local This = {}
		Motion = This -- a newer animation takes over from wherever this one is
		Main.Visible = true
		if not Group then
			local Middle = (Main.AbsolutePosition - ScreenGui.AbsolutePosition + Main.AbsoluteSize / 2) / ScreenGui.AbsoluteSize
			Group = New("CanvasGroup", {
				BackgroundTransparency = 1, Size = Scale(1, 1), AnchorPoint = Middle, Position = Scale(Middle.X, Middle.Y),
				GroupTransparency = Opening and 1 or 0, Parent = ScreenGui,
			})
			GroupScale = New("UIScale", { Scale = Opening and 0.9 or 1, Parent = Group })
			Library.MovingWindow = true
			Main.Parent = Group
			Library.MovingWindow = false
		end
		task.spawn(function()
			if Opening then
				RunService.Heartbeat:Wait() -- do not lose the start of the animation to a slow first frame
			end
			if Motion ~= This or not Group.Parent then
				return
			end
			local Info2 = Opening and Library.WindowAnimationInfo or Library.WindowCloseInfo
			Tween(GroupScale, { Scale = Opening and 1 or 0.93 }, Info2)
			Tween(Group, { GroupTransparency = Opening and 0 or 1 }, Info2)
			task.wait(Info2.Time)
			if Motion == This then
				Main.Visible = Opening
				EndMotion()
				if OnDone then
					OnDone()
				end
			end
		end)
	end

	function Window:Toggle(Value)
		if Library.Unloaded or (Library.ActiveLoading and (Value == true or not Library.Toggled)) then
			return
		end
		if type(Value) ~= "boolean" then
			Value = not Library.Toggled
		end
		if Value == Library.Toggled then
			return
		end
		Library.Toggled = Value
		if Info.UnlockMouseWhileOpen then
			ModalElement.Modal = Value
		end
		if Value then
			if not Library.IsMobile then
				BindCursor()
			end
			if Library.ActiveTab and Library.ActiveTab.OnShow then
				task.spawn(Library.ActiveTab.OnShow)
			end
		else
			CloseMenus()
			TooltipLabel.Visible = false
			RestoreMouse()
		end
		Window:Animate(Value)
	end
	function Library:Toggle(Value)
		return Window:Toggle(Value)
	end

	Library:GiveSignal(UserInputService.InputBegan:Connect(function(Input)
		if Library.Unloaded then
			return
		end
		if Input.KeyCode == Enum.KeyCode.Escape then
			if UserInputService:GetFocusedTextBox() then
				UserInputService:GetFocusedTextBox():ReleaseFocus()
			elseif Library.ActiveDialog and Library.ActiveDialog.OutsideClickDismiss then
				Library.ActiveDialog:Dismiss()
			else
				CloseMenus(OpenPopups[#OpenPopups - 1])
			end
		elseif Library.IsPicking or UserInputService:GetFocusedTextBox() then
			return
		elseif Input.KeyCode == Library.ToggleKeybind then
			Library:Toggle()
		elseif Input.KeyCode == Enum.KeyCode.K and Library.Toggled and not Info.DisableSearch and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			task.defer(SearchBox.CaptureFocus, SearchBox)
		end
	end))
	Library:GiveSignal(UserInputService.WindowFocused:Connect(function()
		Library.IsRobloxFocused = true
	end))
	Library:GiveSignal(UserInputService.WindowFocusReleased:Connect(function()
		Library.IsRobloxFocused = false
	end))

	if Library.IsMobile and Info.ShowMobileButtons then
		local Right = Info.MobileButtonsSide == "Right"
		local Open = Library:AddDraggableImageButton("menu", 22, function()
			Library:Toggle()
		end)
		local Lock = Library:AddDraggableButton("Lock", function(Self)
			Library.CantDragForced = not Library.CantDragForced
			Self:SetText(Library.CantDragForced and "Unlock" or "Lock")
		end)
		for Index, Button in { Open.Button, Lock.Button } do
			Button.AnchorPoint = V2(Right and 1 or 0, 0)
			Button.Position = UDim2.new(Right and 1 or 0, (Right and -1 or 1) * (12 + (Index - 1) * 52), 0, 12)
		end
	end

	Window:SetAlwaysOnTop(Info.AlwaysOnTop)
	if Info.Theme then
		Library:SetTheme(Info.Theme, true)
	elseif Info.BackgroundImage then
		Library:SetBackgroundImage(Info.BackgroundImage)
	end
	if Info.Glass then
		Library:SetGlass(true)
	end
	Library:UpdateColorsUsingRegistry() -- shares the theme even when none was picked
	Library.AddHomePage(Window)
	if Info.Home then
		Window:AddHomeTab(type(Info.Home) == "table" and Info.Home or {})
	end
	if Info.AutoShow and not Library.ActiveLoading then
		task.spawn(Library.Toggle, Library, true)
	end
	return Window
end


--// 11. Home page \\------------------------------------------------------------------------

--[[
	Window:AddHomeTab({
		Discord = "invite",                    -- code or full link
		SupportedExecutors = { "Name", ... },  -- leave out to skip the check
		Changelog = { { Title = "v1.2", Text = "What changed" } },
		Buttons = { { Text = "Website", Icon = "globe", Callback = function() end } },
	})
]]
function Library.AddHomePage(Window)
	function Window:AddHomeTab(Info)
		Info = Info or {}
		local Tab = Window:AddTab({ Name = Info.Name or "Home", Icon = Info.Icon or "house", Order = Info.Order or -1 })

		-- Welcome banner
		local Banner = Box(Tab.Scroll, { BackgroundTransparency = CardAlpha, BackgroundColor3 = "CardColor" })
		Banner.LayoutOrder = 0
		Corner(Banner, 0.75)
		Stroke(Banner)
		local Glow = New("Frame", { BackgroundColor3 = "AccentColor", BackgroundTransparency = 0.82, Size = Scale(1, 1), ZIndex = 0, Parent = Banner })
		Corner(Glow, 0.75)
		New("UIGradient", { Rotation = 20, Transparency = NumberSequence.new(0, 1), Parent = Glow })
		local Row = Box(Banner)
		Pad(Row, 18, 16)
		List(Row, 16, "X")
		local Avatar = New("ImageLabel", {
			BackgroundTransparency = 0, BackgroundColor3 = "MainColor", Size = Offset(68, 68),
			Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", LocalPlayer.UserId), Parent = Row,
		})
		Corner(Avatar, 0, UDim.new(1, 0))
		Stroke(Avatar, "AccentColor", 0.2).Thickness = 2
		local Text = Box(Row, { Size = UDim2.new(), LayoutOrder = 1 })
		Flex(Text)
		List(Text, 3)
		local Hour = tonumber(os.date("%H")) or 12
		local Greeting = Hour < 5 and "Good night" or Hour < 12 and "Good morning" or Hour < 18 and "Good afternoon" or "Good evening"
		New("TextLabel", {
			FontFace = "FontBold", TextSize = 21, Size = UDim2.new(1, 0, 0, 25), RichText = false, TextTruncate = Enum.TextTruncate.AtEnd,
			Text = string.format("%s, %s", Greeting, LocalPlayer.DisplayName), Parent = Text,
		})
		New("TextLabel", {
			TextColor3 = "SubColor", Size = UDim2.new(1, 0, 0, 17), TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, Parent = Text,
			Text = string.format("@%s", LocalPlayer.Name),
		})
		local Joined = os.date("%d %b %Y", os.time() - LocalPlayer.AccountAge * 86400)
		New("TextLabel", {
			TextColor3 = "FaintColor", TextSize = 12, Size = UDim2.new(1, 0, 0, 15), TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 2, Parent = Text,
			Text = string.format("Joined Roblox %s  ·  ID %d", Joined, LocalPlayer.UserId),
		})

		-- A groupbox whose rows are "name ... value"
		local function StatRow(Group, Name)
			local Label = Group:AddLabel(Name)
			local Value = New("TextLabel", {
				AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1), TextColor3 = "SubColor", Text = "...", Parent = Label.AddonHolder,
			})
			return function(NewText)
				Value.Text = tostring(NewText)
			end
		end
		local function Group(Name, Icon, Side)
			return Tab:AddGroupbox({ Name = Name, IconName = Icon, Side = Side, DisableCollapsing = true, PopOut = false })
		end

		local Friends = Group("Friends", "users", 1)
		local SetInServer, SetOnline = StatRow(Friends, "In this server"), StatRow(Friends, "Online")
		local SetOffline, SetTotal = StatRow(Friends, "Offline"), StatRow(Friends, "Total")

		local Server = Group("Server", "server", 2)
		local SetPlayers, SetPing = StatRow(Server, "Players"), StatRow(Server, "Ping")
		local SetFps, SetUptime = StatRow(Server, "FPS"), StatRow(Server, "Time in server")

		if Info.Discord then
			local Code = string.match(Info.Discord, "([%w%-_]+)/?$") or Info.Discord
			local Link = "https://discord.gg/" .. Code
			local Discord = Group("Discord", "message-circle", 1)
			Discord:AddLabel(Info.DiscordText or "Join for updates, support and new scripts.", true)
			Discord:AddButton({ Text = "Copy invite", Icon = "link", Func = function()
				if setclipboard then
					setclipboard(Link)
					Library:Success("Invite copied", Link, 3)
				else
					Library:Info("Discord invite", Link, 8)
				end
			end })
			-- Opens the invite in the Discord desktop app when the executor allows web requests.
			local Request = (syn and syn.request) or (http and http.request) or http_request or request
			if Request then
				Discord:AddButton({ Text = "Open in Discord", Icon = "message-circle", Func = function()
					local Success = pcall(Request, {
						Url = "http://127.0.0.1:6463/rpc?v=1", Method = "POST",
						Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
						Body = HttpService:JSONEncode({ cmd = "INVITE_BROWSER", nonce = HttpService:GenerateGUID(false), args = { code = Code } }),
					})
					if not Success then
						Library:Error("Discord did not answer", "Copy the invite and open it yourself.", 4)
					end
				end })
			end
		end

		local Client = Group("Client", "monitor", 2)
		local Identify = identifyexecutor or getexecutorname
		local Success, Executor = pcall(function()
			return (Identify())
		end)
		Executor = Success and type(Executor) == "string" and Executor or RunService:IsStudio() and "Roblox Studio" or "Unknown"
		StatRow(Client, "Executor")(Executor)
		if type(Info.SupportedExecutors) == "table" then
			local Supported = false
			for _, Name in Info.SupportedExecutors do
				Supported = Supported or string.find(string.lower(Executor), string.lower(Name), 1, true) ~= nil
			end
			StatRow(Client, "Status")(Supported and '<font color="#52d68c">Supported</font>' or '<font color="#ffb84c">Not tested</font>')
		end
		local SetGame = StatRow(Client, "Game")
		SetGame(game.PlaceId)

		local Actions = Group("Quick actions", "rocket", 2)
		Actions:AddButton({ Text = "Rejoin", Icon = "refresh-cw", DoubleClick = true, Func = function()
			if #game.JobId > 0 then
				TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
			end
		end }):AddButton({ Text = "Copy job ID", Icon = "copy", Func = function()
			if setclipboard then
				setclipboard(game.JobId)
				Library:Success("Job ID copied", nil, 3)
			end
		end })
		for _, Button in Info.Buttons or {} do
			Actions:AddButton(Button)
		end

		if Info.Changelog and #Info.Changelog > 0 then
			local Log = Group("What's new", "scroll-text", 1)
			for _, Entry in Info.Changelog do
				Log:AddParagraph(Entry.Title, Entry.Text or Entry.Content or Entry.Description)
			end
		end

		-- Live numbers. They only update while this page is on screen.
		local FriendIds, FriendTotal
		local function RefreshFriends()
			if not FriendIds then
				local Loaded = pcall(function()
					local Ids, Total = {}, 0
					local PagesObject = Players:GetFriendsAsync(LocalPlayer.UserId)
					while true do
						for _, Friend in PagesObject:GetCurrentPage() do
							Ids[Friend.Id], Total = true, Total + 1
						end
						if PagesObject.IsFinished then
							break
						end
						PagesObject:AdvanceToNextPageAsync()
					end
					FriendIds, FriendTotal = Ids, Total
				end)
				if not Loaded then
					for _, Set in { SetInServer, SetOnline, SetOffline, SetTotal } do
						Set("Unavailable")
					end
					return
				end
			end
			local Here = 0
			for _, Player in Players:GetPlayers() do
				Here += FriendIds[Player.UserId] and 1 or 0
			end
			SetInServer(Here)
			SetTotal(FriendTotal)
			local Success2, Online = pcall(function()
				return #LocalPlayer:GetFriendsOnlineAsync(200)
			end)
			SetOnline(Success2 and Online or "Unavailable")
			SetOffline(Success2 and math.max(FriendTotal - Online, 0) or "Unavailable")
		end

		task.spawn(function()
			local Found, Product = pcall(function()
				return Service("MarketplaceService"):GetProductInfoAsync(game.PlaceId)
			end)
			if Found and Product and not Library.Unloaded then
				SetGame(#Product.Name > 26 and string.sub(Product.Name, 1, 24) .. "..." or Product.Name)
			end
		end)

		local Frames, Updating, LastFriends = 0, false, -math.huge
		Library:GiveSignal(RunService.RenderStepped:Connect(function()
			Frames += 1
		end))
		function Tab.OnShow()
			if Updating then
				return
			end
			Updating = true
			local Last, Count = os.clock(), Frames
			while not Library.Unloaded and Library.ActiveTab == Tab and Library.Toggled do
				if os.clock() - LastFriends > 60 then
					LastFriends = os.clock()
					task.spawn(RefreshFriends)
				end
				SetPlayers(string.format("%d / %d", #Players:GetPlayers(), Players.MaxPlayers))
				local Success3, Ping = pcall(function()
					return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
				end)
				SetPing(Success3 and math.round(Ping) .. " ms" or math.round(LocalPlayer:GetNetworkPing() * 2000) .. " ms")
				local Seconds = math.floor(time())
				SetUptime(string.format("%02d:%02d:%02d", Seconds // 3600, Seconds // 60 % 60, Seconds % 60))
				task.wait(1)
				local Now = os.clock()
				if not Library.Unloaded then
					SetFps(math.round((Frames - Count) / (Now - Last)))
				end
				Last, Count = Now, Frames
			end
			Updating = false
		end

		if Library.ActiveTab ~= Tab and Info.Select ~= false then
			Tab:Show()
		elseif Library.Toggled then
			task.spawn(Tab.OnShow)
		end
		return Tab
	end
	Window.CreateHomeTab = Window.AddHomeTab
end

-- Settings: a row that changes the key that opens and closes the menu. The choice is
-- remembered in Kovarite/menu-key.json, so it is still there next time.
local MENU_KEY_FILE = "Kovarite/menu-key.json"

function BaseGroupbox:AddMenuKey(Text)
	local Current = Library.ToggleKeybind
	local Last = { typeof(Current) == "EnumItem" and Current.Name or "RightControl", {} }
	pcall(function()
		local Saved = isfile(MENU_KEY_FILE) and HttpService:JSONDecode(readfile(MENU_KEY_FILE))
		if Saved and Enum.KeyCode[Saved.Key] then
			Last = { Saved.Key, Saved.Modifiers or {} }
		end
	end)

	local Label = self:AddLabel(Text or "Toggle UI key")
	Label:AddKeyPicker("MenuKeybind", {
		Default = Last[1], DefaultModifiers = Last[2], Mode = "Toggle", Modes = { "Toggle" }, NoUI = true,
		Text = "Toggle UI", Blacklisted = { "MB1", "MB2", "MB3" },
	})
	local Picker = Options.MenuKeybind
	Library.ToggleKeybind = Picker
	Picker:OnChanged(function()
		if Picker.Value == "None" then -- without a key the menu could never be opened again
			Picker:SetValue({ Last[1], "Toggle", Last[2] })
			return
		end
		if Picker.Value == Last[1] and table.concat(Picker.Modifiers) == table.concat(Last[2]) then
			return
		end
		Last = { Picker.Value, table.clone(Picker.Modifiers) }
		pcall(function()
			if not isfolder("Kovarite") then
				makefolder("Kovarite")
			end
			writefile(MENU_KEY_FILE, HttpService:JSONEncode({ Key = Last[1], Modifiers = Last[2] }))
		end)
	end)
	return Label
end

--// 12. Loading screen \\-------------------------------------------------------------------

function Library:CreateLoading(Info)
	Info = Library:Validate(Info, {
		Title = "Kovarite", IconSize = Offset(28, 28), LoadingIcon = "loader-circle", LoadingIconTweenTime = 1, CurrentStep = 0, TotalSteps = 10,
		ShowSidebar = false, WindowWidth = 450, WindowHeight = 275, ContentWidth = 450, SidebarWidth = 250,
	})
	local Loading = {
		CurrentStep = Info.CurrentStep, TotalSteps = Info.TotalSteps, ShowSidebar = Info.ShowSidebar, IsError = false, Destroyed = false,
		AutoResizeHeight = Info.AutoResizeHeight == true, AlwaysOnTop = Info.AlwaysOnTop ~= false, ScreenGui = ScreenGui,
		WindowWidth = Info.WindowWidth, WindowHeight = Info.WindowHeight, BaseWindowHeight = Info.WindowHeight, WindowErrorHeight = Info.WindowHeight,
		ContentWidth = Info.ContentWidth, SidebarWidth = Info.SidebarWidth,
	}
	if Library.Toggled then
		Library:Toggle(false)
	end
	Library.ActiveLoading = Loading

	local Frame = New("Frame", { AnchorPoint = V2(0.5, 0.5), Position = Scale(0.5, 0.5), BackgroundColor3 = "BackgroundColor", Active = true, ZIndex = 60, Parent = ScreenGui })
	Corner(Frame, 1)
	Stroke(Frame)
	AddScale(Frame)
	local Content = New("Frame", { BackgroundTransparency = 1, Parent = Frame })

	local Head = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 54), Active = true, Parent = Content })
	Pad(Head, 18, 0)
	List(Head, 10, "X")
	IconLabel(Info.Icon or "kovarite", 28, Info.Icon and Color3.new(1, 1, 1) or "FontColor", { Size = Info.IconSize, Parent = Head })
	local Title = New("TextLabel", { FontFace = "FontBold", TextSize = 17, Size = Scale(0, 1), Text = Info.Title, LayoutOrder = 1, Parent = Head })
	Flex(Title)
	Library:MakeDraggable(Frame, Head, true)

	local function Page(Visible)
		local Object = New("Frame", { BackgroundTransparency = 1, Position = Offset(0, 54), Size = UDim2.new(1, 0, 1, -54), Visible = Visible, Parent = Content })
		Pad(Object, 26, 0, 26, 26)
		List(Object, 10, nil, { HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center })
		return Object
	end
	local function Centered(Parent, Order, Props)
		return Apply(New("TextLabel", {
			Size = Scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = Order, Parent = Parent,
		}), Props or {})
	end

	local Progress = Page(true)
	local Spinner = TurningIcon(Info.LoadingIcon, 38, "AccentColor", { Parent = Progress })
	if Info.LoadingIconColor then
		Apply(Spinner, { ImageColor3 = Info.LoadingIconColor })
	end
	local Message = Centered(Progress, 1, { FontFace = "FontBold", TextSize = 16, Visible = false })
	local Description = Centered(Progress, 2, { TextColor3 = "SubColor", Visible = false })
	local Track = New("Frame", { BackgroundColor3 = "TrackColor", Size = UDim2.new(1, 0, 0, 6), LayoutOrder = 3, Parent = Progress })
	Corner(Track, 0, UDim.new(1, 0))
	local Fill = New("Frame", { BackgroundColor3 = "AccentColor", Size = Scale(0, 1), Parent = Track })
	Corner(Fill, 0, UDim.new(1, 0))
	local StepLabel = Centered(Progress, 4, { TextSize = 12, TextColor3 = "FaintColor" })

	local ErrorPage = Page(false)
	IconLabel("circle-alert", 34, "RedColor", { Parent = ErrorPage })
	local ErrorLabel = Centered(ErrorPage, 1)
	local ErrorButtons = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 2, Visible = false, Parent = ErrorPage })
	List(ErrorButtons, 8, "X", { HorizontalAlignment = Enum.HorizontalAlignment.Center })

	local SideFrame = New("ScrollingFrame", {
		AnchorPoint = V2(1, 0), Position = Scale(1, 0), BackgroundTransparency = 0.5, BackgroundColor3 = "SideColor", AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = Frame,
	})
	Corner(SideFrame, 1)
	Pad(SideFrame, 16)
	List(SideFrame, 9)
	local SideTab = { Elements = {}, DependencyBoxes = {}, DependencyGroupboxes = {}, Tabboxes = {}, Boxes = {}, Sides = { SideFrame, SideFrame } }
	Loading.Sidebar = setmetatable({
		Elements = SideTab.Elements, DependencyBoxes = SideTab.DependencyBoxes, Tabboxes = SideTab.Tabboxes, BoxHolder = SideFrame,
		Holder = SideFrame, Container = SideFrame, Tab = SideTab,
	}, BaseGroupbox)

	function Loading:UpdateLayout()
		local Side = Loading.ShowSidebar and not Loading.IsError and Loading.SidebarWidth or 0
		Frame.Size = Offset((Side > 0 and Loading.ContentWidth or Loading.WindowWidth) + Side, Loading.WindowHeight)
		Content.Size = UDim2.new(1, -Side, 1, 0)
		SideFrame.Size, SideFrame.Visible = UDim2.new(0, Side, 1, 0), Side > 0
	end
	function Loading:RecalculateLoadingHeight() end
	function Loading:RecalculateErrorHeight() end
	function Loading:SetMessage(Text)
		Message.Text, Message.Visible = Text, Text ~= ""
	end
	function Loading:SetDescription(Text)
		Description.Text, Description.Visible = Text, Text ~= ""
	end
	function Loading:SetLoadingIcon(Icon)
		UseIcon(Spinner, Icon)
	end
	function Loading:SetLoadingIconTweenTime(Time)
		Info.LoadingIconTweenTime = Time
	end
	function Loading:SetLoadingIconColor(NewColor)
		Apply(Spinner, { ImageColor3 = NewColor })
	end
	function Loading:SetCurrentStep(Step)
		Loading.CurrentStep = math.clamp(Step, 0, Loading.TotalSteps)
		StepLabel.Text = string.format("%d / %d", Loading.CurrentStep, Loading.TotalSteps)
		Tween(Fill, { Size = Scale(Loading.CurrentStep / math.max(Loading.TotalSteps, 1), 1) })
	end
	function Loading:SetTotalSteps(Steps)
		Loading.TotalSteps = Steps
		Loading:SetCurrentStep(Loading.CurrentStep)
	end
	for _, Name in { "WindowHeight", "WindowWidth", "ContentWidth", "SidebarWidth" } do
		Loading["Set" .. Name] = function(_, Value)
			Loading[Name] = Value
			Loading:UpdateLayout()
		end
	end
	function Loading:ShowSidebarPage(Show)
		Loading.ShowSidebar = Show
		Loading:UpdateLayout()
	end
	function Loading:ShowErrorPage(Enabled)
		Loading.IsError = Enabled
		Progress.Visible, ErrorPage.Visible = not Enabled, Enabled
		Loading:UpdateLayout()
	end
	function Loading:SetErrorMessage(Text)
		ErrorLabel.Text = Text
	end
	function Loading:SetErrorButtons(ButtonsInfo)
		for _, Child in ErrorButtons:GetChildren() do
			if Child:IsA("TextButton") then
				Child:Destroy()
			end
		end
		ErrorButtons.Visible = next(ButtonsInfo) ~= nil
		for Name, ButtonInfo in ButtonsInfo do
			local Variant = ButtonInfo.Variant or "Primary"
			local Button = New("TextButton", {
				AutomaticSize = Enum.AutomaticSize.X, Size = Scale(0, 1), Text = ButtonInfo.Title or Name, LayoutOrder = ButtonInfo.Order or 0,
				BackgroundColor3 = Variant == "Primary" and "AccentColor" or Variant == "Destructive" and "DestructiveColor" or "MainColor",
				TextColor3 = Variant == "Primary" and "OnAccent" or "FontColor", Parent = ErrorButtons,
			})
			Pad(Button, 16, 0)
			Corner(Button, 0.6)
			Button.MouseButton1Click:Connect(function()
				Library:SafeCallback(ButtonInfo.Callback, Loading)
			end)
		end
	end
	function Loading:Destroy()
		if Loading.Destroyed then
			return
		end
		Loading.Destroyed = true
		Library.ActiveLoading = nil
		Frame:Destroy()
		if Library.Window and not Library.Unloaded then
			Library:Toggle(true)
		end
	end
	Loading.Continue = Loading.Destroy

	task.spawn(function()
		while not Loading.Destroyed and not Library.Unloaded do
			Spinner.Rotation = 0
			Tween(Spinner, { Rotation = -360 }, TweenInfo.new(math.max(Info.LoadingIconTweenTime, 0.1), Enum.EasingStyle.Linear))
			task.wait(math.max(Info.LoadingIconTweenTime, 0.1))
		end
	end)
	Loading:SetCurrentStep(Loading.CurrentStep)
	Loading:UpdateLayout()
	return Loading
end

--// Key screen \\--------------------------------------------------------------------------

local KeyMessages = {
	KEY_INVALID = "That key isn't valid. Check it and try again.",
	KEY_EXPIRED = "That key has expired. Get a new one.",
	KEY_INVALIDATED = "That key was disabled or already used. Get a new one.",
	HWID_MISMATCH = "That key belongs to another device. Ask for a HWID reset.",
	HWID_BANNED = "This device is blocked.",
	SERVICE_MISMATCH = "That key is for a different script.",
	SERVICE_NOT_FOUND = "The key service isn't set up correctly. Tell the script owner.",
	PREMIUM_REQUIRED = "This script needs a premium key.",
	TIER_MINIMUM_NOT_SATISFIED = "This script needs a higher tier key.",
	DISCORD_REDEEM_REQUIRED = "Redeem this key in the Discord server first.",
	DISCORD_USER_BANNED = "Your Discord account is blocked.",
	["http 400"] = "The key service isn't set up correctly. Tell the script owner.",
	["http 403"] = "This device is blocked.",
	["http 429"] = "Too many tries. Wait a moment.",
	RATE_LIMITTED = "Too many tries. Wait a moment.", -- spelled like this by Junkie
}
local DeadKeys = { KEY_INVALID = true, KEY_EXPIRED = true, KEY_INVALIDATED = true }
local NO_ANSWER = "Couldn't reach the key service. Try again."

-- Check(Key) -> accepted, error code. GetLink() -> link, error code.
local function JunkieKeys(Config)
	assert(Config.Service and Config.Identifier, "AskKey: Junkie needs Service and Identifier")
	local Junkie
	local function Load()
		if not Junkie then
			local Sdk = loadstring(game:HttpGet("https://jnkie.com/sdk/library.lua"))()
			Sdk.service, Sdk.identifier, Sdk.provider = Config.Service, tostring(Config.Identifier), Config.Provider
			Junkie = Sdk
		end
		return Junkie
	end
	return function(Key)
		local Result = Load().check_key(Key)
		-- A one-time key can only be checked once. Junkie's own loader still decides if it may run.
		return Result.valid == true or Result.error == "ALREADY_USED", Result.error
	end, Config.Provider and function()
		return Load().get_key_link()
	end or nil
end

-- Shows a key screen and waits. Returns the accepted key, or nil if the player closed it.
function Library:AskKey(Info)
	Info = Library:Validate(Info, { Title = "Kovarite", Text = "Enter your key to continue.", SaveKey = true })
	local Check, GetLink = Info.Check, Info.GetLink
	if Info.Junkie then
		Check, GetLink = JunkieKeys(Info.Junkie)
	end
	assert(type(Check) == "function", "AskKey needs Junkie = { ... } or a Check function")

	local Name = string.gsub(tostring(Info.Junkie and Info.Junkie.Service or Info.Title), "[^%w_%-]", "_")
	local File = "Kovarite/keys/" .. Name .. ".txt"
	local function Save(Key)
		pcall(function()
			for _, Folder in { "Kovarite", "Kovarite/keys" } do
				if not isfolder(Folder) then
					makefolder(Folder)
				end
			end
			writefile(File, Key)
		end)
	end
	local function Try(Key)
		local Success, Accepted, Code = pcall(Check, Key)
		if not Success then
			warn("[Kovarite] key check failed: " .. tostring(Accepted))
			return false, NO_ANSWER
		end
		if Accepted then
			return true
		end
		if Code and not KeyMessages[Code] then
			warn("[Kovarite] key check: " .. tostring(Code))
		end
		return false, KeyMessages[Code] or (Info.Junkie and NO_ANSWER) or Code or KeyMessages.KEY_INVALID, Code
	end

	-- A key that is already set, or the one from last time, skips the screen.
	local Problem
	local Preset = getgenv().SCRIPT_KEY
	if type(Preset) == "string" and Preset ~= "" and Try(Preset) then
		return Preset
	end
	if Info.SaveKey then
		local Read, Saved = pcall(function()
			return isfile(File) and readfile(File)
		end)
		if Read and Saved and Saved ~= "" and Saved ~= Preset then
			local Accepted, Text, Code = Try(Saved)
			if Accepted then
				return Saved
			end
			Problem = Text
			if DeadKeys[Code] then
				Save("")
			end
		end
	end
	if Info.Theme then
		Library:SetTheme(Info.Theme, true)
	end

	local Done, Accepted, Busy = false, nil, false
	local Frame = New("Frame", {
		Name = "KeyScreen", AnchorPoint = V2(0.5, 0.5), Position = Scale(0.5, 0.5), Size = UDim2.new(1, -24, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = "BackgroundColor", BackgroundTransparency = PopupAlpha, Active = true, ZIndex = 60, Parent = ScreenGui,
	})
	FollowTheme(Frame)
	Glow(Frame, "DarkColor", 20, 0.4)
	Corner(Frame, 1)
	Stroke(Frame)
	AddScale(Frame)
	Pad(Frame, 20, 16, 20, 20)
	New("UISizeConstraint", { MaxSize = V2(400, math.huge), Parent = Frame })
	List(Frame, 12)

	local Head = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32), Active = true, Parent = Frame })
	List(Head, 10, "X")
	IconLabel(Info.Icon or "kovarite", 28, Info.Icon and Color3.new(1, 1, 1) or "FontColor", { Parent = Head })
	Flex(New("TextLabel", { FontFace = "FontBold", TextSize = 17, Size = Scale(0, 1), Text = Info.Title, LayoutOrder = 1, Parent = Head }))
	local Close = New("TextButton", { Name = "Close", BackgroundTransparency = 1, Size = Offset(28, 28), Text = "", LayoutOrder = 2, Parent = Head })
	IconLabel("x", 18, "SubColor", { AnchorPoint = V2(0.5, 0.5), Position = Scale(0.5, 0.5), Parent = Close })
	Library:MakeDraggable(Frame, Head, true)

	local function Line(Order, Text, Key)
		return New("TextLabel", {
			Size = Scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Text = Text, TextColor3 = Key, LayoutOrder = Order, Parent = Frame,
		})
	end
	Line(1, Info.Text, "SubColor")
	local Field = New("Frame", { BackgroundColor3 = "MainColor", BackgroundTransparency = FieldAlpha, Size = UDim2.new(1, 0, 0, 38), LayoutOrder = 2, Parent = Frame })
	Corner(Field, 0.6)
	Stroke(Field)
	local KeyBox = New("TextBox", {
		Name = "KeyBox", BackgroundTransparency = 1, Position = Offset(12, 0), Size = UDim2.new(1, -24, 1, 0), Text = "", PlaceholderText = "Paste your key here",
		ClearTextOnFocus = false, ClipsDescendants = true, Parent = Field,
	})
	local Status = Line(3, "", "SubColor")
	Status.Name = "Status"
	local function Say(Text, Bad)
		Status.Text, Status.Visible = Text, Text ~= ""
		Apply(Status, { TextColor3 = Bad and "RedColor" or "SubColor" })
	end
	Say(Problem or "", true)

	local Row = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36), LayoutOrder = 4, Parent = Frame })
	List(Row, 10, "X")
	local function RowButton(Order, Text, Main)
		local Button = New("TextButton", {
			Name = Text, Size = Scale(0, 1), Text = Text, BackgroundColor3 = Main and "AccentColor" or "MainColor", TextColor3 = Main and "OnAccent" or "FontColor",
			LayoutOrder = Order, Parent = Row,
		})
		Corner(Button, 0.6)
		if Main then
			Glow(Button, "AccentColor", 14, 0.6)
		else
			Stroke(Button)
		end
		Flex(Button)
		return Button
	end
	-- One request at a time, however often the buttons are pressed.
	local function Run(Text, Func)
		if Busy or Done then
			return
		end
		Busy = true
		Say(Text)
		Func()
		Busy = false
	end

	if GetLink then
		RowButton(1, "Get key").MouseButton1Click:Connect(function()
			Run("Getting your link...", function()
				local Success, Link, Code = pcall(GetLink)
				if Done then
					return
				end
				if not Success or type(Link) ~= "string" then
					warn("[Kovarite] key link failed: " .. tostring(Success and Code or Link))
					return Say(KeyMessages[Code] or "Couldn't get a link. Try again.", true)
				end
				if setclipboard and pcall(setclipboard, Link) then
					Say("Link copied. Open it in your browser, then paste your key here.")
				else
					KeyBox.Text = Link
					Say("Copy this link into your browser, then paste your key here.")
				end
			end)
		end)
	end
	local function Submit()
		local Key = string.match(KeyBox.Text, "^%s*(.-)%s*$")
		if Key == "" then
			return Say("Paste your key first.", true)
		end
		Run("Checking your key...", function()
			local Good, Text = Try(Key)
			if Done then
				return
			end
			if not Good then
				return Say(Text, true)
			end
			if Info.SaveKey then
				Save(Key)
			end
			Accepted, Done = Key, true
		end)
	end
	RowButton(2, "Continue", true).MouseButton1Click:Connect(Submit)
	KeyBox.FocusLost:Connect(function(Enter)
		if Enter then
			Submit()
		end
	end)
	Close.MouseButton1Click:Connect(function()
		Done = true
	end)

	local WasModal = ModalElement.Modal
	ModalElement.Modal = true -- frees the mouse in first person games
	repeat
		task.wait()
	until Done or Library.Unloaded
	Done = true
	if not Library.Unloaded then
		ModalElement.Modal = WasModal
		Frame:Destroy()
	end
	return Accepted
end

--// Supported executors \\-----------------------------------------------------------------

function Library:GetExecutor()
	local Identify = identifyexecutor or getexecutorname
	local Success, Name = pcall(function()
		return (Identify())
	end)
	return Success and type(Name) == "string" and Name ~= "" and Name or "Unknown"
end

-- Shows a warning when the player's executor is not in the list. Returns whether it is supported.
-- "I understand" closes it. "Ignore" also stops it from coming back for this executor.
function Library:CheckExecutor(Info)
	Info = Library:Validate(Info, { Title = "Unsupported executor", Supported = {}, Wait = false })
	local Executor = Library:GetExecutor()
	for _, Name in Info.Supported do
		if string.find(string.lower(Executor), string.lower(Name), 1, true) then
			return true
		end
	end
	local File = "Kovarite/ignored-executor.txt"
	local Read, Ignored = pcall(function()
		return isfile(File) and readfile(File)
	end)
	if Read and Ignored == Executor then
		return false
	end

	local Old = ScreenGui:FindFirstChild("ExecutorWarning")
	if Old then
		Old:Destroy()
	end
	local Frame = New("Frame", {
		Name = "ExecutorWarning", AnchorPoint = V2(0.5, 0), Position = UDim2.new(0.5, 0, 0, -12), AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 70, BackgroundTransparency = PopupAlpha,
		Size = UDim2.new(1, -24, 0, 0), BackgroundColor3 = "BackgroundColor", Active = true, Parent = ScreenGui,
	})
	FollowTheme(Frame)
	Glow(Frame, "DarkColor", 20, 0.4)
	Corner(Frame, 1)
	Stroke(Frame)
	AddScale(Frame)
	Pad(Frame, 18, 16, 18, 18)
	New("UISizeConstraint", { MaxSize = V2(380, math.huge), Parent = Frame })
	List(Frame, 12)
	Tween(Frame, { Position = UDim2.new(0.5, 0, 0, 24) }, Library.WindowAnimationInfo)

	local Head = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), Active = true, Parent = Frame })
	List(Head, 10, "X")
	IconLabel("circle-alert", 22, "AccentColor", { Parent = Head })
	Flex(New("TextLabel", { FontFace = "FontBold", TextSize = 16, Size = Scale(0, 1), Text = Info.Title, LayoutOrder = 1, Parent = Head }))
	Library:MakeDraggable(Frame, Head, true)
	local Text = Info.Text or (Executor == "Unknown" and "We couldn't tell which executor you use, so some features may not work."
		or Executor .. " isn't on our supported list, so some features may not work.")
	if not Info.Text and #Info.Supported > 0 then
		Text = Text .. "\n\nSupported: " .. table.concat(Info.Supported, ", ")
	end
	New("TextLabel", {
		Name = "Text", Size = Scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Text = Text, TextColor3 = "SubColor", LayoutOrder = 1, Parent = Frame,
	})
	local Row = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 2, Parent = Frame })
	List(Row, 10, "X")
	local Closed = false
	for Order, Name in { "Ignore", "I understand" } do
		local Main = Order == 2
		local Button = New("TextButton", {
			Name = Name, Size = Scale(0, 1), Text = Name, BackgroundColor3 = Main and "AccentColor" or "MainColor", TextColor3 = Main and "OnAccent" or "FontColor",
			Modal = true, LayoutOrder = Order, Parent = Row, -- Modal frees the mouse in first person games
		})
		Corner(Button, 0.6)
		if Main then
			Glow(Button, "AccentColor", 14, 0.6)
		else
			Stroke(Button)
		end
		Flex(Button)
		Button.MouseButton1Click:Connect(function()
			if Closed then
				return
			end
			Closed = true
			if not Main then
				pcall(function()
					if not isfolder("Kovarite") then
						makefolder("Kovarite")
					end
					writefile(File, Executor)
				end)
			end
			Frame:Destroy()
			Library:SafeCallback(Info.Callback, Name)
		end)
	end
	while Info.Wait and not Closed and Frame.Parent and not Library.Unloaded do
		task.wait()
	end
	return false
end

--// 13. Unload \\---------------------------------------------------------------------------

local function RefreshSpecialDropdowns(SpecialType)
	for _, Dropdown in Options do
		if Dropdown.Type == "Dropdown" and Dropdown.SpecialType == SpecialType then
			Dropdown:SetValues(SpecialType == "Player" and ListPlayers(Dropdown.ExcludeLocalPlayer) or ListTeams())
		end
	end
end
for Signal, SpecialType in { [Players.PlayerAdded] = "Player", [Players.PlayerRemoving] = "Player", [Teams.ChildAdded] = "Team", [Teams.ChildRemoved] = "Team" } do
	Library:GiveSignal(Signal:Connect(function()
		task.defer(RefreshSpecialDropdowns, SpecialType)
	end))
end

function Library:Unload()
	if Library.Unloaded then
		return
	end
	RestoreMouse()
	CloseMenus()
	local Window, WasOpen = Library.Window, Library.Toggled
	Library.Unloaded, Library.Toggled = true, false
	Library:ClearBlur()
	for _, Connection in Library.Signals do
		if typeof(Connection) == "RBXScriptConnection" then
			Connection:Disconnect()
		end
	end
	for _, Callback in table.clone(Library.UnloadSignals) do
		Library:SafeCallback(Callback)
	end
	if Window and WasOpen and Library.Animations.ToggleWindow then
		Floats.Visible, Overlay.Visible, NotificationLayer.Visible, ModalElement.Modal = false, false, false, false
		Window:Animate(false, function()
			ScreenGui:Destroy()
		end)
	else
		ScreenGui:Destroy()
	end
	for _, Store in {
		Library.Signals, Library.UnloadSignals, Library.Registry, Library.Corners, Library.SpecificCorners, Library.Scales, Library.Tabs,
		Library.Notifications, Library.Dialogues, Library.KeybindToggles, Library.DependencyBoxes, Library.DraggableElements,
		Options, Toggles, Buttons, Labels, KeyPickers, RainbowPickers, OpenPopups, PendingIcons,
	} do
		table.clear(Store)
	end
	Library.Toggle = Noop
	Library.ScreenGui, Library.Window, Library.KeybindFrame, Library.KeybindMenu, Library.ActiveLoading = nil, nil, nil, nil, nil
	if getgenv().Library == Library then
		getgenv().Library = nil
	end
end

getgenv().Library = Library
getgenv().Toggles, getgenv().Options = Toggles, Options
return Library
