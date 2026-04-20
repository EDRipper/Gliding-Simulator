local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ConfigPets = require(ReplicatedStorage:WaitForChild("ConfigPets"))

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local petResultEvent = ReplicatedStorage:WaitForChild("PetResult")

local eggScreenGui = Instance.new("ScreenGui")
eggScreenGui.Name = "eggGui"
eggScreenGui.ResetOnSpawn = false
eggScreenGui.Parent = playerGui

for eggName, eggInfo in pairs(ConfigPets.Uova) do
	local eggPart = workspace:FindFirstChild(eggName)
	if not eggPart then continue end
	
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "EggBillBoard"
	billboard.Size = UDim2.new(0, 280, 0, 320)
	billboard.StudsOffset = Vector3.new(0, 5, 0)
	billboard.AlwaysOnTop = true
	billboard.MaxDistance = 25
	billboard.Parent = eggPart
	
	local mainFrame = Instance.new("Frame")
	mainFrame.Size = UDim2.new(1, 0, 1, 0)
	mainFrame.BackgroundTransparency = 1
	mainFrame.Parent = billboard
	
	local eggImage = Instance.new("ImageLabel")
	eggImage.Size = UDim2.new(0, 80, 0, 80)
	eggImage.Position = UDim2.new(0.5, 0, 0, 5)
	eggImage.AnchorPoint = Vector2.new(0.5, 0)
	eggImage.BackgroundTransparency = 1
	eggImage.Image = eggInfo.image
	eggImage.ScaleType = Enum.ScaleType.Fit
	eggImage.Parent = mainFrame
	
	local eggTitle = Instance.new("TextLabel")
	eggTitle.Size = UDim2.new(1, 0, 0, 20)
	eggTitle.Position = UDim2.new(0, 0, 0, 88)
	eggTitle.BackgroundTransparency = 1
	eggTitle.Font = Enum.Font.LuckiestGuy
	eggTitle.TextColor3 = Color3.new(1, 1, 1)
	eggTitle.TextStrokeTransparency = 0
	eggTitle.TextSize = 16
	eggTitle.Text = eggInfo.nome
	eggTitle.Parent = mainFrame
	
	local petListFrame = Instance.new("Frame")
	petListFrame.Size = UDim2.new(1, 0, 0, 110)
	petListFrame.Position = UDim2.new(0, 0, 0, 112)
	petListFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	petListFrame.BackgroundTransparency = 0.3
	petListFrame.Parent = mainFrame
	Instance.new("UICorner", petListFrame).CornerRadius = UDim.new(0, 8)
	
	local petListLayout = Instance.new("UIListLayout")
	petListLayout.FillDirection = Enum.FillDirection.Horizontal
	petListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	petListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	petListLayout.Padding = UDim.new(0, 4)
	petListLayout.Parent = petListFrame
	
	for _, petData in ipairs(eggInfo.pets) do
		local petInfo = ConfigPets.GetPetInfo(petData.nome)
		if not petInfo then continue end
		
		local petSlot = Instance.new("Frame")
		petSlot.Size = UDim2.new(0, 50, 0, 90)
		petSlot.BackgroundColor3 = ConfigPets.GetRaritaColore(petInfo.rarita)
		petSlot.BackgroundTransparency = 0.3
		petSlot.Parent = petListFrame
		Instance.new("UICorner", petSlot).CornerRadius = UDim.new(0, 6)
		
		local petIcon = Instance.new("ImageLabel")
		petIcon.Size = UDim2.new(0, 40, 0, 40)
		petIcon.Position = UDim2.new(0.5, 0, 0, 5)
		petIcon.AnchorPoint = Vector2.new(0.5, 0)
		petIcon.BackgroundTransparency = 1
		petIcon.Image = petInfo.image
		petIcon.ScaleType = Enum.ScaleType.Fit
		petIcon.Parent = petSlot
		
		local petName = Instance.new("TextLabel")
		petName.Size = UDim2.new(1, 0, 0, 15)
		petName.Position = UDim2.new(0, 0, 0, 48)
		petName.BackgroundTransparency = 1
		petName.Font = Enum.Font.GothamBold
		petName.TextColor3 = Color3.new(1, 1, 1)
		petName.TextSize = 8
		petName.Text = petInfo.nome
		petName.TextWrapped = true
		petName.Parent = petSlot
		
		local petChance = Instance.new("TextLabel")
		petChance.Size = UDim2.new(1, 0, 0, 15)
		petChance.Position = UDim2.new(0, 0, 1, -18)
		petChance.BackgroundTransparency = 1
		petChance.Font = Enum.Font.GothamBold
		petChance.TextColor3 = Color3.fromRGB(255, 255, 150)
		petChance.TextSize = 10
		petChance.Text = petData.probabilita .. "%"
		petChance.Parent = petSlot
	end
	
	local buttonFrame = Instance.new("Frame")
	buttonFrame.Size = UDim2.new(1, 0, 0, 80)
	buttonFrame.Position = UDim2.new(0, 0, 0, 228)
	buttonFrame.BackgroundTransparency = 1
	buttonFrame.Parent = mainFrame
	
	local buy1Layout = Instance.new("UIListLayout")
	buy1Layout.FillDirection = Enum.FillDirection.Horizontal
	buy1Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	buy1Layout.VerticalAlignment = Enum.VerticalAlignment.Center
	buy1Layout.Padding = UDim.new(0, 10)
	buy1Layout.Parent = buttonFrame
	
	local buy1Btn = Instance.new("TextButton")
	buy1Btn.Size = UDim2.new(0, 110, 0, 45)
	buy1Btn.TextSize = 14
	buy1Btn.BackgroundColor3 = eggInfo.compra1Colore
	buy1Btn.Font = Enum.Font.LuckiestGuy
	buy1Btn.TextColor3 = Color3.new(1, 1, 1)
	buy1Btn.Text = "Compra 1\n" .. eggInfo.prezzo .. " " .. eggInfo.valuta
	buy1Btn.Parent = buttonFrame
	Instance.new("UICorner", buy1Btn).CornerRadius = UDim.new(0, 8)
	
	local buy3Btn = Instance.new("TextButton")
	buy3Btn.Size = UDim2.new(0, 110, 0, 45)
	buy3Btn.BackgroundColor3 = eggInfo.compra3Colore
	buy3Btn.Font = Enum.Font.LuckiestGuy
	buy3Btn.TextColor3 = Color3.new(1, 1, 1)
	buy3Btn.TextSize = 14
	buy3Btn.Text = "Compra 3\n(Gamepass)"
	buy3Btn.Parent = buttonFrame
	Instance.new("UICorner", buy3Btn).CornerRadius = UDim.new(0, 8)
end

local resultFrame = Instance.new("Frame")
resultFrame.Size = UDim2.new(0, 300, 0, 200)
resultFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
resultFrame.AnchorPoint = Vector2.new(0.5, 0.5)
resultFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
resultFrame.Visible = false
resultFrame.ZIndex = 10
resultFrame.Parent = eggScreenGui
Instance.new("UICorner", resultFrame).CornerRadius = UDim.new(0, 14)

local resultStroke = Instance.new("UIStroke", resultFrame)
resultStroke.Thickness = 2

local resultTitle = Instance.new("TextLabel")
resultTitle.Size = UDim2.new(1, 0, 0, 40)
resultTitle.BackgroundTransparency = 1
resultTitle.Font = Enum.Font.LuckiestGuy
resultTitle.TextSize = 22
resultTitle.Text = "HAI OTTENUTO!"
resultTitle.ZIndex = 11
resultTitle.Parent = resultFrame

local resultIcon = Instance.new("ImageLabel")
resultIcon.Size = UDim2.new(0, 80, 0, 80)
resultIcon.Position = UDim2.new(0.5, 0, 0, 45)
resultIcon.AnchorPoint = Vector2.new(0.5, 0)
resultIcon.BackgroundTransparency = 1
resultIcon.ZIndex = 11
resultIcon.ScaleType = Enum.ScaleType.Fit
resultIcon.Parent = resultFrame

local resultName = Instance.new("TextLabel")
resultName.Size = UDim2.new(1, 0, 0, 25)
resultName.Position = UDim2.new(0, 0, 0, 130)
resultName.BackgroundTransparency = 1
resultName.Font = Enum.Font.LuckiestGuy
resultName.TextSize = 18
resultName.ZIndex = 11
resultName.Parent = resultFrame

local resultRarita = Instance.new("TextLabel")
resultRarita.Size = UDim2.new(1, 0, 0, 20)
resultRarita.Position = UDim2.new(0, 0, 0, 155)
resultRarita.BackgroundTransparency = 1
resultRarita.Font = Enum.Font.GothamBold
resultRarita.TextSize = 14
resultRarita.ZIndex = 11
resultRarita.Parent = resultFrame

local resultClose = Instance.new("TextButton")
resultClose.Size = UDim2.new(0, 35, 0, 35)
resultClose.Position = UDim2.new(0.97, 0, 0, 5)
resultClose.AnchorPoint = Vector2.new(1, 0)
resultClose.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
resultClose.Font = Enum.Font.LuckiestGuy
resultClose.TextSize = 18
resultClose.Text = "X"
resultClose.ZIndex = 11
resultClose.Parent = resultFrame
Instance.new("UICorner", resultClose).CornerRadius = UDim.new(0, 8)

resultClose.MouseButton1Click:Connect(function()
	resultFrame.Visible = false
end)

petResultEvent.OnClientEvent:Connect(function(petName)
	local petInfo = ConfigPets.GetPetInfo(petName)
	if not petInfo then return end
	local raritaColore = ConfigPets.GetRaritaColore(petInfo.rarita)
	resultStroke.Color = raritaColore
	resultIcon.Image = petInfo.image
	resultName.Text = petInfo.nome
	resultName.TextColor3 = Color3.new(1, 1, 1)
	resultRarita.Text = petInfo.rarita
	resultRarita.TextColor3 = raritaColore
	resultFrame.Visible = true
end)