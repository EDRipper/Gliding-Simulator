local player = game:GetService("Players").LocalPlayer

local character = player.Character or player.CharacterAdded:Wait()

local playerGui = player:WaitForChild("PlayerGui")


local SoundService = game:GetService("SoundService")

local clickSound = SoundService:WaitForChild("ClickSound")



local screenGui = Instance.new("ScreenGui")

screenGui.Name = "TopMenuGui"

screenGui.ResetOnSpawn = false

screenGui.Parent = playerGui


local topContainer = Instance.new("Frame")

topContainer.Name = "TopButtonContainer"

topContainer.Size = UDim2.new(0.4, 0, 0.08, 0)

topContainer.Position = UDim2.new(0.5, 0, 0, 0)

topContainer.AnchorPoint = Vector2.new(0.5, 0)

topContainer.BackgroundTransparency = 1

topContainer.Parent = screenGui

local erroreAttuale = nil

local function mostraErrore(messaggio)
	if erroreAttuale and erroreAttuale.Parent then
		erroreAttuale:Destroy()
	end
	
	local erroreLabel = Instance.new("TextLabel")
	erroreLabel.Name = "ErroreTP"
	erroreLabel.Parent = screenGui
	erroreLabel.Size =UDim2.new(0.4, 0, 0.05, 0)
	erroreLabel.Position = UDim2.new(0.5,0,0.1,0)
	erroreLabel.AnchorPoint = Vector2.new(0.5, 0)
	erroreLabel.BackgroundTransparency = 1
	erroreLabel.Text = messaggio:upper()
	erroreLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
	erroreLabel.Font = Enum.Font.LuckiestGuy
	erroreLabel.TextSize = 18

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 2
	stroke.Parent = erroreLabel
	
	erroreAttuale = erroreLabel

	task.delay(3, function()
		if erroreLabel and erroreLabel.Parent then
			erroreLabel:Destroy()
			if erroreAttuale == erroreLabel then
				erroreAttuale = nil
			end
		end
	end)
end

local function pulisciTuttiGliErrori()
	for _, child in pairs(screenGui:GetChildren()) do
		if child.Name == "ErroreTP" then
			child:Destroy()
		end
	end
	erroreAttuale = nil
end

player.CharacterAdded:Connect(function()
	pulisciTuttiGliErrori()
end)
player.CharacterRemoving:Connect(function()
	pulisciTuttiGliErrori()
end)


local layout = Instance.new("UIListLayout")

layout.FillDirection = Enum.FillDirection.Horizontal

layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

layout.VerticalAlignment = Enum.VerticalAlignment.Center

layout.Padding = UDim.new(0, 12)

layout.Parent = topContainer


local function createTopButton(name, text, color)

	local button = Instance.new("TextButton")

	button.Name = name

	button.Text = text:upper()

	button.Size = UDim2.new(0.25, 0, 0.8, 0)

	button.BackgroundColor3 = color

	button.Font = Enum.Font.LuckiestGuy

	button.TextColor3 = Color3.new(1, 1, 1)

	button.TextSize = 20

	button.BorderSizePixel = 0

	button.Parent = topContainer


	-- CORREZIONE: UIStroke per il bordo nero

	local uiStroke = Instance.new("UIStroke")

	uiStroke.Thickness = 2.5

	uiStroke.Color = Color3.new(0, 0, 0)

	uiStroke.Parent = button


	-- CORREZIONE: UICorner per gli angoli tondi (basta uno)

	local uiCorner = Instance.new("UICorner")

	uiCorner.CornerRadius = UDim.new(0, 5)

	uiCorner.Parent = button


	return button

end


local glidingBtn = createTopButton("Gliding", "Gliding", Color3.fromRGB(0, 170, 255))

local hobbyBtn = createTopButton("Hobby", "Hobby", Color3.fromRGB(255, 0, 0))

local shopBtn = createTopButton("Shop", "Shop", Color3.fromRGB(135, 90, 60))


local function teleportPlayer(targetVector)

	local char = player.Character

	if char and char:FindFirstChild("HumanoidRootPart") then

		char.HumanoidRootPart.CFrame = CFrame.new(targetVector + Vector3.new(0, 3, 0))

	end

end


shopBtn.MouseButton1Click:Connect(function() 
	clickSound:Play()
	local char = player.Character
	if not char or not char:FindFirstChild("Humanoid") or char.Humanoid.Health <= 0 then return end
	if _G.StatoVolo == true then
		mostraErrore("Non puoi teletrasportarti mentre voli!")
	else
		teleportPlayer(Vector3.new(1096.5, 4.57, 1679))
	end
end)


hobbyBtn.MouseButton1Click:Connect(function() 
	clickSound:Play()
	local char = player.Character
	if not char or not char:FindFirstChild("Humanoid") or char.Humanoid.Health <=0 then return end
	if _G.StatoVolo == true then
		mostraErrore("Non puoi teletrasportarti mentre voli!")
	else
		teleportPlayer(Vector3.new(17383, 30.66, -31))
	end
end)


glidingBtn.MouseButton1Click:Connect(function()
	clickSound:Play()
	local char = player.Character
	if not char or not char:FindFirstChild("Humanoid") or char.Humanoid.Health <= 0 then return end
	if _G.StatoVolo == true then
		mostraErrore("Non puoi teletrasportarti mentre voli!")
	else
		teleportPlayer(Vector3.new(-203.6, 137.327, -34.2))
	end
end)