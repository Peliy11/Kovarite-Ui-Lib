--[[
	Kovarite example. Paste it into your executor.
	Every feature is shown once; copy the parts you need.
]]

local repo = "https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

local Toggles, Options = Library.Toggles, Library.Options

-- 1. Window ------------------------------------------------------------------------------

local Window = Library:CreateWindow({
	Title = "Kovarite",
	Footer = "example v3.0",
	Theme = "Dusk", -- see the palette button for every theme
	ToggleKeybind = Enum.KeyCode.RightControl,
})

-- 2. Home page (optional) ----------------------------------------------------------------

Window:AddHomeTab({
	Discord = "roblox", -- your invite code or link
	Changelog = {
		{ Title = "Version 3.0", Text = "New look, a home page and full support for Obsidian scripts." },
	},
})

-- 3. Tabs and groupboxes -----------------------------------------------------------------

Window:AddCategory("Features")
local Main = Window:AddTab("Main", "swords", "Combat and movement")
local Visuals = Window:AddTab("Visuals", "eye", "Colors and pictures")

local Combat = Main:AddLeftGroupbox("Combat", "crosshair")

Combat:AddToggle("AutoFarm", {
	Text = "Auto farm",
	Tooltip = "Hover text goes here",
	Default = false,
	Callback = function(Value)
		print("Auto farm:", Value)
	end,
}):AddKeyPicker("AutoFarmKey", { Default = "F", Mode = "Toggle", SyncToggleState = true, Text = "Auto farm" })

-- This part only shows while the toggle is on.
local FarmOptions = Combat:AddDependencyBox()
FarmOptions:AddSlider("FarmRange", { Text = "Range", Default = 25, Min = 5, Max = 100, Rounding = 0, Suffix = " studs" })
FarmOptions:AddDropdown("FarmTargets", { Text = "Targets", Values = { "Players", "Bosses", "Chests" }, Default = { "Bosses" }, Multi = true })
FarmOptions:SetupDependencies({ { Toggles.AutoFarm, true } })

Combat:AddDropdown("Method", { Text = "Method", Values = { "Closest", "Weakest", "Random" }, Default = "Closest" })
Combat:AddButton({
	Text = "Teleport to spawn",
	Func = function()
		Library:Success("Done", "You were moved to spawn.")
	end,
}):AddButton({ Text = "Reset", DoubleClick = true, Func = function()
	Library:Warning("Reset", "Everything is back to normal.")
end })

local Movement = Main:AddRightGroupbox("Movement", "zap")
Movement:AddSlider("WalkSpeed", { Text = "Walk speed", Default = 16, Min = 16, Max = 200, Rounding = 0 })
Movement:AddSlider("JumpPower", { Text = "Jump power", Default = 50, Min = 50, Max = 300, Rounding = 0 })
Movement:AddCheckbox("Fly", { Text = "Fly" })
Movement:AddInput("Destination", { Text = "Go to player", Placeholder = "Username", Finished = true })
Movement:AddDropdown("Player", { Text = "Player", SpecialType = "Player", ExcludeLocalPlayer = true })

local Colors = Visuals:AddLeftGroupbox("ESP", "eye")
Colors:AddToggle("Esp", { Text = "Player ESP" }):AddColorPicker("EspColor", { Default = Color3.fromRGB(183, 165, 255), Transparency = 0, Title = "ESP color" })
Colors:AddLabel("Chams color"):AddColorPicker("ChamsColor", { Default = Color3.fromRGB(98, 230, 201) })
Colors:AddProgress("Loaded", { Text = "Assets", Default = 65, Max = 100, Suffix = "%" })

local Info = Visuals:AddRightTabbox("Info")
local About = Info:AddTab("About")
About:AddLabel("Tabboxes hold several small pages in one card.", true)
local Credits = Info:AddTab("Credits")
Credits:AddLabel("Made with Kovarite.", true)

-- 4. Settings, themes and configs --------------------------------------------------------

Window:AddCategory("Settings")
local Settings = Window:AddTab("Settings", "settings")

local Menu = Settings:AddLeftGroupbox("Menu", "wrench")
Menu:AddToggle("KeybindMenuOpen", {
	Text = "Show keybind list",
	Callback = function(Value)
		Library.KeybindFrame.Visible = Value
	end,
})
Menu:AddLabel("Menu key"):AddKeyPicker("MenuKeybind", { Default = "RightControl", NoUI = true, Text = "Menu key" })
Menu:AddButton("Unload", function()
	Library:Unload()
end)
Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
ThemeManager:SetFolder("MyScript")
SaveManager:SetFolder("MyScript/my-game")
SaveManager:BuildConfigSection(Settings)
ThemeManager:ApplyToTab(Settings)
SaveManager:LoadAutoloadConfig()
