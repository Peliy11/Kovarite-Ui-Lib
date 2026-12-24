# Kovarite 2.2 · Executor UI guide

[Quick start](#quick-start) · [Obsidian API](ObsidianCompatibility.md) · [Existing window](#existing-window) · [Compatibility](#compatibility) · [Working example](#build-a-working-settings-page) · [Loading screen](#optional-startup-screen) · [Profiles](#save-and-restore-preferences) · [All controls](Documentation.md#snippets)

## Library loadstring

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/3b3f09d2bae9fffbf31af89eba15cb7b4d55838b/Library.lua"))()
```

This line downloads and runs the [pinned Kovarite 2.2 source](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/3b3f09d2bae9fffbf31af89eba15cb7b4d55838b/Library.lua). It gives you `UI` without opening the demo. Review the source before running it. For Studio, use the [ModuleScript starter](Documentation.md#starter).

**Use the import once.** Both complete examples below include it.

| What you have | Where to start |
| --- | --- |
| The library object `UI` | Skip the import in [Quick start](#quick-start). If you named it `Library`, add `local UI = Library` first. |
| A window called `Window` or `window` | Jump to [Existing window](#existing-window). |
| The bundled demo | It already creates a window and returns `window, ui` in that order. [Edit the existing list](#compatibility) to change the badge. |
| An existing `Box` section | Pick a [control](Documentation.md#controls) and paste it after the section declaration. |

## Quick start

Copy this whole block into an empty script. If you already have `UI`, start at `local Window`. Click **Say hello** on Home to test the notification.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/3b3f09d2bae9fffbf31af89eba15cb7b4d55838b/Library.lua"))()

local Window = UI:CreateWindow({
    Title = "My UI",
    Theme = "Lunar",
    ConfigKey = "MyUI",
})

local Home = Window:AddTab("Home", "layout-dashboard")
Home:AddHome({
    SupportedExecutors = {
        "Roblox Studio",
        -- Add one quoted name per line here.
    },
})

local Box = Home:AddSection({Title = "General", Side = "Full"})
Box:AddButton({
    Title = "Say hello",
    Callback = function()
        UI:Success("Hello!", "Your UI works.", 3)
    end,
})
```

To add a slider or toggle, paste a [control snippet](Documentation.md#snippets) below the final `})`. Keep one window per library instance.

## Existing window

If you have a window named `window`, add this before the final `return`. If yours is `Window`, capitalize the W on the first line. If the Home tab exists, reuse its variable and omit the first line.

```lua
local home = window:AddTab("Home", "layout-dashboard")
home:AddHome({
    SupportedExecutors = {"Roblox Studio"},
})
```

## Compatibility

The demo keeps its list near the top. Replace the existing declaration with your own names. This is a complete local variable declaration.

```lua
local supportedExecutors = {
    "Roblox Studio",
    "Example Client",
}
```

Inside the demo’s existing `home:AddHome({ ... })` options, keep `SupportedExecutors = supportedExecutors,`. The capitalized word is the option name. The lowercase word refers to the list above.

| Badge | Meaning |
| --- | --- |
| **Supported** | The displayed name matches an entry. Capitalization and surrounding spaces are ignored. |
| **Unsupported** | A name is visible but missing from the list. Check the spelling, including any suffix. |
| **Unknown** | The client did not report a usable name. Adding a list entry alone cannot change this state. |

The badge displays your list. It cannot verify functionality or safety.

### Common errors

- **Unknown global Home** — Luau treats `home` and `Home` as different variables. Use the name from your `AddTab` line.
- **Expected } before local** — Close the names list with `},` inside the options, then close the method call with `})`. A standalone list ends with just `}`.
- **Duplicate Home tabs** — Keep one `AddTab("Home", ...)` call. In the demo, edit the existing tab.
- **Missing AddHome** — The dashboard requires Kovarite 2.1 or later. Check `print(UI.Version)`.

## Build a working settings page

Use this example instead of Quick start. It puts a notification preference and a preview button on Home. Drag the slider, then click **Preview message** to see the duration change. Turn off **Show messages** to suppress the preview.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/3b3f09d2bae9fffbf31af89eba15cb7b4d55838b/Library.lua"))()

local Window = UI:CreateWindow({
    Title = "Atlas",
    ConfigKey = "AtlasUI",
    Theme = "Lunar",
    Glass = true,
    MobileButton = game:GetService("UserInputService").TouchEnabled,
})

local Home = Window:AddTab("Home", "layout-dashboard")
local Box = Home:AddSection({
    Title = "Notifications",
    Side = "Full",
    Icon = "bell",
})

Box:AddToggle({
    Title = "Show messages",
    Flag = "messagesEnabled",
    Style = "Switch",
    Default = true,
})

Box:AddSlider({
    Title = "Duration",
    Flag = "messageSeconds",
    Min = 1,
    Max = 10,
    Increment = 1,
    Default = 3,
    Suffix = "s",
})

Box:AddButton({
    Title = "Preview message",
    Callback = function()
        if UI.Flags.messagesEnabled then
            UI:Success("Atlas", "Your settings are working.", UI.Flags.messageSeconds)
        end
    end,
})

-- Each extra tab is optional.
Window:AddTab("Appearance", "palette"):AddAppearance()
Window:AddTab("Colors", "droplet"):AddThemeGrid(true)

local Profiles = Window:AddTab("Profiles", "folder-open")
Profiles:AddSection({Title = "Saved configs", Side = "Full"}):AddConfigManager()
```

To add another feature, create a section on `Home` or call `Window:AddTab` with a new name. Give each saved control a unique flag. Avoid the reserved prefixes `_ui` and `_config`.

## Change the look

| Goal | Code |
| --- | --- |
| Switch artwork and accent together | `UI:SetTheme("Aurora")` |
| Use a solid theme | `UI:SetTheme("Dusk")` |
| Adjust image opacity | `Window:SetBackgroundOpacity(0.35)` |
| Return to theme artwork after a custom image | `Window:SetBackground(nil)` |
| Enable stars | `Window:SetStars(true)` |
| Minimize or reopen | `Window:Toggle()` |
| Close and disconnect the UI | `UI:Destroy()` |

Alpine, Ember, Lunar and Aurora include artwork. For only the four image choices, replace `:AddAppearance()` with `:AddThemeGallery()`. Use **Ctrl+K** to search and **Insert** to toggle the window.

## Optional startup screen

Insert this field **inside the existing CreateWindow options**, just below `Glass = true,`. Change the title, author and steps to match your project.

```lua
Loading = {
    Enabled = true,
    Title = "Atlas",
    Subtitle = "by YourName",
    GameName = game.Name,
    PlaceId = game.PlaceId,
    Cover = "theme",
    ShowSidebar = true,
    SidebarTitle = "Startup",
    StepTime = 0.6,
    Steps = {"Preparing interface", "Applying theme", "Opening Atlas"},
},
```

Text steps display progress labels. For actual setup work, replace a string with a table such as `{Title = "Prepare icons", Run = prepareIcons}` after defining the function. Use `Window:PreviewLoading()` to replay the visuals without repeating setup.

## Save and restore preferences

1. Open **Profiles**, enter a name and choose **Save config**.
2. Select the saved profile and choose **Set as autoload**.
3. After changing preferences, choose **Update config** to replace that snapshot.

Autoload restores saved values when the UI starts. It never starts the script itself. Keep `ConfigKey` and the control flags stable across launches. Register controls before yielding so the library can find them during restoration.

Check `print(UI:StorageLabel())` after creating the window. With file storage available, this example uses `Kovarite_AtlasUI.json`. Profiles contain plain JSON, so keep secrets out of saved values.

| Result | Meaning |
| --- | --- |
| A filename | The library selected a profile file. Check persistence by reopening the UI. |
| Session only | Settings are temporary. This is expected in Studio. |
| Unreadable file · writes disabled | Kovarite stopped writes to protect existing data. Preserve a copy before making repairs. |

For a quick check, save a five-second duration, change it to one second, and choose **Load config**. The slider should return to five seconds. A separate relaunch test confirms whether the host retains the profile across sessions.
