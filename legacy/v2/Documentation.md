# Kovarite UI · Quick start

**[Executor UI guide](Executor.md)** · **[Obsidian compatibility](ObsidianCompatibility.md)** · [Copy the starter](#starter) · [Find a control](#snippets) · [Already have UI?](ClientGuide.md) · [Quick fixes](#quick-fixes) · [Reference](Reference.md)

## Starter

**Already loaded the library?** Use the [executor UI starter](Executor.md#quick-start) or [add Home to an existing window](Executor.md#existing-window). The steps below are for Roblox Studio.

1. Insert the [Studio model](KovariteStudio.rbxmx) under **StarterPlayer → StarterPlayerScripts**.
2. Open **KovariteStudio → StudioDemo**. Replace the demo code with the starter below. Leave the **Kovarite** ModuleScript beside it.
3. Press **Play**, then click **Say hello**. You should see **Your UI works.**

```lua
local UI = require(script.Parent:WaitForChild("Kovarite"))

local Window = UI:CreateWindow({
    Title = "My UI",
    Theme = "Lunar",
    ConfigKey = "MyUI",
})

local Home = Window:AddTab("Home", "layout-dashboard")
local Box = Home:AddSection({Title = "General", Side = "Full"})

Box:AddButton({
    Title = "Say hello",
    Callback = function()
        UI:Success("Hello!", "Your UI works.", 3)
    end,
})
```

**Add a control** by pasting a snippet below the last `})`. For the [Home page](#home-page), reuse the starter’s `Home` declaration. The [loading screen](#loading-screen) replaces the window block instead.

| Name | What it does |
| --- | --- |
| `UI` | Loads the library and handles themes and notifications. |
| `Window` | Holds your tabs. |
| `Home` | Holds sections on the Home tab. |
| `Box` | Holds the controls inside General. |
| `Callback` | Runs your code when someone uses a control. |
| `Flag` | Names the setting so you can read or save it. |

## Snippets

**Controls**  
[Toggle](#toggle) · [Slider](#slider) · [Button](#button) · [Dropdown](#dropdown) · [Multi select](#multi-select) · [Text box](#text-box) · [Keybind](#keybind) · [Color picker](#color-picker) · [Number input](#number-input) · [Range slider](#range-slider)

**Layout**  
[Home page](#home-page) · [Tabs and sections](#tabs-and-sections) · [Subtabs](#subtabs) · [Text and dividers](#text-and-dividers) · [Progress bar](#progress-bar) · [Image](#image)

**Window**  
[Themes](#themes) · [Background](#background) · [Loading screen](#loading-screen) · [Notifications](#notifications) · [Dialog](#dialog)

**Settings**  
[Flags and values](#flags-and-values) · [Profiles](#profiles)

Press **Ctrl+K** in the running UI to search. In this guide, use **Ctrl+F** or **⌘F**.

## Controls

### Toggle

Click the switch to turn the window’s stars on or off. Remove `Style` for a checkbox.

```lua
Box:AddToggle({
    Title = "Shooting stars",
    Flag = "stars",
    Style = "Switch",
    Default = false,
    Callback = function(on)
        Window:SetStars(on)
    end,
})
```

[All snippets](#snippets)

### Slider

Drag to change the number in the footer. `Increment` sets the step size.

```lua
Box:AddSlider({
    Title = "Volume",
    Flag = "volume",
    Min = 0, Max = 100, Increment = 5,
    Default = 50, Suffix = "%",
    Callback = function(value)
        Window:SetStatus("Volume " .. value .. "%")
    end,
})
```

[All snippets](#snippets)

### Button

Click once to run the callback. Add `HoldTime = 1` inside the options to require a one-second hold.

```lua
Box:AddButton({
    Title = "Minimize",
    Icon = "minus",
    Callback = function()
        Window:Toggle(false)
    end,
})
```

[All snippets](#snippets)

### Dropdown

Choose one item. Replace the strings in `Values` with your own options and update `Default` to match.

```lua
local Mode = Box:AddDropdown({
    Title = "Layout",
    Flag = "layout",
    Values = {"Compact", "Normal", "Wide"},
    Default = "Normal",
    Search = true,
    Callback = function(choice)
        Window:SetStatus(choice)
    end,
})
```

[All snippets](#snippets)

### Multi select

Pick up to two items. The callback receives a list.

```lua
Box:AddMultiSelect({
    Title = "Badges",
    Flag = "badges",
    Values = {"Star", "Moon", "Sun"},
    Default = {"Star"},
    Limit = 2,
    Callback = function(items)
        Window:SetStatus(table.concat(items, " + "))
    end,
})
```

[All snippets](#snippets)

### Text box

Press Enter to update the footer. Add `Finished = false` to also apply when you click away.

```lua
Box:AddTextbox({
    Title = "Status",
    Placeholder = "Type a message",
    Callback = function(text)
        Window:SetStatus(text)
    end,
})
```

[All snippets](#snippets)

### Keybind

Press P to show a message. Click the key label to choose another key. Use `Hold` or `Toggle` for a true or false callback.

```lua
Box:AddKeybind({
    Title = "Show message",
    Flag = "messageKey",
    Default = Enum.KeyCode.P,
    Mode = "Press",
    Callback = function()
        UI:Info("Shortcut", "P was your starting key.")
    end,
})
```

[All snippets](#snippets)

### Color picker

Pick a color to display its hex value. Set `Popup = false` to use the inline picker.

```lua
Box:AddColorPicker({
    Title = "Tint",
    Flag = "tint",
    Default = Color3.fromRGB(183, 165, 255),
    Popup = true,
    Callback = function(color)
        Window:SetStatus("#" .. color:ToHex())
    end,
})
```

[All snippets](#snippets)

### Number input

Type a value or adjust it one step at a time.

```lua
Box:AddNumberInput({
    Title = "Count",
    Flag = "count",
    Min = 1, Max = 20, Increment = 1,
    Default = 3,
    Callback = function(n)
        Window:SetStatus("Count " .. n)
    end,
})
```

[All snippets](#snippets)

### Range slider

Drag either end to select a low and high value.

```lua
Box:AddRangeSlider({
    Title = "Range",
    Flag = "range",
    Min = 0, Max = 100,
    Default = {20, 80},
    Callback = function(low, high)
        Window:SetStatus(low .. " to " .. high)
    end,
})
```

[All snippets](#snippets)

## Layout

### Home page

[Open the complete Studio example](examples/Home.client.luau)

If you have `Window` but no Home tab, paste this below `CreateWindow`. If the tab already exists, skip the first line and use its exact variable name. For example, `local home = window:AddTab(...)` goes with `home:AddHome(...)`. Luau distinguishes uppercase and lowercase names.

Add one name per line in `SupportedExecutors`. The badge shows **Supported** for an exact match, **Unsupported** for any other reported name, and **Unknown** when no name is available. Matching ignores capitalization and spaces at the ends.

```lua
local Home = Window:AddTab("Home", "layout-dashboard")
Home:AddHome({
    SupportedExecutors = {
        "Roblox Studio",
        -- "Your client name",
    },
})
```

The banner uses the local player's headshot, display name and @username. The server card shows the player count, round-trip ping and time since the dashboard opened. In the [Studio demo](StudioDemo.client.luau), edit `supportedExecutors` near the top. [See the shortcut options](Reference.md#home-page).

[All snippets](#snippets)

### Tabs and sections

Create a new tab and put a control inside it. Use `Left`, `Right` or `Full` for the section width.

```lua
local Extras = Window:AddTab("Extras", "layers")
local Tools = Extras:AddSection({
    Title = "Tools", Side = "Left", Collapsible = true,
})
Tools:AddLabel("This is on the Extras tab.")
```

[All snippets](#snippets)

### Subtabs

Nest another page under Home. Use `Advanced:Select()` to open it from a callback.

```lua
local Advanced = Home:AddSubTab("Advanced", "sliders")
local More = Advanced:AddSection({Title = "Options", Side = "Full"})
More:AddLabel("Advanced settings")
```

[All snippets](#snippets)

### Text and dividers

Use a label for one line or a paragraph for longer text.

```lua
Box:AddTitle("About")
Box:AddLabel("Version 1.0")
Box:AddDivider()
Box:AddParagraph({
    Title = "Tip",
    Content = "Press Ctrl+K to search for a setting.",
})
```

[All snippets](#snippets)

### Progress bar

Click the new button to move the bar to 100%.

```lua
local Progress = Box:AddProgress({
    Title = "Setup", Value = 25, Max = 100, Suffix = "%",
})
Box:AddButton({
    Title = "Finish setup",
    Callback = function()
        Progress:Set(100)
    end,
})
```

[All snippets](#snippets)

### Image

Use a Roblox image asset that your experience can access.

```lua
Box:AddImage({
    Title = "Kovarite",
    Image = "rbxassetid://116061967761553",
    Height = 100,
    Fit = "Fit",
})
```

[All snippets](#snippets)

## Window

### Themes

The first tab gives you four illustrated themes, glass and motion settings. The second gives you 16 solid colors. Add each once.

```lua
Window:AddTab("Appearance", "palette"):AddAppearance()
Window:AddTab("Colors", "droplet"):AddThemeGrid(true)
```

[All snippets](#snippets)

### Background

Switch the theme and set image opacity from 0 to 1. Use `Window:SetBackground(nil)` to clear a custom image.

```lua
UI:SetTheme("Aurora")
Window:SetBackgroundOpacity(0.4)
UI:SetGlass(true)
```

[All snippets](#snippets)

### Loading screen

Replace the starter’s entire `local Window = UI:CreateWindow(...)` block with this one. Rename the steps or set `Enabled = false` to skip the screen.

```lua
local Window = UI:CreateWindow({
    Title = "My UI", Theme = "Lunar", ConfigKey = "MyUI",
    Loading = {
        Enabled = true,
        Title = "My UI",
        Subtitle = "by YourName",
        GameName = game.Name,
        PlaceId = game.PlaceId,
        Cover = "theme",
        ShowSidebar = true,
        SidebarTitle = "Getting ready",
        StepTime = 0.6,
        Steps = {"Loading icons", "Applying theme", "Opening menu"},
    },
})
```

[All snippets](#snippets)

### Notifications

Change `Success` to `Info`, `Warning` or `Error`. The final number is the duration in seconds.

```lua
Box:AddButton({
    Title = "Show notification",
    Callback = function()
        UI:Success("Ready", "All set.", 3)
    end,
})
```

[All snippets](#snippets)

### Dialog

The dialog opens when the button is clicked. Each choice can have its own callback.

```lua
Box:AddButton({
    Title = "Change theme",
    Callback = function()
        Window:Dialog({
            Title = "Use Dusk?",
            Content = "Switch to a solid dark theme.",
            Buttons = {
                {Title = "Cancel"},
                {Title = "Apply", Primary = true, Callback = function()
                    UI:SetTheme("Dusk")
                end},
            },
        })
    end,
})
```

[All snippets](#snippets)

## Settings

### Flags and values

A `Flag` is a unique name for a value. Click the button to read the current setting and flip the switch. Pass `true` as the second argument to `:Set()` to skip its callback.

```lua
local Enabled = Box:AddToggle({
    Title = "Show tips", Flag = "tips", Default = true,
})
Box:AddButton({
    Title = "Flip tips",
    Callback = function()
        Enabled:Set(not UI.Flags.tips)
        Window:SetStatus("Tips " .. tostring(Enabled:Get()))
    end,
})
```

[All snippets](#snippets)

### Profiles

Add a control with a flag, then choose **Save config**. Change the control and choose **Load config** to restore it. **Set as autoload** restores that profile when the UI opens. Studio storage lasts for the session.

```lua
local Profiles = Window:AddTab("Profiles", "folder-open")
local Saved = Profiles:AddSection({Title = "Saved configs", Side = "Full"})
Saved:AddConfigManager()
```

[All snippets](#snippets)

## Quick fixes

| What happened? | What to check |
| --- | --- |
| The script waits for Kovarite | The ModuleScript must be named `Kovarite` and sit next to the LocalScript. |
| The demo still opens | Replace the demo's contents or disable it before adding a second LocalScript. |
| Unknown global `Home` | Create the Home tab before calling `:AddHome()` and match the variable’s capitalization. [See the example](#home-page). |
| `Box` is nil | Put the snippet below the line that creates `Box`. Keep the capital B. |
| The window disappeared | Press **Insert** or **Right Shift** after minimizing. If you closed it, restart Play. |
| Two controls share a value | Give each control a different `Flag`. Avoid names starting with `_ui` or `_config`. |
| A default has no effect | Defaults usually set the display silently. Initialize your project to match the default. |
| Profiles disappear on restart | **Session only** is normal in Studio. Save settings again after starting a new session. |

[Back to the starter](#starter) · [Full reference](Reference.md)
