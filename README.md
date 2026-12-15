<img src="assets/Wordmark.png" alt="Kovari" width="108">

# Kovarite UI

A Roblox client UI library with searchable controls, collapsible sections, animated windows, theme switching and named profiles.

[Documentation](Documentation.md) · [Small example](Example.lua) · [Full demo](Loader.lua) · [MIT license](LICENSE)

## Start here

For a new UI, copy [Example.lua](Example.lua). The first line loads **only the library**. The rest creates the window and controls. Change `ConfigKey` to a unique name for your project.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/e756243b43c70b5fb6bb09877c367a7d78fd876c/Library.lua"))()

local window = UI:CreateWindow({Title = "My hub", ConfigKey = "MyHub"})
local tab = window:AddTab("Home", "layout-dashboard")
local card = tab:AddSection({Title = "General", Side = "Full"})

card:AddToggle({
    Title = "Show stars", Flag = "stars", Default = true, Style = "Switch",
    Callback = function(on) window:SetStars(on) end,
})

local settings = window:AddTab("Settings", "settings")
settings:AddSection({Title = "Profiles", Side = "Full"}):AddConfigManager()
```

The first line targets a client environment with HTTP and Luau source loading. It runs code from a specific library revision. Review the [pinned source](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/e756243b43c70b5fb6bb09877c367a7d78fd876c/Library.lua) before using it.

**Roblox Studio** — Put [Library.lua](Library.lua) in a ModuleScript called `Kovarite` next to your LocalScript under StarterPlayerScripts. Replace the first line above with `local UI = require(script.Parent:WaitForChild("Kovarite"))`. For the complete demo, use [StudioDemo.client.luau](StudioDemo.client.luau) as the LocalScript.

## Profiles

Save a named config, select it and click **Set as autoload**. The next time the UI starts, it restores that snapshot. Click **Update config** after making changes. **Clear autoload** keeps the saved profile.

With `isfile`, `readfile` and `writefile` available, the example stores profiles in `Kovarite_MyHub.json`. Studio uses temporary storage and displays **Session only**. Autoload reads settings from JSON. It never runs code from that file.

## Raw files

| File | Purpose |
| --- | --- |
| [Library.lua](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Library.lua) | Latest library, no demo |
| [Example.lua](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Example.lua) | Small working project, pinned dependency |
| [Loader.lua](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Loader.lua) | Full visuals demo, pinned dependency |
| [Documentation.md](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Documentation.md) | API guide |

The full demo changes local camera and lighting settings. Use the window’s close button to restore them. Insert or Right Shift minimizes and reopens the window.

## Credits

Adapted from NextUI v1.3.5 by Len. Uses Lucide icon references from Fluent by dawid. The upstream copyright and license notices are included in [Library.lua](Library.lua).
