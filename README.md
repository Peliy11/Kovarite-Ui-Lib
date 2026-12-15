# Kovarite UI 2.0

A Roblox UI library with optional theme artwork, searchable controls, mobile navigation and named profiles. You decide which tabs and settings appear.

![Appearance page in the Lunar theme](assets/Appearance.png)

[Build your own UI](ClientGuide.md) · [Developer guide](Documentation.md) · [Small example](Example.lua) · [Studio model](KovariteStudio.rbxmx) · [MIT license](LICENSE)

## Roblox Studio

Insert [KovariteStudio.rbxmx](KovariteStudio.rbxmx) under **StarterPlayer → StarterPlayerScripts** and press Play. The folder contains a ModuleScript and a separate example LocalScript. Replace the LocalScript with your own layout to start fresh.

```lua
local UI = require(script.Parent:WaitForChild("Kovarite"))
local window = UI:CreateWindow({Title = "My UI", Theme = "Lunar", Glass = true, ConfigKey = "MyUI"})

-- Add your project controls here.
local home = window:AddTab("Home", "layout-dashboard")
local panel = home:AddSection({Title = "General", Side = "Full"})

-- Optional settings
window:AddTab("Appearance", "palette"):AddAppearance()
window:AddTab("Colors", "droplet"):AddThemeGrid(true)
```

Choose **Alpine**, **Ember**, **Lunar** or **Aurora** for artwork and matching accents. The other 16 themes use solid colors. Glass, stars and theme artwork stay inside the UI. Press **Ctrl+K** to search and **Insert** to minimize.

## Other client environments

[Example.lua](Example.lua) imports a [pinned library revision](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/5e4f04938e570cae15c5948b3fb056316710f2c1/Library.lua) in clients that support HTTP and source loading. [Loader.lua](Loader.lua) includes the optional loading screen setup. Review the source before running it.

## Profiles

Save a named config, select it and click **Set as autoload**. The next time the UI starts, it restores that snapshot. Click **Update config** after making changes. **Clear autoload** keeps the saved profile.

With `isfile`, `readfile` and `writefile` available, the example stores profiles in `Kovarite_MyUI.json`. Studio uses temporary storage and displays **Session only**. Autoload reads settings from JSON. It never runs code from that file.

## Raw files

| File | Purpose |
| --- | --- |
| [Library.lua](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Library.lua) | Latest library, no demo |
| [Example.lua](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Example.lua) | Small working project, pinned dependency |
| [Loader.lua](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Loader.lua) | Appearance and profiles example, pinned dependency |
| [Documentation.md](https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Documentation.md) | API guide |


## Credits

Adapted from NextUI v1.3.5 by Len. Uses Lucide icon references from Fluent by dawid. The upstream copyright and license notices are included in [Library.lua](Library.lua).
