# Already loaded Kovarite?

**[Executor UI guide](Executor.md)** · [First time? Start here](Documentation.md#starter) · [Home page](Documentation.md#home-page) · [All controls](Documentation.md#snippets) · [Reference](Reference.md)

## I have UI

If your project already has the library in a variable named `UI`, paste this directly below it. If you called it `Library`, add `local UI = Library` first.

```lua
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

Click **Say hello** to test it. Paste [another control](Documentation.md#snippets) underneath.

## I already have a window

If your script already created `Window`, add just this part before the script's final `return`. If the variable is named `window`, use `local Window = window` first. Luau names are case-sensitive.

```lua
local Home = Window:AddTab("Home", "layout-dashboard")
local Box = Home:AddSection({Title = "General", Side = "Full"})

Box:AddLabel("Ready")
```

## I have a section

If you named your section `Section`, write `local Box = Section`. You can now paste any [control](Documentation.md#controls) that starts with `Box:`.

## Which file do I need?

| File | What it gives you |
| --- | --- |
| [Library.lua](Library.lua) | The UI object. You decide which windows and controls to create. |
| [Quickstart.client.luau](examples/Quickstart.client.luau) | A complete Studio starter with a button. |
| [StudioDemo.client.luau](StudioDemo.client.luau) | A longer example with loading steps, themes and profiles. |
| `Loader.lua` | A complete demo that already creates a window and returns `window, ui` in that order. |

Use one library instance per window. If you see the demo tabs alongside your own, check which example you started from.
