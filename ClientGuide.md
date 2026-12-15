# Kovarite 2.0 · Build your own client UI

Start here when your project already has a Kovarite library object named `UI`. The example works with the same object returned by the Studio ModuleScript. It covers the UI API after loading. Executor setup and injection are outside this guide.

## Which object do I have?

| What you have | What to do next |
| --- | --- |
| The library object, `UI` | Use the full example below. You choose every tab. |
| An existing `Window` and `UI` | Start at `local Home` below. Skip the call to `CreateWindow`. |
| The bundled demo | It already builds a window and returns `window, ui` in that order. To customize its source, add your tabs before its final return. |

Keep the variable names consistent. Luau treats `ui` and `UI` as different names.

## Build a working settings page

This example puts a notification preference and a preview button on Home. Drag the slider, then click **Preview message** to see the duration change. Turn off **Show messages** to suppress the preview.

```lua
-- UI is the library object your project already loaded.
local Window = UI:CreateWindow({
    Title = "Atlas",
    ConfigKey = "AtlasUI",
    Theme = "Lunar",
    Glass = true,
    MobileButton = game:GetService("UserInputService").TouchEnabled,
})

local Home = Window:AddTab("Home", "home")
local Messages = Home:AddSection({
    Title = "Notifications",
    Side = "Full",
    Icon = "bell",
})

Messages:AddToggle({
    Title = "Show messages",
    Flag = "messagesEnabled",
    Style = "Switch",
    Default = true,
})

Messages:AddSlider({
    Title = "Duration",
    Flag = "messageSeconds",
    Min = 1,
    Max = 10,
    Increment = 1,
    Default = 3,
    Suffix = "s",
})

Messages:AddButton({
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

Check `print(UI:StorageLabel())` after creating the window.

| Result | Meaning |
| --- | --- |
| A filename | The library selected a profile file. Check persistence by reopening the UI. |
| Session only | Settings are temporary. This is expected in Studio. |
| Unreadable file · writes disabled | Kovarite stopped writes to protect existing data. Preserve a copy before making repairs. |

For a quick check, save a five-second duration, change it to one second, and choose **Load config**. The slider should return to five seconds. A separate relaunch test confirms whether the host retains the profile across sessions.
