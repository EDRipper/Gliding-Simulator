local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Player = game:GetService("Players")
local Debris = game:GetService("Debris")

local player = Player.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local leaderstats = player:WaitForChild("leaderstats")
local diamonds = leaderstats:WaitForChild("Diamonds")

local DIAMOND_DENSITY = 20
local DIAMOND_MODEL_NAME = "Diamante"
local ZONE_X_MAX = -253.331
local ZONE_Z_MIN = -116
local ZONE_Z_MAX = 41
local SPAWN_HEIGHT = 15

_G.EffettiGlobali = true
_G.VolumeGioco = 0.5

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DiamondSystemGui"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

local rightContainer = Instance.new("Frame")
rightContainer.Size = UDim2.new(0, 180, 0, 400)
rightContainer.Position = UDim2.new(1, -190, 0.42, 0)
rightContainer.BackgroundTransparency = 1
rightContainer.Parent = screenGui

local layout = Instance.new("UIListLayout", rightContainer)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
layout.Padding = UDim.new(0, 15)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local diamFrame = Instance.new("Frame")
diamFrame.Name = "DiamondFrame"
diamFrame.Size = UDim2.new(0, 160, 0, 45)
diamFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
diamFrame.BackgroundTransparency = 0.3
diamFrame.LayoutOrder = 1
diamFrame.Parent = rightContainer
Instance.new("UICorner", diamFrame).CornerRadius = UDim.new(0, 10)

local diamIcon = Instance.new("ImageLabel", diamFrame)
diamIcon.Size = UDim2.new(0, 30, 0, 30)
diamIcon.Position = UDim2.new(0.05, 0, 0.5, -15)
diamIcon.BackgroundTransparency = 1
diamIcon.Image = "rbxassetid://6034221377"

local diamLabel = Instance.new("TextLabel", diamFrame)
diamLabel.Size = UDim2.new(0.6, 0, 1, 0)
diamLabel.Position = UDim2.new(0.35, 0, 0, 0)
diamLabel.BackgroundTransparency = 1
diamLabel.Font = Enum.Font.GothamBold
diamLabel.TextColor3 = Color3.fromRGB(0, 240, 255)
diamLabel.TextSize = 18
diamLabel.TextXAlignment = Enum.TextXAlignment.Left
diamLabel.Text = tostring(diamonds.Value)

local petButton = Instance.new("ImageButton")
petButton.Name = "PetButton"
petButton.Size = UDim2.new(0, 70, 0, 70)
petButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
petButton.Image = "rbxassetid://6034221377"
petButton.LayoutOrder = 2
petButton.Parent = rightContainer
local pCorner = Instance.new("UICorner", petButton)
pCorner.CornerRadius = UDim.new(0, 15)
local pStroke = Instance.new("UIStroke", petButton)
pStroke.Color = Color3.fromRGB(255, 255, 255)
pStroke.Thickness = 2
pStroke.Transparency = 0.5

local settingsButton = Instance.new("ImageButton")
settingsButton.Name = "SettingsButton"
settingsButton.Size = UDim2.new(0, 40, 0, 40)
settingsButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
settingsButton.Image = "rbxassetid://7072728409"
settingsButton.LayoutOrder = 3
settingsButton.Parent = rightContainer
Instance.new("UICorner", settingsButton).CornerRadius = UDim.new(0, 8)

local settingsMenu = Instance.new("Frame")
settingsMenu.Size = UDim2.new(0, 250, 0, 200)
settingsMenu.Position = UDim2.new(0.5, -125, 0.5, -100)
settingsMenu.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
settingsMenu.Visible = false
settingsMenu.Parent = screenGui
Instance.new("UICorner", settingsMenu)
Instance.new("UIStroke", settingsMenu).Thickness = 2

local menuTitle = Instance.new("TextLabel", settingsMenu)
menuTitle.Size = UDim2.new(1, 0, 0.25, 0)
menuTitle.Text = "IMPOSTAZIONI"
menuTitle.Font = Enum.Font.GothamBold
menuTitle.TextColor3 = Color3.new(1,1,1)
menuTitle.BackgroundTransparency = 1
menuTitle.TextSize = 20

local effToggle = Instance.new("TextButton", settingsMenu)
effToggle.Size = UDim2.new(0.8, 0, 0.25, 0)
effToggle.Position = UDim2.new(0.1, 0, 0.25, 0)
effToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
effToggle.Text = "EFFETTI: ON"
effToggle.Font = Enum.Font.GothamBold
effToggle.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", effToggle)

local volLabel = Instance.new("TextLabel", settingsMenu)
volLabel.Size = UDim2.new(0.8, 0, 0.2, 0)
volLabel.Position = UDim2.new(0.1, 0, 0.6, 0)
volLabel.Text = "Volume:50%"
volLabel.TextColor3 = Color3.new(0.8, 0.8, 0.8)
volLabel.BackgroundTransparency = 1
volLabel.Font = Enum.Font.Gotham

effToggle.MouseButton1Click:Connect(function()
	_G.EffettiGlobali = not _G.EffettiGlobali
	effToggle.Text = _G.EffettiGlobali and "EFFETTI: ON" or "EFFETTI: OFF"
	effToggle.BackgroundColor3 = _G.EffettiGlobali and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(170, 0, 0)
end)

settingsButton.MouseButton1Click:Connect(function()
	settingsMenu.Visible = not settingsMenu.Visible
end)

local function createDiamond()
	local source = game.Workspace:FindFirstChild(DIAMOND_MODEL_NAME)
	if not source then warn ("Modello Diamante non trovato nel workspace!") return end

	local d = source:Clone()
	d.Parent = game.Workspace
	d.Name = "ActiveDiamond"
	d.CanCollide = false
	d.Anchored = true

	local rx = math.random(ZONE_X_MAX - 400, ZONE_X_MAX - 20)
	local rz = math.random(ZONE_Z_MIN, ZONE_Z_MAX)
	d.Position = Vector3.new(rx, SPAWN_HEIGHT, rz)
	
	task.spawn(function()
		while d and d.Parent do
			d.CFrame = d.CFrame * CFrame.Angles(0, math.rad(3), 0)
			RunService.RenderStepped:Wait()
		end
	end)
	
	local info = TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
	local jumpTween = TweenService:Create(d, info, {Position = d.Position + Vector3.new(0, 4, 0)})
	jumpTween:Play()
	
	return d
end

RunService.Heartbeat:Connect(function()
	for _, obj in pairs(game.Workspace:GetChildren()) do
		if obj.Name == "ActiveDiamond" then
			local dist = (root.Position - obj.Position).Magnitude
			if dist < 10 then
				obj:Destroy()
				diamonds.Value = diamonds.Value + 1
				
				if _G.EffettiGlobali then
				
				end
				
				task.delay(3, function() createDiamond() end)
			end
		end
	end
end)

for i = 1, DIAMOND_DENSITY do
	createDiamond()
end

diamonds.Changed:Connect(function(val)
	diamLabel.Text = tostring(val)
	local t = TweenService:Create(diamFrame, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true), {Size = UDim2.new(0, 170, 0, 50)})
	t:Play()
end)

local function addHover(btn)
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.2), {ImageColor3 = Color3.fromRGB(200, 200, 200)}):Play()		
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.2), {ImageColor3 = Color3.new(1,1,1)}):Play()
	end)
end

addHover(petButton)
addHover(settingsButton)

print("Sistema Diamanti e Menu caricato con successo!")