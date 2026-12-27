-- Kovarite check: finds out why the menu does not load. Shows the result on screen and in the console (F9).
local Repo = "https://raw.githubusercontent.com/Peliy11/Kovarite-Ui-Lib/main/"
local Lines, Label = {}, nil
local function Say(Text)
	table.insert(Lines, Text)
	print("[Kovarite check] " .. Text)
	if Label then
		Label.Text = table.concat(Lines, "\n")
	end
end
pcall(function()
	local Gui = Instance.new("ScreenGui")
	Gui.Name, Gui.ResetOnSpawn, Gui.DisplayOrder = "KovariteCheck", false, 9999
	if not pcall(function() Gui.Parent = gethui and gethui() or game:GetService("CoreGui") end) or not Gui.Parent then
		Gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 5)
	end
	Label = Instance.new("TextButton")
	Label.Size, Label.Position = UDim2.fromOffset(460, 330), UDim2.fromOffset(12, 60)
	Label.BackgroundColor3, Label.TextColor3 = Color3.fromRGB(20, 20, 26), Color3.new(1, 1, 1)
	Label.TextSize, Label.Font, Label.TextWrapped = 14, Enum.Font.Code, true
	Label.TextXAlignment, Label.TextYAlignment = Enum.TextXAlignment.Left, Enum.TextYAlignment.Top
	Label.Text, Label.Parent = "", Gui
	Label.MouseButton1Click:Connect(function() Gui:Destroy() end)
end)

-- Runs one step. Reports the error, or that it never finished.
local function Step(Name, Func)
	local Done, Ok, Result = false, false, nil
	task.spawn(function()
		Ok, Result = pcall(Func)
		Done = true
	end)
	local Start = os.clock()
	while not Done and os.clock() - Start < 15 do
		task.wait()
	end
	if Done and Ok then
		Say("OK    " .. Name)
		return Result
	end
	Say("FAIL  " .. Name .. ": " .. (Done and tostring(Result) or "no answer after 15 seconds"))
	return nil
end

Say("Kovarite check (click this box to close it)")
pcall(function()
	local Identify = identifyexecutor or getexecutorname
	Say("Executor: " .. (Identify and tostring((Identify())) or "unknown"))
end)
pcall(function()
	Say("Platform: " .. game:GetService("UserInputService"):GetPlatform().Name)
end)
local Missing = {}
for Name, Func in { getgenv = getgenv or false, gethui = gethui or false, cloneref = cloneref or false, writefile = writefile or false, readfile = readfile or false, isfile = isfile or false, isfolder = isfolder or false, makefolder = makefolder or false, listfiles = listfiles or false, getcustomasset = getcustomasset or false } do
	if not Func then
		table.insert(Missing, Name)
	end
end
table.sort(Missing)
Say("Missing functions: " .. (#Missing > 0 and table.concat(Missing, ", ") or "none"))

local Loaded = {}
for _, File in { "Library.lua", "addons/ThemeManager.lua", "addons/SaveManager.lua" } do
	local Source = Step("download " .. File, function()
		return game:HttpGet(Repo .. File)
	end)
	local Chunk = Source and Step("compile " .. File, function()
		return assert(loadstring(Source))
	end)
	Loaded[File] = Chunk and Step("run " .. File, function()
		return assert(Chunk(), "returned nothing")
	end)
end
local Library = Loaded["Library.lua"]
if Library then
	Step("open a window", function()
		local Window = Library:CreateWindow({ Title = "Kovarite check" })
		Window:AddTab("Test", "check"):AddLeftGroupbox("It works"):AddLabel("The menu loads here.")
	end)
end
Say("Done. Send a screenshot of this.")
