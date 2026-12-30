# Kovarite documentation

Copy a snippet, change the text, done. Kovarite uses the Obsidian API, so the [Obsidian docs](https://docs.mspaint.cc/obsidian) apply too.

**On this page:** [Window](#window) · [Home page](#home-page) · [Tabs and cards](#tabs-and-cards) · [Controls](#controls) · [Reading values](#reading-values) · [Show and hide by condition](#show-and-hide-by-condition) · [Themes](#themes) · [Saving](#saving) · [Notifications and dialogs](#notifications-and-dialogs) · [Loading screen](#loading-screen) · [Unload](#unload)

## Window

```lua
local Window = Library:CreateWindow({
    Title = "My script",
    Footer = "v1.0",
})
```

| Option | Default | What it does |
|---|---|---|
| `Title`, `Footer`, `Icon` | | Text and logo. `Icon` is an asset id or icon name |
| `Size` | 820 × 540 | `UDim2` size. It shrinks to fit small screens |
| `ToggleKeybind` | RightControl | Key that hides and shows the menu |
| `Theme` | `"Dusk"` | Theme to open with |
| `Glass` | `false` | See-through window |
| `CornerRadius` | `12` | Roundness, 0 to 20 |
| `AutoShow`, `Center`, `Resizable` | `true` | |
| `NotifySide` | `"Right"` | `"Left"` or `"Right"` |
| `Profile`, `ThemePicker` | `true` | Profile in the sidebar, palette button in the header |
| `DisableSearch` | `false` | Hides the search box |
| `Home` | | Adds the home page. Same options as below |

### Change the toggle key

Add a button to your settings that lets people pick the key that opens and closes the menu:

```lua
local Menu = Settings:AddLeftGroupbox("Menu", "wrench")
Menu:AddMenuKey("Toggle UI key")
```

The key is remembered for next time. Its flag is `MenuKeybind`; if you use SaveManager, add `SaveManager:SetIgnoreIndexes({ "MenuKeybind" })` so configs do not change it.

### Open and close animation

The window fades and scales when it opens, hides and unloads. Change the speed, or turn it off:

```lua
Library.WindowAnimationInfo = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out) -- open
Library.WindowCloseInfo = TweenInfo.new(0.3) -- close

local Window = Library:CreateWindow({ Title = "My script", Animations = { ToggleWindow = false } }) -- off
```

## Home page

```lua
Window:AddHomeTab({
    Discord = "yourinvite",
    SupportedExecutors = { "Wave", "Potassium" },
    Changelog = {
        { Title = "v1.1", Text = "Added auto farm" },
    },
    Buttons = {
        { Text = "Website", Icon = "globe", Func = function() end },
    },
})
```

Everything is optional. Leave out `Discord` or `Changelog` and that card is not made.

## Tabs and cards

```lua
Window:AddCategory("Features")                              -- small heading in the sidebar
local Main = Window:AddTab("Main", "swords", "Subtitle")    -- name, icon, subtitle

local Left = Main:AddLeftGroupbox("Combat", "crosshair")
local Right = Main:AddRightGroupbox("Movement", "zap")

local Tabbox = Main:AddLeftTabbox("More")                   -- several pages in one card
local PageOne = Tabbox:AddTab("One")
```

Icons are [Lucide](https://lucide.dev/icons) names. Any image id works too.

Sub tabs:

```lua
local Tab = Window:AddTab({ Name = "Visuals", Icon = "eye", SubTabs = true })
local Players = Tab:AddSubTab("Players")
Players:AddLeftGroupbox("ESP")
```

## Controls

The first text (`"Fly"`) is the flag: the name you use to read the value later.

### Toggle

```lua
Box:AddToggle("Fly", { Text = "Fly", Default = false, Tooltip = "Hover text", Callback = function(Value) end })
```

`AddCheckbox` works the same.

### Slider

```lua
Box:AddSlider("Speed", { Text = "Speed", Default = 16, Min = 16, Max = 200, Rounding = 0, Suffix = " studs", Callback = function(Value) end })
```

`Rounding` is the number of decimals. Right-click the slider to type a number.

### Dropdown

```lua
Box:AddDropdown("Mode", { Text = "Mode", Values = { "A", "B", "C" }, Default = "A", Callback = function(Value) end })
```

- Several choices: `Multi = true`. The value is then `{ A = true, B = true }`.
- Search box: `Searchable = true`
- Player list that updates itself: `SpecialType = "Player"`. Teams: `"Team"`.
- Allow nothing selected: `AllowNull = true`

### Button

```lua
Box:AddButton({ Text = "Reset", DoubleClick = true, Func = function() end })
    :AddButton({ Text = "Second button", Func = function() end })
```

### Input

```lua
Box:AddInput("Name", { Text = "Name", Placeholder = "Type here", Numeric = false, Finished = true, Callback = function(Value) end })
```

`Finished = true` waits for Enter.

### Keybind

```lua
Box:AddLabel("Aim key"):AddKeyPicker("AimKey", {
    Default = "E",
    Mode = "Toggle", -- Always, Toggle or Hold
    Text = "Aim",
    Callback = function(Active) end,
})

-- On a toggle, so the key switches it:
Box:AddToggle("Farm", { Text = "Farm" }):AddKeyPicker("FarmKey", { Default = "F", Mode = "Toggle", SyncToggleState = true, Text = "Farm" })
```

`Options.AimKey:GetState()` tells you if it is active now.

### Color picker

```lua
Box:AddLabel("Color"):AddColorPicker("EspColor", {
    Default = Color3.fromRGB(183, 165, 255),
    Transparency = 0, -- leave out for no transparency bar
    Callback = function(Color) end,
})
```

### Text and the rest

```lua
Box:AddLabel("One line")
Box:AddLabel("Long text that wraps", true)
Box:AddParagraph("Title", "Text")
Box:AddDivider()
Box:AddProgress("Loaded", { Text = "Loaded", Default = 40, Max = 100, Suffix = "%" })
Box:AddImage("Pic", { Image = "rbxassetid://123", Height = 120 })
```

## Reading values

```lua
local Toggles, Options = Library.Toggles, Library.Options

print(Toggles.Fly.Value)      -- toggles and checkboxes
print(Options.Speed.Value)    -- everything else

Options.Speed:SetValue(50)
Options.Speed:OnChanged(function(Value) end)
```

Every control also has `SetText`, `SetVisible` and `SetDisabled`. Dropdowns have `SetValues`.

## Show and hide by condition

```lua
local Extra = Box:AddDependencyBox()
Extra:AddSlider("Range", { Text = "Range", Default = 10, Min = 0, Max = 50, Rounding = 0 })
Extra:SetupDependencies({ { Toggles.Fly, true } }) -- only shows while Fly is on
```

## Themes

```lua
Library:SetTheme("Aurora")
Library:SetGlass(true)
```

Dusk, Midnight, Onyx, Rose, Crimson, Ocean, Aqua, Amethyst, Emerald, Toxic, Solar, Frost, Light, Lunar, Alpine, Ember, Aurora, Obsidian, Glass.

**Glass** is a black see-through theme with pink buttons, soft glows and the game blurred behind the window. `SetGlass(true)` gives any theme the same blur. The blur shows at graphics quality 8 and up. Set `Library.GlassBlur = false` to keep the glass without the blur.

Add your own with background, main, accent, outline and text colors:

```lua
Library:AddTheme("Candy", { "1a1015", "33212a", "ff78aa", "442c38", "fceef4" })
```

Add it before you create the window so it shows in the palette menu.

The palette button changes the theme for this session. To keep one, use **Set as default** in the ThemeManager card.

## Saving

```lua
ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
ThemeManager:SetFolder("MyScript")
SaveManager:SetFolder("MyScript/my-game")

local Settings = Window:AddTab("Settings", "settings")
SaveManager:BuildConfigSection(Settings)
ThemeManager:ApplyToTab(Settings)
SaveManager:LoadAutoloadConfig() -- keep this last
```

## Notifications and dialogs

```lua
Library:Notify("Short message", 3)
Library:Notify({ Title = "Title", Description = "Text", Time = 5, Icon = "bell" })
Library:Success("Saved", "Your config was saved.") -- also Error, Warning, Info

Window:AddDialog("Confirm", {
    Title = "Are you sure?",
    Description = "This cannot be undone.",
    FooterButtons = {
        Cancel = { Title = "Cancel", Variant = "Ghost", Order = 1 },
        Delete = { Title = "Delete", Variant = "Destructive", Order = 2, Callback = function() end },
    },
})
```

## Loading screen

```lua
local Loading = Library:CreateLoading({ Title = "My script", TotalSteps = 2 })
Loading:SetMessage("Loading")
Loading:SetCurrentStep(1)
-- create the window and do your setup here
Loading:SetCurrentStep(2)
Loading:Continue()
```

## Unload

```lua
Library:OnUnload(function()
    -- stop your loops here
end)
Library:Unload()
```

The X button asks first, then does the same.

## Key system

`Library:AskKey` shows a key screen and waits. It returns the accepted key, or `nil` if the player closed it. A key that worked before is remembered.

With [Junkie](https://jnkie.com), put this in your script's **UI source** and the script itself in the **Script** tab:

```lua
local Key = Library:AskKey({
	Title = "My script",
	Text = "Get a key, then paste it below.",
	Junkie = { Service = "service name", Identifier = "your Junkie user ID", Provider = "provider name" },
})
Library:Unload()

if not Key then
	getgenv().UI_CLOSED = true
	return
end
getgenv().SCRIPT_KEY = Key
```

For another key service, pass your own functions instead of `Junkie`:

```lua
Library:AskKey({
	Title = "My script",
	Check = function(Key) return Key == "test", "Wrong key." end, -- accepted, message
	GetLink = function() return "https://example.com/key" end, -- optional, adds the Get key button
})
```

| Option | Default | What it does |
| --- | --- | --- |
| `Title`, `Text`, `Icon` | | What the screen shows |
| `Theme` | | Theme for the screen |
| `SaveKey` | `true` | Remember the key for next time |

The screen alone does not protect a script: anyone can skip code that runs on their own PC. The protection comes from Junkie, which only hands out the Script tab's code for a valid key.

## Supported executors

Shows a popup when the player's executor is not in your list. Put it right after you load the library:

```lua
Library:CheckExecutor({
	Supported = { "Madium", "Another executor" },
})
```

Capital letters don't matter, and part of a name is enough: `"Madium"` also matches `"Madium 2.1"`. The function returns `true` if the executor is supported.

- **I understand** closes the popup. It shows again next time.
- **Ignore** closes it and does not show it again for that executor.

| Option | Default | What it does |
| --- | --- | --- |
| `Supported` | `{}` | Executor names |
| `Title`, `Text` | | Your own wording |
| `Wait` | `false` | Hold the script until a button is pressed |
| `Callback` | | Runs with the name of the pressed button |

`Library:GetExecutor()` returns the name of the executor, or `"Unknown"`.

## Popups match the menu

The key screen, the executor warning and notifications use the same theme as the menu, even when they come from a separate `loadstring` of the library. If the menu isn't open yet, they use the theme from last time, saved in `Kovarite/last-theme.json`. For a player's very first run, pass `Theme = "Onyx"` to `AskKey` to choose how the key screen looks.
