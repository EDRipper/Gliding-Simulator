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
end



local TweenService = game:GetService("TweenService")
local eggQueue = {}
local eggAnimationInCorso = false

local processaCodaUova
local function mostraAnimazioneUovo(petName, eggName)
	local petInfo = ConfigPets.GetPetInfo(petName)
	if not petInfo then return end
	local raritaColore = ConfigPets.GetRaritaColore(petInfo.rarita)
	local eggInfo = ConfigPets.GetEggInfo(eggName)
	
	local eggAnim = Instance.new("Frame")
	eggAnim.Size = UDim2.new(0.6, 0, 0.7, 0)
	eggAnim.Position = UDim2.new(0.5, 0, 0.5, 0)
	eggAnim.AnchorPoint = Vector2.new(0.5, 0.5)
	eggAnim.BackgroundColor3 = Color3.new(1, 1, 1)
	eggAnim.BackgroundTransparency = 0
	eggAnim.ZIndex = 20
	eggAnim.Parent = eggScreenGui
	Instance.new("UICorner", eggAnim).CornerRadius = UDim.new(0, 14)
	
	local eggImg = Instance.new("ImageLabel")
	eggImg.Size = UDim2.new(0, 150, 0, 150)
	eggImg.Position = UDim2.new(0.5, 0, 0.4, 0)
	eggImg.AnchorPoint = Vector2.new(0.5, 0.5)
	eggImg.BackgroundTransparency = 1
	eggImg.Image = eggInfo and eggInfo.image or ""
	eggImg.ScaleType = Enum.ScaleType.Fit
	eggImg.ZIndex = 21
	eggImg.Parent = eggAnim
	
	task.wait(0.1)
	TweenService:Create(eggImg, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Rotation = 15}):Play()
	task.wait(0.3)
	TweenService:Create(eggImg, TweenInfo.new(0.2, Enum.EasingStyle.Back), {Rotation = -15}):Play()
	task.wait(0.2)
	TweenService:Create(eggImg, TweenInfo.new(0.2, Enum.EasingStyle.Back), {Rotation = 20}):Play()
	task.wait(0.3)
	TweenService:Create(eggImg, TweenInfo.new(0.15, Enum.EasingStyle.Back), {Rotation = -20}):Play()
	task.wait(0.15)
	TweenService:Create(eggImg, TweenInfo.new(0.2), {Size = UDim2.new(0, 300, 0, 300), ImageTransparency = 1}):Play()
	eggAnim.BackgroundColor3 = raritaColore
	TweenService:Create(eggAnim, TweenInfo.new(0.3), {BackgroundTransparency = 0.3}):Play()
	task.wait(0.3)
	eggImg:Destroy()
	
	local petImg = Instance.new("ImageLabel")
	petImg.Size = UDim2.new(0, 0, 0, 0)
	petImg.Position = UDim2.new(0.5, 0, 0.35, 0)
	petImg.AnchorPoint = Vector2.new(0.5, 0.5)
	petImg.BackgroundTransparency = 1
	petImg.Image = petInfo.image
	petImg.ScaleType = Enum.ScaleType.Fit
	petImg.ZIndex = 21
	petImg.Parent = eggAnim
	TweenService:Create(petImg, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 150, 0, 150)}):Play()
	task.wait(0.4)
	
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, 0, 0, 30)
	nameLabel.Position = UDim2.new(0, 0, 0.55, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Font = Enum.Font.LuckiestGuy
	nameLabel.TextColor3 = Color3.new(1, 1, 1)
	nameLabel.TextSize = 28
	nameLabel.Text = petInfo.nome
	nameLabel.ZIndex = 21
	nameLabel.Parent = eggAnim
	
	local rarLabel = Instance.new("TextLabel")
	rarLabel.Size = UDim2.new(1, 0, 0, 25)
	rarLabel.Position = UDim2.new(0, 0, 0.62, 0)
	rarLabel.BackgroundTransparency = 1
	rarLabel.Font = Enum.Font.GothamBold
	rarLabel.TextColor3 = raritaColore
	rarLabel.TextSize = 20
	rarLabel.Text = petInfo.rarita
	rarLabel.ZIndex = 21
	rarLabel.Parent = eggAnim
	
	local multLabel = Instance.new("TextLabel")
	multLabel.Size = UDim2.new(1, 0, 0, 20)
	multLabel.Position = UDim2.new(0, 0, 0.68, 0)
	multLabel.BackgroundTransparency = 1
	multLabel.Font = Enum.Font.GothamBold
	multLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
	multLabel.TextSize = 16
	multLabel.Text = "Coins x" .. petInfo.moltiplicatoreCoins .. " | Diamanti x" .. petInfo.moltiplicatoreDiamanti
	multLabel.ZIndex = 21
	multLabel.Parent = eggAnim
	
	local okBtn = Instance.new("TextButton")
	okBtn.Size = UDim2.new(0, 120, 0, 40)
	okBtn.Position = UDim2.new(0.5, 0, 0.78, 0)
	okBtn.AnchorPoint = Vector2.new(0.5, 0)
	okBtn.BackgroundColor3 = raritaColore
	okBtn.Font = Enum.Font.LuckiestGuy
	okBtn.TextColor3 = Color3.new(1, 1, 1)
	okBtn.TextSize = 18
	okBtn.Text = "OK!"
	okBtn.ZIndex = 21
	okBtn.Parent = eggAnim
	Instance.new("UICorner", okBtn).CornerRadius = UDim.new(0, 8)
	
	okBtn.MouseButton1Click:Connect(function()
		if not okBtn.Visible then return end
		okBtn.Visible = false
		ReplicatedStorage:WaitForChild("EggReady"):FireServer()
		TweenService:Create(eggAnim, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
		for _, child in pairs(eggAnim:GetChildren()) do
			if child:IsA("GuiObject") then
				pcall(function()
					TweenService:Create(child, TweenInfo.new(0.3), {BackgroundTransparency = 1, TextTransparency = 1, ImageTransparency = 1}):Play()
					
				end)
			end
		end
		task.wait(0.3)
		if eggAnim and eggAnim.Parent then
			eggAnim:Destroy()
		end
		eggAnimationInCorso = false
		processaCodaUova()
	end)
end

processaCodaUova = function()
	if eggAnimationInCorso then return end
	if #eggQueue == 0 then return end
	eggAnimationInCorso = true
	local data = table.remove(eggQueue, 1)
	task.spawn(function()
		mostraAnimazioneUovo(data.petName, data.eggName)
	end)
end

petResultEvent.OnClientEvent:Connect(function(petName, eggName)
	table.insert(eggQueue, {petName = petName, eggName = eggName})
	processaCodaUova()
end)

local petFullEvent = ReplicatedStorage:WaitForChild("PetFull")
petFullEvent.OnClientEvent:Connect(function()
	local fullMsg = Instance.new("TextLabel")
	fullMsg.Size = UDim2.new(0.5, 0, 0, 50)
	fullMsg.Position = UDim2.new(0.5, 0, 0.2, 0)
	fullMsg.AnchorPoint = Vector2.new(0.5, 0)
	fullMsg.BackgroundTransparency = 1
	fullMsg.Font = Enum.Font.LuckiestGuy
	fullMsg.TextColor3 = Color3.fromRGB(255, 0, 0)
	fullMsg.TextSize = 24
	fullMsg.TextStrokeTransparency = 0
	fullMsg.Text = "Non puoi acquistare con l'inventario pieno!"
	fullMsg.ZIndex = 30
	fullMsg.Parent = eggScreenGui
	task.wait(3)
	fullMsg:Destroy()
end)