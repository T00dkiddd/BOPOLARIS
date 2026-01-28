pcall(function()
	if rconsoleclear then rconsoleclear() end
	if rconsoleprint then rconsoleprint("Welcome To BOPOLARIS V1.0.0!\n") end
end)

task.delay(4, function()
	pcall(function()
		if rconsolewarn then
			rconsolewarn("FilteringEnabled violation detected\n")
		elseif warn then
			warn("FilteringEnabled violation detected")
		end
	end)
end)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local lp = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "BOPOLARIS"
gui.ResetOnSpawn = false
gui.Parent = lp:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromScale(0.6, 0.6)
main.Position = UDim2.fromScale(0.2, 0.2)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)
main.BorderColor3 = Color3.fromRGB(0,255,140)
main.BorderSizePixel = 3
main.Active = true
main.Selectable = true

-- Drag FIX (Mouse + Touch)
do
	local dragging = false
	local dragStart
	local startPos

	local function update(input)
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end

	main.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = main.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	main.InputChanged:Connect(function(input)
		if dragging and (
			input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch
		) then
			update(input)
		end
	end)
end

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0.08,0)
title.BackgroundColor3 = Color3.fromRGB(0,255,140)
title.Text = "BOPOLARIS. (V1.0.0)"
title.TextColor3 = Color3.fromRGB(0,0,0)
title.TextScaled = true
title.Font = Enum.Font.Code

local left = Instance.new("Frame", main)
left.Position = UDim2.new(0,0,0.08,0)
left.Size = UDim2.new(0.45,0,0.92,0)
left.BackgroundColor3 = Color3.fromRGB(0,0,0)
left.BorderColor3 = Color3.fromRGB(0,255,140)
left.BorderSizePixel = 2

local right = Instance.new("Frame", main)
right.Position = UDim2.new(0.46,0,0.08,0)
right.Size = UDim2.new(0.54,0,0.92,0)
right.BackgroundColor3 = Color3.fromRGB(0,0,0)
right.BorderColor3 = Color3.fromRGB(0,255,140)
right.BorderSizePixel = 2

local function mkBtn(parent, txt, pos)
	local b = Instance.new("TextButton", parent)
	b.Size = UDim2.fromScale(0.28,0.2)
	b.Position = pos
	b.BackgroundColor3 = Color3.fromRGB(0,0,0)
	b.BorderColor3 = Color3.fromRGB(0,255,140)
	b.BorderSizePixel = 2
	b.Text = txt
	b.TextColor3 = Color3.fromRGB(0,255,140)
	b.TextScaled = true
	b.Font = Enum.Font.Code
	return b
end

local buttons = {
	{"FE AK-47\n(R6 & R15)", UDim2.fromScale(0.03,0.05), function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/sinret/rbxscript.com-scripts-reuploads-/main/ak47", true))()
	end},
	{"Polaris", UDim2.fromScale(0.36,0.05), function()
		loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Polaria-loadstring-35739"))()
	end},
	{"Bypass FE", UDim2.fromScale(0.69,0.05), function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/T00dkiddd/Emmm/main/Main.lua", true))()
	end},
	{"Ro-Exploits", UDim2.fromScale(0.03,0.3), function()
		loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-RoXploit-by-KrystalTeam-9328"))()
	end},
	{"FE Bypass\nBrook..", UDim2.fromScale(0.36,0.3), function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/T00dkiddd/FE-Bypass-Brookhaven-v1-/main/Main.lua"))()
	end},
	{"Arceus X\nNeo", UDim2.fromScale(0.69,0.3), function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/Arceus%20X%20V3"))()
	end},
	{"Caos", UDim2.fromScale(0.03,0.55), function()
		local m = Instance.new("TextLabel", gui)
		m.Size = UDim2.fromScale(1,1)
		m.BackgroundColor3 = Color3.fromRGB(0,0,0)
		m.Text = "This script is not ready, wait for the next version!"
		m.TextColor3 = Color3.fromRGB(255,255,0)
		m.TextScaled = true
		m.Font = Enum.Font.Code
		task.delay(5, function() m:Destroy() end)
	end},
	{"Lalol HUB", UDim2.fromScale(0.36,0.55), function()
		loadstring(game:HttpGet('https://raw.githubusercontent.com/Its-LALOL/LALOL-Hub/main/Backdoor-Scanner/script'))()
	end},
	{"SSP", UDim2.fromScale(0.69,0.55), function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/MagnumIceCream/SecretServicePanel/6fefdf531e86404fb41b7812e7e84b69c7ea728f/ShakesSSP"))()
	end},
}

for _,v in ipairs(buttons) do
	local b = mkBtn(left, v[1], v[2])
	b.MouseButton1Click:Connect(v[3])
end

local box = Instance.new("TextBox", right)
box.Size = UDim2.fromScale(0.75,0.75)
box.Position = UDim2.fromScale(0.05,0.05)
box.BackgroundColor3 = Color3.fromRGB(15,15,15)
box.BorderColor3 = Color3.fromRGB(0,255,140)
box.BorderSizePixel = 2
box.TextColor3 = Color3.fromRGB(180,180,180)
box.TextXAlignment = Enum.TextXAlignment.Left
box.TextYAlignment = Enum.TextYAlignment.Top
box.ClearTextOnFocus = false
box.MultiLine = true
box.Font = Enum.Font.Code
box.TextScaled = false
box.TextWrapped = true

local exe = mkBtn(right, "EXE", UDim2.fromScale(0.82,0.1))
exe.Size = UDim2.fromScale(0.15,0.25)
exe.MouseButton1Click:Connect(function()
	if box.Text ~= "" then
		loadstring(box.Text)()
	end
end)

local clr = mkBtn(right, "CLEAR", UDim2.fromScale(0.82,0.45))
clr.Size = UDim2.fromScale(0.15,0.25)
clr.MouseButton1Click:Connect(function()
	box.Text = ""
end)
