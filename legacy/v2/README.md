> **Kovarite 2 (old version).** The current library is in the [main folder](../../README.md).

# Kovarite UI 2.2.2

**[Executor UI guide](Executor.md)** · **[Start here](Documentation.md#starter)** · [Copy a control](Documentation.md#snippets) · [Already have UI?](ClientGuide.md) · [Reference](Reference.md) · [Offline guide](https://github.com/Peliy11/Kovarite-Ui-Lib/raw/refs/heads/main/legacy/v2/Kovarite-Guide.html)

Build a Roblox window with your own tabs and controls. The 2.2.2 release expands the Lucide icon registry and adds custom icon registration on top of the Obsidian/Linoria compatibility layer. Themes, search and saved profiles are optional.

![Kovarite appearance settings with the Lunar theme](assets/Appearance.png)

Drag the title bar or logo past any screen edge. If the title bar goes out of reach, click **Recenter** at the bottom of the screen. [Window options](Reference.md#window-options) let you keep the window on screen or change its display order.

## Home page

The [Studio demo](StudioDemo.client.luau) opens on Home. Change the `supportedExecutors` list at the top of the demo to update the compatibility badge. The library keeps Home optional for custom windows.

[Copy the Home page snippet](Documentation.md#home-page) · [Customize shortcuts](Reference.md#home-page)

## Executor UI

Start with an existing `UI` object or window. [Create a dashboard](Executor.md#quick-start) · [Edit the support badge](Executor.md#compatibility) · [Save profiles](Executor.md#save-and-restore-preferences)

## Switching from Obsidian

Kovarite 2.2.2 accepts common Obsidian/Linoria calls for windows, tabs, left/right groupboxes, controls, flags and basic notifications. Its Lucide registry covers more common icon names; use `UI:RegisterIcon("calendar-dot", 123456789)` for a newer uploaded asset. See the [compatibility table and example](ObsidianCompatibility.md). Obsidian add-ons and specialized widgets may still need edits.

## Your first window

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

[Add a toggle](Documentation.md#toggle) · [Add a slider](Documentation.md#slider) · [Choose themes](Documentation.md#themes) · [Save profiles](Documentation.md#profiles) · [Customize loading](Documentation.md#loading-screen)

## Examples

- [Starter](examples/Quickstart.client.luau) opens a single Home tab.
- [Studio demo](StudioDemo.client.luau) includes Home, appearance and profile settings.
- [Five-tab example](examples/ArsenalUI.client.luau) shows custom previews and navigation.

[Library source](Library.lua) · [Download Studio model](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/legacy/v2/KovariteStudio.rbxmx) · [MIT license](LICENSE)

## Credits

Adapted from NextUI v1.3.5 by Len. Uses Lucide icon references from Fluent by dawid, plus additional Roblox-ready Lucide asset IDs. The upstream copyright and license notices are included in [Library.lua](Library.lua).
