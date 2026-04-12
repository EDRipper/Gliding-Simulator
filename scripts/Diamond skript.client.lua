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
local SPAWN_AREA = {
	Min = Vector3.new(-2150, 172, -112),
	Max = Vector3.new(-262, -291, 39)
}
local DIAMOND_DENSITY = 150
local RESPAWN_DELAY = 3

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DiamondSystemGui"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = true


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
diamIcon.Size = UDim2.new(0.3, 0, 0.85, 0)
diamIcon.Position = UDim2.new(0.02, 0, 0.075, 0)
diamIcon.BackgroundTransparency = 1
diamIcon.Image = "rbxassetid://134359558204341"
diamIcon.ScaleType = Enum.ScaleType.Fit
diamIcon.Parent = diamFrame

local diamLabel = Instance.new("TextLabel") 
diamLabel.Size = UDim2.new(0.6, 0, 1, 0)
diamLabel.Position = UDim2.new(0.33, 0, 0, 0)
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
closeButton.Text = "x"
closeButton.Size = UDim2.new(0, 35, 0, 35)
closeButton.Position = UDim2.new(0.97, 0, 0.5, 0)
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeButton.Font = Enum.Font.LuckiestGuy
closeButton.TextSize = 20
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Parent = titleLabel
Instance.new("UICorner", closeButton)

closeButton.MouseButton1Click:Connect(function() shopGui.Enabled = false end)


local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 0.85, 0)
contentFrame.Position = UDim2.new(0, 0, 0.1, 0)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

local row1 = Instance.new("Frame")
row1.Size = UDim2.new(1, 0, 0.5, 0)
row1.Position = UDim2.new(0, 0, 0, 0)
row1.BackgroundTransparency = 1
row1.Parent = contentFrame

local row2 = Instance.new("Frame")
row2.Size = UDim2.new(1, 0, 0.5, 0)
row2.Position = UDim2.new(0, 0, 0.5, 0)
row2.BackgroundTransparency = 1
row2.Parent = contentFrame

local layout1 = Instance.new("UIListLayout")
layout1.FillDirection = Enum.FillDirection.Horizontal
layout1.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout1.VerticalAlignment = Enum.VerticalAlignment.Center
layout1.Padding = UDim.new(0, 10)
layout1.Parent = row1

local layout2 = Instance.new("UIListLayout")
layout2.FillDirection = Enum.FillDirection.Horizontal
layout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout2.VerticalAlignment = Enum.VerticalAlignment.Center
layout2.Padding = UDim.new(0, 10)
layout2.Parent = row2

local diamondPackages = {
	{amount = 100, price = 50, image = "rbxassetid://134359558204341"},
	{amount = 500, price = 200, image = "rbxassetid://134359558204341"},
	{amount = 1000, price = 350, image = "rbxassetid://134359558204341"},
	{amount = 2500, price = 800, image = "rbxassetid://134359558204341"},
	{amount = 5000, price = 1500, image = "rbxassetid://134359558204341"},
	{amount = 10000, price = 2500, image = "rbxassetid://134359558204341"}	
}

local function createPackageButton(packageData, parentFrame)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0, 180, 0, 180)
	button.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
	button.Text = ""
	button.Parent = parentFrame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = button

	local imageLabel = Instance.new("ImageLabel")
	imageLabel.Size = UDim2.new(0.8, 0, 0.55, 0)
	imageLabel.ScaleType = Enum.ScaleType.Fit
	imageLabel.Position = UDim2.new(0.5, 0, 0.25, 0)
	imageLabel.AnchorPoint = Vector2.new(0.5, 0)
	imageLabel.BackgroundTransparency = 1
	imageLabel.Image = packageData.image
	imageLabel.Parent = button

	local priceLabel = Instance.new("TextLabel")
	priceLabel.Size = UDim2.new(1, 0, 0.25, 0)
	priceLabel.Position = UDim2.new(0, 0, 0.75, 0)
	priceLabel.BackgroundTransparency = 1
	priceLabel.Font = Enum.Font.GothamBold
	priceLabel.TextSize = 14
	priceLabel.TextColor3 = Color3.new(1, 1, 1)
	priceLabel.Text = formatNumber(packageData.amount) .. " = " .. packageData.price .. "R$"
	priceLabel.Parent = button
end

for i = 1, 3 do
	createPackageButton(diamondPackages[i], row1)
end
for i = 4, #diamondPackages do
	createPackageButton(diamondPackages[i], row2)
end

plusButton.MouseButton1Click:Connect(function() shopGui.Enabled = true end)

local collectSound = Instance.new("Sound", screenGui)
collectSound.SoundId = "rbxassetid://6042053626"
collectSound.Volume = 0.5

diamonds.Changed:Connect(function(newVal)
	diamLabel.Text = formatNumber(newVal)
	plusButton:TweenSize(UDim2.new(0, 34, 0, 34), "Out", "Quad", 0.1, true)
	task.delay(0.1, function()
		plusButton:TweenSize(UDim2.new(0, 30, 0, 30), "Out", "Quad", 0.1, true)
	end)

	diamFrame:TweenSize(UDim2.new(0, 165, 0, 48), "Out", "Quad", 0.1, true)
	task.delay(0.1, function()
		diamFrame:TweenSize(UDim2.new(0, 160, 0, 45), "Out", "Quad", 0.1, true)
	end)
end)

if not _G.DiamondsSpawned then
	_G.DiamondsSpawned = false
end
local function waitForCharacter()
	if not character or not character.Parent then
		character = player.Character or player.CharacterAdded:Wait()
		root = character:WaitForChild("HumanoidRootPart")
	end
end

local function getRandomPositionInArea()
	local minX = math.floor(SPAWN_AREA.Min.X)
	local maxX = math.floor(SPAWN_AREA.Max.X)
	local minY = math.floor(SPAWN_AREA.Min.Y)
	local maxY = math.floor(SPAWN_AREA.Max.Y)
	local minZ = math.floor(SPAWN_AREA.Min.Z)
	local maxZ = math.floor(SPAWN_AREA.Max.Z)

	print("🔍 Y range:", minY, "to", maxY)

	local rng = Random.new()
	return Vector3.new(
		rng:NextInteger(minX, maxX),
		rng:NextInteger(minY, maxY),
		rng:NextInteger(minZ, maxZ)
	)
end

local function isPositionFree(position)
	waitForCharacter()
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Blacklist
	rayParams.FilterDescendantsInstances = {character}

	local region = Region3.new(position - Vector3.new(2, 2, 2), position + Vector3.new(2, 2, 2))
	region = region:ExpandToGrid(4)
	local parts = workspace:FindPartsInRegion3(region, nil, 100)

	for _, part in pairs(parts) do
		if part.CanCollide and part.Name ~= "ActiveDiamond" then
			return false
		end
	end
	return true
end

local function createDiamond()
	local source = game.Workspace:FindFirstChild("Diamante")
	if not source then
		warn("Oggetto 'Diamante' non trovato in Workspace!")
		return
	end

	local attempts = 0
	local validPosition = nil

	repeat
		validPosition = getRandomPositionInArea()
		attempts = attempts + 1
	until isPositionFree(validPosition) or attempts > 500

	if attempts > 50 then
		validPosition = getRandomPositionInArea()
	end

	local d = source:Clone()
	d.Parent = game.Workspace
	d.Name = "ActiveDiamond"
	d.Position = validPosition
	print("Diamond spawned a: ", validPosition)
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
	waitForCharacter()
	if not root then return end
	for _, obj in pairs(game.Workspace:GetChildren()) do
		if obj.Name == "ActiveDiamond" then 
			if (root.Position - obj.Position).Magnitude < 12 then
				obj:Destroy()
				game:GetService("ReplicatedStorage"):WaitForChild("AddDiamonds"):FireServer(1)
				if _G.EffettiGlobali then
					collectSound:Play()
					local p = Instance.new("ParticleEmitter", root)
					p.Color = ColorSequence.new(Color3.fromRGB(0, 240, 255))
					p.Size = NumberSequence.new(0.8)
					p.Rate = 150
					p.Speed = NumberRange.new(3, 8)
					p.Lifetime = NumberRange.new(1.5)
					p.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0),
						NumberSequenceKeypoint.new(0.5, 0.3),
						NumberSequenceKeypoint.new(1, 1)
					})
					p:Emit(40)
					task.delay(2, function() p:Destroy() end)
				end
			end
		end
	end
end)

local function spawnInitialDiamonds()
	if _G.DiamondsSpawned then
		print("Diamanti già spawnati, skip")
		return
	end

	task.wait(3)

	for _, obj in pairs(game.Workspace:GetChildren()) do
		if obj.Name == "ActiveDiamond" then
			obj:Destroy()
		end
	end

	for i = 1, DIAMOND_DENSITY do
		task.spawn(function()
			createDiamond()
		end)
	end

	_G.DiamondsSpawned = true
	print("Spawned", DIAMOND_DENSITY, "diamanti iniziali")
end

spawnInitialDiamonds()
task.spawn(function()
	while true do
		task.wait(300)

		local existing = 0
		for _, obj in pairs(game.Workspace:GetChildren()) do
			if obj.Name == "ActiveDiamond" then
				existing = existing + 1
			end
		end

		local toSpawn = DIAMOND_DENSITY - existing
		if toSpawn > 0 then
			for i = 1, toSpawn do
				task.spawn(function()
					createDiamond()
				end)
			end
			print(" Respawnati", toSpawn, "diamanti (Totale target:", DIAMOND_DENSITY, ")")
		end
	end
end)