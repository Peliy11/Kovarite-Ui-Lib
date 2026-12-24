# Kovarite UI · Reference

**[Executor UI guide](Executor.md)** · **[Obsidian compatibility](ObsidianCompatibility.md)** · [Quick start](Documentation.md#starter) · [Controls](Documentation.md#snippets) · [Profiles](#profiles) · [Window actions](#window-actions)

## Window options

```lua
local Window = UI:CreateWindow({
    Title = "Atlas",
    SubTitle = "Insert to toggle",
    Theme = "Dusk",
    ConfigKey = "Atlas_" .. tostring(game.PlaceId),
    Size = Vector2.new(816, 582),
    TabWidth = 172,
    KeepOnScreen = false,
    DisplayOrder = 2147483647,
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

Drag the title bar or logo to move the window past the edges of the screen. Release it with the title bar out of reach and **Recenter** appears at the bottom of the screen. Set `KeepOnScreen = true` to limit movement to the viewport.

`DisplayOrder` defaults to the highest ScreenGui priority. Kovarite appears over game HUDs with lower values. Roblox controls its own system menus, which can still appear in front.

Omit `Loading` for immediate startup. With `Enabled = false`, setup callbacks still run without the visuals or minimum delays. `ShowSidebar = false` hides the steps panel. Set `Details` to override the game and place line. `Icon` accepts a bundled name or a Roblox image ID. `FinishedText` changes the final message.

Startup runs on a deferred task. Create controls immediately after the window, before yielding, so they are registered when profiles load. Steps run sequentially and wait for each callback to return. A thrown error stops startup and closes the UI. `Window:PreviewLoading()` replays the visuals without running those callbacks.

Set `Loading.Cover = "theme"` to use the current theme artwork, or supply an image asset ID. For an atlas use `CoverOffset` and `CoverSize` as Vector2 values. The startup screen uses the initial theme before profile restoration. A preview uses the active theme.

### Appearance

```lua
local Appearance = Window:AddTab("Appearance", "palette")
Appearance:AddAppearance()
Window:AddTab("Colors", "droplet"):AddThemeGrid(true)
```

`AddAppearance()` adds an illustrated gallery, image opacity, glass, stars, motion, menu shortcut and preview controls. Call it once per window. Reserve flags beginning with `_ui` when using it. To build a custom settings page, call `Home:AddThemeGallery()` alone. `Home:AddThemeGrid()` lists every theme and `Home:AddThemeGrid(true)` lists solid themes only.

| Window option | Behavior |
| --- | --- |
| `Theme = "Lunar"` | Theme artwork, colors and logo accent. Alpine, Ember and Aurora also include art. |
| `ThemeStatus = true` | Show the active theme in the footer. Otherwise use `Status`, `Window:SetStatus(text)` and `Window:GetStatus()`. |
| `Background` | Override the theme image with a Roblox asset ID. Use `Window:SetBackground(nil)` to follow the theme again. Choosing a gallery image also clears the override. |
| `BackgroundOpacity = 0.48` | Range 0–1. Adjust with `Window:SetBackgroundOpacity(value)`. |
| `Glass = true` | Translucent panels. Screen blur requires a separate opt-in with `UI:SetGlassBlur(true)`. |

Use `UI.ReducedMotion = true` to skip window bounce and theme sweeps. Ctrl+K opens search. Use `Home:AddGallery({Items = {{Title = "One", Image = 123}, {Title = "Two", Image = 456}}, Flag = "choice", Callback = print})` for a custom image picker. Replace the sample IDs with your assets. Each item accepts an optional `Offset` and `Size` for cropping. The returned picker supports `:Get()` and `:Set(title, silent)`.

### Logo

The default Kovarite mark uses the theme's accent for the top streak and its text color for the body. The sidebar uses a 46 px icon, 48 px when collapsed. The loading screen uses 64 px. To change the mark, set `Logo` in `CreateWindow` to an icon name or numeric Roblox asset ID. Set `Loading.Icon` separately to override it during startup. Custom icons receive a single accent tint.

## Home page

If you have `Window` but no Home tab, paste this below `CreateWindow`. If the tab already exists, skip the first line and use its exact variable name. For example, `local home = window:AddTab(...)` goes with `home:AddHome(...)`. Luau distinguishes uppercase and lowercase names. This version also creates a Settings shortcut.

```lua
local Home = Window:AddTab("Home", "layout-dashboard")
local Settings = Window:AddTab("Settings", "settings")
Settings:AddAppearance()

local Dashboard = Home:AddHome({
    SupportedExecutors = {"Roblox Studio"},
    Shortcuts = {
        {
            Title = "Settings",
            Description = "Themes and effects",
            Icon = "palette",
            Callback = function() Settings:Select() end,
        },
    },
})
print(Dashboard.Name, Dashboard.Status)
```

Add one name per line in `SupportedExecutors`. The badge shows **Supported** for an exact match, **Unsupported** for any other reported name, and **Unknown** when no name is available. Matching ignores capitalization and spaces at the ends. Studio reports `Roblox Studio`. A missing or failed report gives an empty `Dashboard.Name`. The label reflects what a client reports and cannot verify its identity or capabilities. It never blocks access.

`Dashboard.Supported` is true only for a listed name. `Dashboard.Frame` holds the dashboard and `Dashboard.Artwork` is the banner image. The clock measures time since the page was created. Stats refresh once per second while the page is visible.

## Sections

`Home:AddSection({Title = "General", Side = "Full"})` creates a full-width section. Leave out `Side` to alternate columns. Narrow windows stack columns. Set `Collapsible = true` to enable `:Collapse()`, `:Expand()` and `:ToggleCollapsed()`.

## Control options

[Copy a complete example](Documentation.md#snippets) or use the option names below.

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

## Profiles

Set a stable `ConfigKey` using 1–64 letters, digits, underscores or hyphens. For example, `ConfigKey = "Atlas"` selects `Kovarite_Atlas.json` when the host supports files. Use distinct keys for unrelated projects. The Studio demo uses a separate key for each place. All profiles for one key share one versioned JSON file. Add a config manager with `section:AddConfigManager()` to create, update, load, delete, and mark a profile as autoload; autoload is applied during `CreateWindow` startup. Long scripts that register controls after yielding can set `Autoload = false` and call `local name = UI:GetAutoload(); if name then UI:LoadConfig(name) end` once all controls exist.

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

## Window actions

| Call | Effect |
| --- | --- |
| `Window:Center()` | Return the window to the middle of the screen |
| `Window:Toggle(false)` | Bounce outward, then shrink toward the center |
| `Window:Toggle(true)` | Pop open. Omit the argument to toggle |
| `Window:ToggleSidebar()` | Collapse or expand navigation |
| `Window:SetStars(true)` | Enable the decorative stars |
| `UI:SetTheme("Dusk")` | Change colors. Pass true as a second argument for an instant change |
| `UI:SetGlass(true)` | Enable translucent panels |
| `UI:SetBlurSize(10)` | Adjust background blur after enabling it with `UI:SetGlassBlur(true)` |
| `UI:Success("Saved", "Profile updated", 3)` | Show a temporary notification |
| `UI:Destroy()` | Disconnect listeners and remove the UI |

Set `Animations = false` to skip the window pop. The default shortcuts are Insert and Right Shift. Use `ToggleKey = Enum.KeyCode.F4` to replace them. Themes include Dusk, Rose, Crimson, Onyx, Dark, Darker, Light, Aqua, Lagoon, Amethyst, Emerald, Toxic, Noir, Solar, Frost, Sage, Alpine, Ember, Lunar and Aurora. Inspect `UI.Icons` for available icon names, or register an uploaded current Lucide asset with `UI:RegisterIcon("calendar-dot", 123456789)`.

## Theme names

| With artwork | Solid |
| --- | --- |
| Alpine, Ember, Lunar, Aurora | Dusk, Rose, Crimson, Onyx, Dark, Darker, Light, Aqua, Lagoon, Amethyst, Emerald, Toxic, Noir, Solar, Frost, Sage |

## Shortcuts for developers

| Action | Call |
| --- | --- |
| Read a flag | `UI.Flags.volume` |
| Update a registered slider | `UI.Options.volume:Set(75)` |
| Change it silently | `UI.Options.volume:Set(75, true)` |
| Replace dropdown options | `Mode:Refresh({"Small", "Large"})` |
| Update footer | `Window:SetStatus("Ready")` |
| Select Home | `Home:Select()` |
| Preview startup | `Window:PreviewLoading()` |
| Show an icon's asset ID | `print(UI:GetIcon("palette"))` |

The slider and dropdown names above come from the [snippets](Documentation.md#snippets).
