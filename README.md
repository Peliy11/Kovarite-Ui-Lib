# Kovarite UI 3

A fast, good-looking Roblox UI library that runs Obsidian scripts as they are.

![Kovarite home page](assets/Home.png)

## Already using Obsidian?

Change the repo line. That is the whole move.

```lua
-- before
local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
-- after
local repo = "https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/"

local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()
```

Your tabs, groupboxes, flags, keybinds and callbacks stay the same, and configs you saved with Obsidian use the same folder and format.

## Your first script

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Library.lua"))()

local Window = Library:CreateWindow({ Title = "My script", Footer = "v1.0" })
local Main = Window:AddTab("Main", "house")
local Box = Main:AddLeftGroupbox("Player", "user")

Box:AddToggle("Fly", {
    Text = "Fly",
    Default = false,
    Callback = function(Value)
        print("Fly is", Value)
    end,
})
```

Press **RightControl** to hide or show the menu. **Ctrl + K** searches every control.

Next: [copy any control](Documentation.md) · [see everything in one script](Example.lua)

## What you get

| | |
|---|---|
| **Home page** | Your Roblox profile, friends online and in the server, ping, FPS, Discord invite, rejoin, changelog |
| **Live themes** | 19 themes that fade in while the menu is open, four of them with pictures, plus a glass effect that blurs the game behind the menu |
| **Controls** | Toggle, checkbox, slider, dropdown, input, button, keybind, color picker, progress, image, video, 3D viewport |
| **Layout** | Tabs, sub tabs, categories, tabboxes, collapsing cards, cards that float outside the window |
| **Saving** | Configs, autoload, custom themes and a default theme |
| **Extras** | Search, notifications, dialogs, loading screen, key system tab, mobile buttons |

![Aurora theme](assets/Aurora.png)

![Color picker](assets/ColorPicker.png)

## Differences from Obsidian

- The look is Kovarite's, so the default window is 820 × 540 and rounder. `Size` and `CornerRadius` still work.
- A few settings for Obsidian's own layout are accepted but do nothing here, because cards size themselves (`Resize`, `RefreshSides`).
- Dependency boxes update at the end of the frame instead of at once.

## Coming from Kovarite 2?

Version 3 is a new library with a new API. Version 2 still works from its own folder:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/legacy/v2/Library.lua"))()
```

Its guides are in [legacy/v2](legacy/v2).

## Credits

Made by Peliy11. API and addons from [Obsidian](https://github.com/deividcomsono/Obsidian) by deividcomsono. Home page inspired by [Luna](https://github.com/Nebula-Softworks/Luna-Interface-Suite) by Nebula Softworks. Icons from [Lucide](https://lucide.dev). [MIT license](LICENSE).

## It does not load

Run this. It shows on screen which step fails and which functions your executor is missing:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/Check.lua"))()
```
