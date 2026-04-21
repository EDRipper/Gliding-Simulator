local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local HttpService = game:GetService("HttpService")
local petsValue = player:WaitForChild("Pets")
local equippedPetsValue = player:WaitForChild("EquippedPets")
local petSlots = player:WaitForChild("PetSlots")
local equippedPetSlots = player:WaitForChild("EquippedPetSlots")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PetSystemGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local petButton = Instance.new("TextButton")
petButton.Name = "PetButton"
petButton.Size = UDim2.new(0, 45, 0, 45)
petButton.AnchorPoint = Vector2.new(1, 0.5)
petButton.Position = UDim2.new(1, -10, 0.50, 0)
petButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
petButton.BackgroundTransparency = 0.3
petButton.Text = ""
petButton.Parent = screenGui
Instance.new("UICorner", petButton).CornerRadius = UDim.new(0, 10)

local petBtnIcon = Instance.new("ImageLabel")
petBtnIcon.Size = UDim2.new(0.85, 0, 0.85, 0)
petBtnIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
petBtnIcon.AnchorPoint = Vector2.new(0.5, 0.5)
petBtnIcon.BackgroundTransparency = 1
petBtnIcon.Image = "rbxassetid://102390095114221"
petBtnIcon.ScaleType = Enum.ScaleType.Fit
petBtnIcon.Parent = petButton

local petGui = Instance.new("ScreenGui")
petGui.Name = "PetGui"
petGui.ResetOnSpawn = false
petGui.Enabled = false
petGui.Parent = playerGui

local petMain = Instance.new("Frame")
petMain.Name = "PetMain"
petMain.Size = UDim2.new(0.6, 0, 0.7, 0)
petMain.Position = UDim2.new(0.5, 0, 0.5, 0)
petMain.AnchorPoint = Vector2.new(0.5, 0.5)
petMain.BackgroundColor3 = Color3.fromRGB(30, 50, 30)
petMain.Parent = petGui
Instance.new("UICorner", petMain).CornerRadius = UDim.new(0, 14)
local petStroke = Instance.new("UIStroke", petMain)
petStroke.Color = Color3.fromRGB(50, 150, 50)
petStroke.Thickness = 2

local petTitle = Instance.new("TextLabel")
petTitle.Size = UDim2.new(1, 0, 0, 50)
petTitle.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
petTitle.Font = Enum.Font.LuckiestGuy
petTitle.TextColor3 = Color3.new(1, 1, 1)
petTitle.TextSize = 22
petTitle.Text = "I TUOI PET"
petTitle.Parent = petMain
Instance.new("UICorner", petTitle).CornerRadius = UDim.new(0, 14)

local petClose = Instance.new("TextButton")
petClose.Text = "X"
petClose.Size = UDim2.new(0, 35, 0, 35)
petClose.Position = UDim2.new(0.97, 0, 0.5, 0)
petClose.AnchorPoint = Vector2.new(1, 0.5)
petClose.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
petClose.Font = Enum.Font.LuckiestGuy
petClose.TextSize = 18
petClose.TextColor3 = Color3.new(1, 1, 1)
petClose.Parent = petTitle
Instance.new("UICorner", petClose).CornerRadius = UDim.new(0, 8)

local infoBar = Instance.new("Frame")
infoBar.Size = UDim2.new(1, 0, 0, 35)
infoBar.Position = UDim2.new(0, 0, 0, 50)
infoBar.BackgroundColor3 = Color3.fromRGB(35, 55, 35)
infoBar.Parent = petMain

local petCountLabel = Instance.new("TextLabel")
petCountLabel.Size = UDim2.new(0.25, 0, 1, 0)
petCountLabel.Position = UDim2.new(0.02, 0, 0, 0)
petCountLabel.BackgroundTransparency = 1
petCountLabel.Font = Enum.Font.GothamBold
petCountLabel.TextColor3 = Color3.fromRGB(200, 255, 200)
petCountLabel.TextSize = 13
petCountLabel.TextXAlignment = Enum.TextXAlignment.Left
petCountLabel.Text = "Pet: 0/40"
petCountLabel.Parent = infoBar

local buyPetSlots = Instance.new("TextButton")
buyPetSlots.Size = UDim2.new(0, 120, 0, 25)
buyPetSlots.Position = UDim2.new(0.27, 0, 0.5, 0)
buyPetSlots.AnchorPoint = Vector2.new(0, 0.5)
buyPetSlots.BackgroundColor3 = Color3.fromRGB(50, 18, 50)
buyPetSlots.Font = Enum.Font.GothamBold
buyPetSlots.TextColor3 = Color3.new(1, 1, 1)
buyPetSlots.TextSize = 11
buyPetSlots.Text = "+40 Spazi (R$)"
buyPetSlots.Parent = infoBar
Instance.new("UICorner", buyPetSlots).CornerRadius = UDim.new(0, 6)

local equippedCountLabel = Instance.new("TextLabel")
equippedCountLabel.Size = UDim2.new(0.2, 0, 1, 0)
equippedCountLabel.Position = UDim2.new(0.52, 0, 0, 0)
equippedCountLabel.BackgroundTransparency = 1
equippedCountLabel.Font = Enum.Font.GothamBold
equippedCountLabel.TextColor3 = Color3.fromRGB(255, 255, 150)
equippedCountLabel.TextSize = 13
equippedCountLabel.TextXAlignment = Enum.TextXAlignment.Left
equippedCountLabel.Text = "Equip: 0/3"
equippedCountLabel.Parent = infoBar

local buyEquipSlots = Instance.new("TextButton")
buyEquipSlots.Size = UDim2.new(0, 120, 0, 25)
buyEquipSlots.Position = UDim2.new(0.73, 0, 0.5, 0)
buyEquipSlots.AnchorPoint = Vector2.new(0, 0.5)
buyEquipSlots.BackgroundColor3 = Color3.fromRGB(180, 150, 50)
buyEquipSlots.Font = Enum.Font.GothamBold
buyEquipSlots.TextColor3 = Color3.new(1, 1, 1)
buyEquipSlots.TextSize = 11
buyEquipSlots.Text = "+1 Equip (R$)"
buyEquipSlots.Parent = infoBar
Instance.new("UICorner", buyEquipSlots).CornerRadius = UDim.new(0, 6)

local petScroll = Instance.new("ScrollingFrame")
petScroll.Size = UDim2.new(0.95, 0, 0.75, 0)
petScroll.Position = UDim2.new(0.5, 0, 0.58, 0)
petScroll.AnchorPoint = Vector2.new(0.5, 0.5)
petScroll.BackgroundTransparency = 1
petScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
petScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
petScroll.ScrollBarThickness = 6
petScroll.Parent = petMain

local petGrid = Instance.new("UIGridLayout")
petGrid.CellSize = UDim2.new(0, 55, 0, 55)
petGrid.CellPadding = UDim2.new(0, 5, 0, 5)
petGrid.FillDirection = Enum.FillDirection.Horizontal
petGrid.HorizontalAlignment = Enum.HorizontalAlignment.Left
petGrid.SortOrder = Enum.SortOrder.LayoutOrder
petGrid.Parent = petScroll

local noPetLabel = Instance.new("TextLabel")
noPetLabel.Size = UDim2.new(1, 0, 0, 50)
noPetLabel.BackgroundTransparency = 1
noPetLabel.Font = Enum.Font.GothamBold
noPetLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
noPetLabel.TextSize = 16
noPetLabel.Text = "Non hai ancora nessun pet!"
noPetLabel.Parent = petMain
noPetLabel.Position = UDim2.new(0.5, 0, 0.6, 0)
noPetLabel.AnchorPoint = Vector2.new(0.5, 0.5)

local sellConfirm = Instance.new("Frame")
sellConfirm.Size = UDim2.new(0, 280, 0, 140)
sellConfirm.Position = UDim2.new(0.5, 0, 0.5, 0)
sellConfirm.AnchorPoint = Vector2.new(0.5, 0.5)
sellConfirm.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
sellConfirm.Visible = false
sellConfirm.ZIndex = 10
sellConfirm.Parent = petGui
Instance.new("UICorner", sellConfirm).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", sellConfirm).Color = Color3.fromRGB(255, 100, 100)

local sellText = Instance.new("TextLabel")
sellText.Size = UDim2.new(0.9, 0, 0, 50)
sellText.Position = UDim2.new(0.05, 0, 0, 15)
sellText.BackgroundTransparency = 1
sellText.Font = Enum.Font.GothamBold
sellText.TextColor3 = Color3.new(1, 1, 1)
sellText.TextSize = 14
sellText.TextWrapped = true
sellText.Text = "Sei sicuro di voler vendere questo pet?"
sellText.ZIndex = 11
sellText.Parent = sellConfirm

local sellYes = Instance.new("TextButton")
sellYes.Size = UDim2.new(0.42, 0, 0, 35)
sellYes.Position = UDim2.new(0.04, 0, 1, -45)
sellYes.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
sellYes.Font = Enum.Font.LuckiestGuy
sellYes.TextColor3 =  Color3.new(1, 1, 1)
sellYes.TextSize = 14
sellYes.Text = "Vendi"
sellYes.ZIndex = 11
sellYes.Parent = sellConfirm
Instance.new("UICorner", sellYes).CornerRadius = UDim.new(0, 8)

local sellNo = Instance.new("TextButton")
sellNo.Size = UDim2.new(0.42, 0, 0, 35)
sellNo.Position = UDim2.new(0.54, 0, 1, -45)
sellNo.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
sellNo.Font = Enum.Font.LuckiestGuy
sellNo.TextColor3 = Color3.new(1, 1, 1)
sellNo.TextSize = 14
sellNo.Text = "Annulla"
sellNo.ZIndex = 11
sellNo.Parent = sellConfirm
Instance.new("UICorner", sellNo).CornerRadius = UDim.new(0, 8)


local function aggiornaContatori()
	local pets = HttpService:JSONDecode(petsValue.Value)
	local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
	petCountLabel.Text = "Pet: " .. #pets .. "/" .. petSlots.Value
	equippedCountLabel.Text = "Equip: " .. #equipped .. "/" .. equippedPetSlots.Value
	noPetLabel.Visible = #pets == 0
end

local function aggiornaPetList()
	for _, child in pairs(petScroll:GetChildren()) do
		if child:IsA("Frame") then
		 	child:Destroy()
		end
	end
	local pets = HttpService:JSONDecode(petsValue.Value)
	local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
	for i, pet in ipairs(pets) do
		local slot = Instance.new("Frame")
		slot.Size = UDim2.new(0, 55, 0, 55)
		slot.BackgroundColor3 = Color3.fromRGB(50, 70, 50)
		slot.LayoutOrder = i
		slot.Parent = petScroll
		Instance.new("UICorner", slot).CornerRadius = UDim.new(0, 8)
		local isEquipped = false
		for _ , eq in pairs(equipped) do
			if eq == pet.id then isEquipped = true end
		end
		if isEquipped then
			local eqStroke = Instance.new("UIStroke", slot)
			eqStroke.Color = Color3.fromRGB(255, 255, 0)
			eqStroke.Thickness = 2
		end
		local petIcon = Instance.new("ImageLabel")
		petIcon.Size = UDim2.new(0.8, 0, 0.8, 0)
		petIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
		petIcon.AnchorPoint = Vector2.new(0.5, 0.5)
		petIcon.BackgroundTransparency = 1
		petIcon.Image = pet.image or ""
		petIcon.ScaleType = Enum.ScaleType.Fit
		petIcon.Parent = slot
	end
	aggiornaContatori()
end

petButton.MouseButton1Click:Connect(function()
	if petGui.Enabled then
		petGui.Enabled = false
	else
		aggiornaPetList()
		petGui.Enabled = true
	end
end)

petClose.MouseButton1Click:Connect(function()
	petGui.Enabled = false
end)

sellNo.MouseButton1Click:Connect(function()
	sellConfirm.Visible = false
end)

petsValue.Changed:Connect(function()
	if petGui.Enabled then
		aggiornaPetList()
	end
end)

equippedPetsValue.Changed:Connect(function()
	if petGui.Enabled then
		aggiornaPetList()
	end
end)

petSlots.Changed:Connect(aggiornaContatori)
equippedPetSlots.Changed:Connect(aggiornaContatori)