# Kovarite UI • Developer guide

[Already loaded the library?](ClientGuide.md) · [Quick start](README.md) · [Example](Example.lua) · [Studio demo](StudioDemo.client.luau)

## 1. Load one library instance

In Studio, create a ModuleScript named `Kovarite` from Library.lua. Place it beside a LocalScript. In the LocalScript use the following line.

```lua
local UI = require(script.Parent:WaitForChild("Kovarite"))
```

For clients with HTTP and source loading, use this line instead. The commit is pinned to the tested library version.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/5e4f04938e570cae15c5948b3fb056316710f2c1/Library.lua"))()
```

Use one window and one config namespace per library instance. Loading the library alone creates no window.

## 2. Create a window

```lua
local window = UI:CreateWindow({
    Title = "Atlas",
    SubTitle = "Insert to toggle",
    Theme = "Dusk",
    ConfigKey = "Atlas_" .. tostring(game.PlaceId),
    Size = Vector2.new(816, 582),
    TabWidth = 172,
    Stars = false,
    Animations = true,
    MobileButton = game:GetService("UserInputService").TouchEnabled,
    Loading = {
        Enabled = true,
        Cover = "theme",
        Title = "Atlas",
        Subtitle = "by YourName",
        GameName = "My game",
        PlaceId = game.PlaceId,
        ShowSidebar = true,
        SidebarTitle = "Startup steps",
        StepTime = 0.6,
        Steps = {
            "Preparing interface",
            {Title = "Wait for the scene", Run = function(index, total)
                if not game:IsLoaded() then game.Loaded:Wait() end
            end},
            "Opening workspace",
        },
    },
})
```

Omit `Loading` for immediate startup. With `Enabled = false`, setup callbacks still run without the visuals or minimum delays. `ShowSidebar = false` hides the steps panel. Set `Details` to override the game and place line. `Icon` accepts a bundled name or a Roblox image ID. `FinishedText` changes the final message.

Startup runs on a deferred task. Create controls immediately after the window, before yielding, so they are registered when profiles load. Steps run sequentially and wait for each callback to return. A thrown error stops startup and closes the UI. `window:PreviewLoading()` replays the visuals without running those callbacks.

Set `Loading.Cover = "theme"` to use the current theme artwork, or supply an image asset ID. For an atlas use `CoverOffset` and `CoverSize` as Vector2 values. The startup screen uses the initial theme before profile restoration. A preview uses the active theme.

### Appearance

```lua
local appearance = window:AddTab("Appearance", "palette")
appearance:AddAppearance()
window:AddTab("Colors", "droplet"):AddThemeGrid(true)
```

`AddAppearance()` adds an illustrated gallery, image opacity, glass, stars, motion, menu shortcut and preview controls. Call it once per window. Reserve flags beginning with `_ui` when using it. To build a custom settings page, call `tab:AddThemeGallery()` alone. `tab:AddThemeGrid()` lists every theme and `tab:AddThemeGrid(true)` lists solid themes only.

| Window option | Behavior |
| --- | --- |
| `Theme = "Lunar"` | Theme artwork, colors and logo accent. Alpine, Ember and Aurora also include art. |
| `ThemeStatus = true` | Show the active theme in the footer. Otherwise use `Status`, `window:SetStatus(text)` and `window:GetStatus()`. |
| `Background` | Override the theme image with a Roblox asset ID. Use `window:SetBackground(nil)` to follow the theme again. Choosing a gallery image also clears the override. |
| `BackgroundOpacity = 0.48` | Range 0–1. Adjust with `window:SetBackgroundOpacity(value)`. |
| `Glass = true` | Translucent panels. Screen blur requires a separate opt-in with `UI:SetGlassBlur(true)`. |

Use `UI.ReducedMotion = true` to skip window bounce and theme sweeps. Ctrl+K opens search. Use `tab:AddGallery({Items = {{Title = "One", Image = 123}, {Title = "Two", Image = 456}}, Flag = "choice", Callback = print})` for a custom image picker. Replace the sample IDs with your assets. Each item accepts an optional `Offset` and `Size` for cropping. The returned picker supports `:Get()` and `:Set(title, silent)`.

### Logo

The default Kovarite mark uses the theme's accent for the top streak and its text color for the body. The sidebar uses a 46 px icon, 48 px when collapsed. The loading screen uses 64 px. To change the mark, set `Logo` in `CreateWindow` to an icon name or numeric Roblox asset ID. Set `Loading.Icon` separately to override it during startup. Custom icons receive a single accent tint.

## 3. Lay out controls

```lua
window:AddCategory("Studio")
local home = window:AddTab("Home", "layout-dashboard")
local left = home:AddSection({
    Title = "Effects", Icon = "sun", Side = "Left", Collapsible = true,
})
local right = home:AddSection({Title = "Options", Side = "Right"})
local settings = window:AddTab("Settings", "settings")
local profiles = settings:AddSection({Title = "Profiles", Side = "Full"})
profiles:AddConfigManager()
```

Omit `Side` to alternate columns. Narrow windows stack the columns. Use `home:AddSubTab("Advanced", "sliders")` for a nested view. Use `home:Select()` to switch tabs. A collapsible section also supports `:Collapse()`, `:Expand()` and `:ToggleCollapsed()`.

### Working controls

```lua
local effects = left:AddToggle({
    Title = "Stars", Style = "Switch", Flag = "stars", Default = false,
    Callback = function(on) window:SetStars(on) end,
})
left:AddSlider({
    Title = "Strength", Flag = "strength", Min = 0, Max = 100,
    Increment = 5, Default = 50, Suffix = "%",
    Callback = function(n) print(n) end,
})
right:AddDropdown({
    Title = "Mode", Flag = "mode", Values = {"Day", "Night"}, Default = "Day",
})
right:AddColorPicker({
    Title = "Tint", Flag = "tint", Popup = true,
    Default = Color3.fromRGB(170, 156, 255),
    Callback = function(color, alpha) print(color, alpha) end,
})
right:AddKeybind({
    Title = "Toggle stars", Flag = "shortcut", Default = Enum.KeyCode.P,
    Callback = function() effects:Set(not effects:Get()) end,
})
right:AddButton({
    Title = "Show mode",
    Callback = function() UI:Info("Current mode", UI.Flags.mode) end,
})
```

Use unique string flags. `UI.Flags.strength` reads the current value. `UI.Options.strength:Set(80)` updates the slider and calls its callback. `:Set(80, true)` updates a slider silently. Initial defaults are generally painted silently, so initialize the controlled effect to the same default.

| Section method | Useful options |
| --- | --- |
| `AddToggle` | `Style = "Switch"` or default checkbox, optional `Keybind` |
| `AddButton` | `Title`, `Callback`, optional `HoldTime` in seconds |
| `AddSlider`, `AddNumberInput` | `Min`, `Max`, `Increment`, `Suffix` |
| `AddRangeSlider` | `Default = {20, 80}`, `Min`, `Max` |
| `AddTextbox` | `Placeholder`, `Numeric`, `Finished = false` to commit on focus loss |
| `AddDropdown` | `Values`, `Search`, `Multi`. Call `:Refresh(values)` to change choices |
| `AddMultiSelect` | `Values`, `Default = {"A"}`, `Limit` |
| `AddColorPicker` | `Default`, `DefaultAlpha`, `Popup`, `Rainbow` |
| `AddKeybind` | `Default`, `Mode` of Press, Hold or Toggle, `MenuKey` |
| `AddProgress` | `Value`, `Max`, `Suffix`, `Smooth` |
| `AddImage` | `Image` as Roblox asset ID, `Height`, `Title` |
| `AddLabel`, `AddTitle`, `AddDivider` | Pass text to the first two and no arguments to the divider |

## 4. Save and autoload configs

Set a stable `ConfigKey` using 1–64 letters, digits, underscores or hyphens. For example, `ConfigKey = "Atlas"` selects `Kovarite_Atlas.json` in the host's file workspace. Use distinct keys for unrelated projects. The full demo uses a per-place key. All profiles for one key share one versioned JSON file.

1. Name a config and click **Save config**. Duplicate names get a numeric suffix.
2. Select the config and click **Set as autoload**. The next launch restores it after setup. This does not launch the UI itself.
3. Click **Update config** to save later edits. **Load config** restores the selected snapshot.
4. **Clear autoload** removes the startup selection. Deleting the selected startup profile clears it too.

```lua
-- Call from your own buttons if you do not use the built-in manager.
local name = UI:CreateConfig("Night")
if name then
    UI:SetAutoload(name)
    print(UI:GetAutoload(), UI:StorageLabel())
end
```

Other methods include `UI:ListConfigs()`, `UI:LoadConfig(name)`, `UI:UpdateConfig(name)`, `UI:DeleteConfig(name)` and `UI:SetAutoload(nil)`. Pass `Autoload = false` to CreateWindow to skip restoration for one run. If controls are created asynchronously, use this option and call `UI:LoadConfig(UI:GetAutoload())` once all controls exist.

Only registered values are restored. Reserve names beginning with `_config`. Colors, keybinds, multi-select lists, ranges, theme and glass state are supported. Callbacks can run when settings load. Keep one-time actions on buttons. Omit flags for private inputs and never put secrets in profiles. JSON files are plain text.

**Session only** means no key or no compatible file API. The host must provide `isfile`, `readfile` and `writefile`. Normal Studio clients have no disk access. If a file cannot be read or its format is unsupported, writes are disabled for that session to preserve it. Back up the file before repairing it.

## 5. Window actions

| Call | Effect |
| --- | --- |
| `window:Toggle(false)` | Bounce outward, then shrink toward the center |
| `window:Toggle(true)` | Pop open. Omit the argument to toggle |
| `window:ToggleSidebar()` | Collapse or expand navigation |
| `window:SetStars(true)` | Enable the decorative stars |
| `UI:SetTheme("Dusk")` | Change colors. Pass true as a second argument for an instant change |
| `UI:SetGlass(true)` | Enable translucent panels |
| `UI:SetBlurSize(10)` | Adjust glass background blur |
| `UI:Success("Saved", "Profile updated", 3)` | Show a temporary notification |
| `UI:Destroy()` | Disconnect listeners and remove the UI |

Set `Animations = false` to skip the window pop. The default shortcuts are Insert and Right Shift. Use `ToggleKey = Enum.KeyCode.F4` to replace them. Themes include Dusk, Rose, Crimson, Onyx, Dark, Darker, Light, Aqua, Lagoon, Amethyst, Emerald, Toxic, Noir, Solar, Frost, Sage, Alpine, Ember, Lunar and Aurora. Inspect `UI.Icons` for available icon names.
