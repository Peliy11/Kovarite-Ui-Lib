# Obsidian-style API compatibility

Kovarite 2.2 includes a compatibility layer for the everyday Obsidian/Linoria UI pattern. For supported calls, keep your script and change the library URL. This is source-compatible coverage for the calls below, not a full reimplementation of every Obsidian add-on.

## Quick start

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/3b3f09d2bae9fffbf31af89eba15cb7b4d55838b/Library.lua"))()

local Window = Library:CreateWindow({
    Title = "My Hub",
    Footer = "Arsenal",
    ToggleKeybind = Enum.KeyCode.RightShift,
    AutoShow = true,
})

local Tabs = {
    Main = Window:AddTab("Main", "house", "Main controls"),
    Visuals = Window:AddTab("Visuals", "eye"),
}

local Main = Tabs.Main:AddLeftGroupbox({Name = "General"})
local Enabled = Main:AddToggle("Enabled", {
    Text = "Enable feature",
    Default = false,
    Tooltip = "Turn the feature on or off",
})

Enabled:OnChanged(function(value)
    print("Enabled", value)
end)

Main:AddSlider("Amount", {
    Text = "Amount",
    Min = 0,
    Max = 100,
    Default = 25,
})

Main:AddButton("Notify", function()
    Library:Notify("Hello from Kovarite", 3)
end)

print(Library.Toggles.Enabled.Value)
```

## Supported API shapes

| Obsidian-style call | Kovarite behavior |
| --- | --- |
| `Library:CreateWindow({Title, Footer, ToggleKeybind, AutoShow, Size})` | Creates a Kovarite window. A UDim2 Size uses its pixel offsets. |
| `Window:AddTab(name, icon, description)` | Creates a tab. The third argument is treated as a description. |
| `Tab:AddGroupbox({Name, Side, Description, IconName, Visible, Collapsed, DisableCollapsing})`, `AddLeftGroupbox`, `AddRightGroupbox` | Creates native Kovarite sections with description, visibility and collapse settings. Groupboxes also expose `Show`, `Hide`, `SetVisible`, `SetDescription` and `AddTabbox`. |
| `Tab:AddTabbox(...):AddTab(name, icon)`, `AddLeftTabbox`, `AddRightTabbox` | Exposes nested tabs through Kovarite subtabs. The source API is covered; Obsidian's docked/popped-out tabbox layout is not. |
| `Group:AddToggle("Flag", {Text, Default, Tooltip, Callback})` | Supports named flag and options-table calls. |
| `AddSlider`, `AddDropdown`, `AddInput`, `AddKeyPicker`, `AddColorPicker` | Maps `Text`, `Tooltip`, `Default`, `Func`, and flag options to their Kovarite control equivalents. Slider `Rounding` becomes the matching decimal step. |
| `AddButton("Text", callback)` | Supports positional and options-table forms. |
| `AddLabel({Text = "..."})`, `AddTitle`, `AddParagraph`, `AddDivider()` | Uses the matching Kovarite text and divider controls. `AddParagraph("Title", "Body")` and the options-table form are supported. |
| `Control:SetValue(value)`, `Control:OnChanged(callback)` | Aliases Kovarite control methods. `Control.Value`, `Library.Options`, and `Library.Toggles` remain available. |
| `Library:Notify(text, duration)` | Shows a timed Kovarite toast. Table descriptions and time values are accepted. |
| `Window:ChangeTitle`, `SetFooter`, `SetAlwaysOnTop` | Changes title/status or sets the ScreenGui's regular DisplayOrder. |

## Differences to account for

Compatibility covers window, tabs, sections, common controls, callbacks, flags, basic notifications and common window actions. Obsidian-specific SaveManager/ThemeManager objects and advanced APIs such as dependency boxes, groupbox pop-outs, full tabbox pop-outs, settings panels, key tabs, viewports, video controls and UI passthrough do not have matching Kovarite features. Scripts using those APIs still need edits.

`SetAlwaysOnTop(true)` selects the highest regular ScreenGui DisplayOrder; `false` restores the configured order. Roblox-owned system menus remain on their own layer.

For Kovarite-native appearance, loading, profile and Home features, see [Reference.md](Reference.md) and [Executor.md](Executor.md).
