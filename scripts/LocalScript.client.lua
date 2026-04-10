local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Player = game:GetService("Players")

local player = Player.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local leaderstats = player:WaitForChild("leaderstats")
local diamonds = leaderstats:WaitForChild("Diamonds")

player.CharacterAdded:Connect(function(newChar)
	character = newChar
	root = newChar:WaitForChild("HumanoidRootPart")
end)

_G.EffettiGlobali = true

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DiamondSystemGui"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

local function formatNumber(num)
	local function format(value, suffix)
		local formatted = string.format("%.1f", value)
		if string.sub(formatted, -2) == ".0" then
			return string.sub(formatted, 1, -3) .. suffix
		else
			return formatted .. suffix
		end
	end
	if num >= 1000000000000 then return format(num / 1000000000000, "T")
	elseif num >= 1000000000 then return format(num / 1000000000, "B")
	elseif num >= 1000000 then return format(num / 1000000, "M")
	elseif num >= 1000 then return format(num / 1000, "k")
	else return tostring(num) end
end

local diamFrame = Instance.new("Frame")
diamFrame.Name = "DiamondFrame"
diamFrame.Size = UDim2.new(0, 160, 0, 45)
diamFrame.AnchorPoint = Vector2.new(1, 0.5)
diamFrame.Position = UDim2.new(1, -10, 0.42, 0)
diamFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
diamFrame.BackgroundTransparency = 0.3
diamFrame.Parent = screenGui
Instance.new("UICorner", diamFrame).CornerRadius = UDim.new(0, 10)

local diamIcon = Instance.new("ImageLabel")
diamIcon.Size = UDim2.new(0.25, 0, 0.8, 0)
diamIcon.Position = UDim2.new(0.05, 0, 0.1, 0)
diamIcon.BackgroundTransparency = 1
diamIcon.Image = "rbxassetid://13426214227"
diamIcon.ScaleType = Enum.ScaleType.Fit
diamIcon.Parent = diamFrame

local diamLabel = Instance.new("TextLabel") 
diamLabel.Size = UDim2.new(0.65, 0, 1, 0)
diamLabel.Position = UDim2.new(0.35, 0, 0, 0)
diamLabel.BackgroundTransparency = 1
diamLabel.Font = Enum.Font.GothamBold
diamLabel.TextColor3 = Color3.fromRGB(0, 240, 255)
diamLabel.TextSize = 18
diamLabel.TextXAlignment = Enum.TextXAlignment.Left
diamLabel.Text = formatNumber(diamonds.Value)
diamLabel.Parent = diamFrame

local plusButton = Instance.new("TextButton")
plusButton.Name = "PlusButton"
plusButton.Size = UDim2.new(0, 30, 0, 30)
plusButton.Position = UDim2.new(1, -35, 0.5, 0)
plusButton.AnchorPoint = Vector2.new(0.5, 0.5)
plusButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
plusButton.Text = "+"
plusButton.Font = Enum.Font.GothamBold
plusButton.TextSize = 18
plusButton.TextColor3 = Color3.new(1, 1, 1)
plusButton.Parent = diamFrame
Instance.new("UICorner", plusButton).CornerRadius = UDim.new(0, 5)

local shopGui = Instance.new("ScreenGui")
shopGui.Name = "DiamondShopGui"
shopGui.Enabled = false
shopGui.Parent = screenGui.Parent

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0.7, 0, 0.8, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 45, 75)
mainFrame.Parent = shopGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

local titleLabel = Instance.new("TextLabel")
titleLabel.Text = "Negozio Diamanti"
titleLabel.Size = UDim2.new(1, 0, 0.1, 0)
titleLabel.BackgroundColor3 = Color3.fromRGB(25, 75, 120)
titleLabel.Font = Enum.Font.LuckiestGuy
titleLabel.TextSize = 28
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.Parent = mainFrame

local closeButton = Instance.new("TextButton")
closeButton.Text = "X"
closeButton.Size = UDim2.new(0, 35, 0, 35)
closeButton.Position = UDim2.new(0.97, 0, 0.5, 0)
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeButton.TextSize = 20
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Parent = titleLabel
Instance.new("UICorner", closeButton)

closeButton.MouseButton1Click:Connect(function() shopGui.Enabled = false end)
plusButton.MouseButton1Click:Connect(function() shopGui.Enabled = true end)

local collectSound = Instance.new("Sound", screenGui)
collectSound.SoundId = "rbxassetid://6042053626"
collectSound.Volume = 0.5

diamonds.Changed:Connect(function(newVal)
	diamLabel.Text = formatNumber(newVal)
	diamFrame:TweenSize(UDim2.new(0, 165, 0, 48), "Out", "Quad", 0.1, true)
	task.delay(0.1, function()
		diamFrame:TweenSize(UDim2.new(0, 160, 0, 45), "Out", "Quad", 0.1, true)
	end)
end)

local function createDiamond()
	local source = game.Workspace:FindFirstChild("Diamante")
	if not source then return end
	local d = source:Clone()
	d.Parent = game.Workspace
	d.Name = "ActiveDiamond"
	d.Position = Vector3.new(math.random(-650, -270), math.random(261, 313), math.random(-116, 41))
	d.Anchored = true
	d.CanCollide = false

	task.spawn(function()
		while d and d.Parent do
			d.CFrame = d.CFrame * CFrame.Angles(0, math.rad(3), 0)
			RunService.RenderStepped:Wait()
		end
	end)
	return d
end

RunService.Heartbeat:Connect(function()
	if not root then return end
	for _, obj in pairs(game.Workspace:GetChildren()) do
		if obj.Name == "ActiveDiamond" then 
			if (root.Position - obj.Position).Magnitude < 12 then
				obj:Destroy()
				diamonds.Value = diamonds.Value + 1
				if _G.EffettiGlobali then
					collectSound:Play()
					local p = Instance.new("ParticleEmitter", root)
					p.Color = ColorSequence.new(Color3.fromRGB(0, 240, 255))
					p.Size = NumberSequence.new(0.5)
					p.Rate = 100
					p.Speed = NumberRange.new(5, 10)
					p.Lifetime = NumberRange.new(0.5)
					p:Emit(20)
					task.delay(0.5, function() p:Destroy() end)
				end
				task.delay(3, createDiamond)
			end
		end
	end
end)

for i = 1, 20 do createDiamond() end