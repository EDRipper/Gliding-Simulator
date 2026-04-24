local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local HttpService = game:GetService("HttpService")
local petsValue = player:WaitForChild("Pets")
local equippedPetsValue = player:WaitForChild("EquippedPets")
local petSlots = player:WaitForChild("PetSlots")
local equippedPetSlots = player:WaitForChild("EquippedPetSlots")
local ConfigPets = require(game:GetService("ReplicatedStorage"):WaitForChild("ConfigPets"))
local selectedPets = {}
local multiSelectMode = false

if playerGui:FindFirstChild("PetSystemGui") then
	playerGui:FindFirstChild("PetSystemGui"):Destroy()
	
end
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
if playerGui:FindFirstChild("PetGui") then
	playerGui:FindFirstChild("PetGui"):Destroy()
end
local petGui = Instance.new("ScreenGui")
petGui.Name = "PetGui"
petGui.ResetOnSpawn = false
petGui.Enabled = false
petGui.Parent = playerGui

local petMain = Instance.new("Frame")
petMain.Name = "PetMain"
petMain.ClipsDescendants = false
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
buyPetSlots.MouseButton1Click:Connect(function()
	game:GetService("MarketplaceService"):PromptProductPurchase(player, 3580482248)
end)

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
buyEquipSlots.MouseButton1Click:Connect(function()
	game:GetService("MarketplaceService"):PromptProductPurchase(player, 3580482376)
end)

local multiSelectBtn = Instance.new("TextButton")
multiSelectBtn.Size = UDim2.new(0, 90, 0, 25)
multiSelectBtn.Position = UDim2.new(0.5, 0, 0.88, 0)
multiSelectBtn.AnchorPoint = Vector2.new(0.5, 0)
multiSelectBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 150)
multiSelectBtn.Font = Enum.Font.GothamBold
multiSelectBtn.TextColor3 = Color3.new(1, 1, 1)
multiSelectBtn.TextSize = 10
multiSelectBtn.Text = "SELEZIONA"
multiSelectBtn.Parent = petGui
Instance.new("UICorner", multiSelectBtn).CornerRadius = UDim.new(0, 6)
multiSelectBtn.Active = true
multiSelectBtn.Selectable = true
multiSelectBtn.ZIndex = 50
print("MultiSelectBtn creato")

local sellSelectedBtn = Instance.new("TextButton")
sellSelectedBtn.Size = UDim2.new(0, 130, 0, 25)
sellSelectedBtn.Position = UDim2.new(0.35, 0, 0.88, 0)
sellSelectedBtn.AnchorPoint = Vector2.new(0.5, 0)
sellSelectedBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
sellSelectedBtn.Font = Enum.Font.GothamBold
sellSelectedBtn.TextColor3 = Color3.new(1, 1, 1)
sellSelectedBtn.TextSize = 10
sellSelectedBtn.Text = "VENDI SELEZIONATI (0)"
sellSelectedBtn.Visible = false
sellSelectedBtn.Parent = petGui
Instance.new("UICorner", sellSelectedBtn).CornerRadius = UDim.new(0, 6)

local cancelSelectBtn = Instance.new("TextButton")
cancelSelectBtn.Size = UDim2.new(0, 80, 0, 25)
cancelSelectBtn.Position = UDim2.new(0.65, 0, 0.88, 0)
cancelSelectBtn.AnchorPoint = Vector2.new(0.5, 0)
cancelSelectBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
cancelSelectBtn.Font = Enum.Font.GothamBold
cancelSelectBtn.TextColor3 = Color3.new(1, 1, 1)
cancelSelectBtn.TextSize = 10
cancelSelectBtn.Text = "ANNULLA"
cancelSelectBtn.Visible = false
cancelSelectBtn.Parent = petGui
Instance.new("UICorner", cancelSelectBtn).CornerRadius = UDim.new(0, 6)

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
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
	local pets = HttpService:JSONDecode(petsValue.Value)
	local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
	for i, pet in ipairs(pets) do
		local petInfo = ConfigPets.GetPetInfo(pet.nome)
		if not petInfo then continue end
		local slot = Instance.new("TextButton")
		slot.Size = UDim2.new(0, 55, 0, 55)
		slot.ZIndex = 2
		slot.LayoutOrder = i
		slot.Text = ""
		slot.Parent = petScroll
		Instance.new("UICorner", slot).CornerRadius = UDim.new(0, 8)
		local isEquipped = false
		for _, eq in pairs(equipped) do
			if eq == pet.id then isEquipped = true end
		end
		slot.BackgroundColor3 = isEquipped and Color3.fromRGB(80, 120, 80) or Color3.fromRGB(50, 70, 50)
		if isEquipped then
			local eqStroke = Instance.new("UIStroke", slot)
			eqStroke.Color = Color3.fromRGB(255, 255, 0)
			eqStroke.Thickness = 3
		end
		
		local eqLabel = Instance.new("TextLabel")
		eqLabel.ZIndex = 3
		eqLabel.Size = UDim2.new(1, 0, 0, 12)
		eqLabel.Position = UDim2.new(0, 0, 1, -12)
		eqLabel.BackgroundColor3 = isEquipped and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(60, 60, 60)
		eqLabel.BackgroundTransparency = isEquipped and 0 or 0.5
		eqLabel.Font = Enum.Font.GothamBold
		eqLabel.TextColor3 = Color3.new(1, 1, 1)
		eqLabel.TextSize = 8
		eqLabel.Text = isEquipped and "EQUIP" or ""
		eqLabel.Parent = slot
		Instance.new("UICorner", eqLabel).CornerRadius = UDim.new(0, 4)
		
		
		local isSelected = false
		for _, selId in ipairs(selectedPets) do
			if selId == pet.id then isSelected = true break end
		end
		if isSelected then
			local selStroke = Instance.new("UIStroke", slot)
			selStroke.Color = Color3.fromRGB(255, 50, 50)
			selStroke.Thickness = 3
			slot.BackgroundColor3 = Color3.fromRGB(100, 50, 50)
		end
		
		local petIcon = Instance.new("ImageLabel")
		petIcon.Size = UDim2.new(0.8, 0, 0.8, 0)
		petIcon.ZIndex = 3
		petIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
		petIcon.AnchorPoint = Vector2.new(0.5, 0.5)
		petIcon.BackgroundTransparency = 1
		petIcon.Image = pet.image or ""
		petIcon.ScaleType = Enum.ScaleType.Fit
		petIcon.Parent = slot
		slot.MouseButton1Click:Connect(function()
			if multiSelectMode then
				local found = false
				for idx, id in ipairs(selectedPets) do
					if id == pet.id then
						table.remove(selectedPets, idx)
						found = true
						break
					end
				end
				if not found then
					table.insert(selectedPets, pet.id)
				end
				sellSelectedBtn.Text = "VENDI SELEZIONATI (" .. #selectedPets .. ")"
				aggiornaPetList()
				return
			end
			local oldDetail = petGui:FindFirstChild("PetDetail")
			if oldDetail then oldDetail:Destroy() end
			
			local detail = Instance.new("Frame")
			detail.Name = "PetDetail"
			detail.Size = UDim2.new(0, 200, 0, 250)
			detail.Position = UDim2.new(0.85, 0, 0.5, 0)
			detail.AnchorPoint = Vector2.new(0.5, 0.5)
			detail.BackgroundColor3 = Color3.fromRGB(35, 55, 35)
			detail.ZIndex = 10
			detail.Active = true
			detail.Parent = petGui
			Instance.new("UICorner", detail).CornerRadius = UDim.new(0, 10)
			
			local detailClose = Instance.new("TextButton")
			detailClose.Text = "X"
			detailClose.Size = UDim2.new(0, 25, 0, 25)
			detailClose.Position = UDim2.new(0.95, 0, 0, 5)
			detailClose.AnchorPoint = Vector2.new(1, 0)
			detailClose.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
			detailClose.Font = Enum.Font.LuckiestGuy
			detailClose.TextSize = 14
			detailClose.TextColor3 = Color3.new(1, 1, 1)
			detailClose.Parent = detail
			Instance.new("UICorner", detailClose).CornerRadius = UDim.new(0, 6)
			detailClose.MouseButton1Click:Connect(function()
				detail:Destroy()
			end)
			
			local dStroke = Instance.new("UIStroke", detail)
			dStroke.Color = ConfigPets.GetRaritaColore(petInfo.rarita)
			dStroke.Thickness = 2
			
			local dImg = Instance.new("ImageLabel")
			dImg.Size = UDim2.new(0, 60, 0, 60)
			dImg.Position = UDim2.new(0.5, 0, 0, 10)
			dImg.AnchorPoint = Vector2.new(0.5, 0)
			dImg.BackgroundTransparency = 1
			dImg.Image = pet.image or ""
			dImg.ScaleType = Enum.ScaleType.Fit
			dImg.Parent = detail
			
			local dName = Instance.new("TextLabel")
			dName.Size = UDim2.new(1, 0, 0, 20)
			dName.Position = UDim2.new(0, 0, 0, 75)
			dName.BackgroundTransparency = 1
			dName.Font = Enum.Font.LuckiestGuy
			dName.TextColor3 = Color3.new(1, 1, 1)
			dName.TextSize = 14
			dName.Text = petInfo.nome
			dName.Parent = detail
			
			local dRar = Instance.new("TextLabel")
			dRar.Size = UDim2.new(1, 0, 0, 18)
			dRar.Position = UDim2.new(0, 0, 0, 95)
			dRar.BackgroundTransparency = 1
			dRar.Font = Enum.Font.GothamBold
			dRar.TextColor3 = ConfigPets.GetRaritaColore(petInfo.rarita)
			dRar.TextSize = 12
			dRar.Text = petInfo.rarita
			dRar.Parent = detail
			
			local dMulti = Instance.new("TextLabel")
			dMulti.Size = UDim2.new(1, 0, 0, 15)
			dMulti.Position = UDim2.new(0, 0, 0, 115)
			dMulti.BackgroundTransparency = 1
			dMulti.Font = Enum.Font.GothamBold
			dMulti.TextColor3 = Color3.fromRGB(255, 215, 0)
			dMulti.TextSize = 10
			dMulti.Text = "Coins x" .. petInfo.moltiplicatoreCoins
			dMulti.Parent = detail
			
			local dMult2 = Instance.new("TextLabel")
			dMult2.Size = UDim2.new(1, 0, 0, 15)
			dMult2.Position = UDim2.new(0, 0, 0, 130)
			dMult2.BackgroundTransparency = 1
			dMult2.Font = Enum.Font.GothamBold
			dMult2.TextColor3 = Color3.fromRGB(0, 240, 255)
			dMult2.TextSize = 10
			dMult2.Text = "Diamanti x" .. petInfo.moltiplicatoreDiamanti
			dMult2.Parent = detail
			
			local eqBtn = Instance.new("TextButton")
			eqBtn.Size = UDim2.new(0.85, 0, 0, 28)
			eqBtn.Position = UDim2.new(0.5, 0, 1, -65)
			eqBtn.AnchorPoint = Vector2.new(0.5, 0)
			eqBtn.Font = Enum.Font.LuckiestGuy
			eqBtn.TextColor3 = Color3.new(1, 1, 1)
			eqBtn.TextSize = 13
			eqBtn.Parent = detail
			Instance.new("UICorner", eqBtn).CornerRadius = UDim.new(0, 6)
			if isEquipped then
				eqBtn.Text = "RIMUOVI"
				eqBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
			else
				eqBtn.Text = "EQUIPAGGIA"
				eqBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
			end
			eqBtn.MouseButton1Click:Connect(function()
				if isEquipped then
					ReplicatedStorage:WaitForChild("UnequipPet"):FireServer(pet.id)
				else
					ReplicatedStorage:WaitForChild("EquipPet"):FireServer(pet.id)
				end
				local oldDetail = petGui:FindFirstChild("PetDetail")
				if oldDetail then oldDetail:Destroy() end
			end)
			local sBtn = Instance.new("TextButton")
			sBtn.Size = UDim2.new(0.85, 0, 0, 28)
			sBtn.Position = UDim2.new(0.5, 0, 1, -32)
			sBtn.AnchorPoint = Vector2.new(0.5, 0)
			sBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
			sBtn.Font = Enum.Font.LuckiestGuy
			sBtn.TextColor3 = Color3.new(1, 1, 1)
			sBtn.TextSize = 13
			sBtn.Text = "VENDI (" .. petInfo.valoreDiVendita .. " C)"
			sBtn.Parent = detail
			Instance.new("UICorner", sBtn).CornerRadius = UDim.new(0, 6)
			
			for _, child in pairs(detail:GetDescendants()) do
				if child:IsA("GuiObject") then
					child.ZIndex = 11
				end
			end
			sBtn.MouseButton1Click:Connect(function()
				sellText.Text = "Vendere " .. petInfo.nome .. " pet " .. petInfo.valoreDiVendita .. " Coins?"
				sellConfirm.Visible = true
				sellYes.MouseButton1Click:Connect(function()
					sellConfirm.Visible = false
					ReplicatedStorage:WaitForChild("SellPet"):FireServer(pet.id)
					detail:Destroy()
				end)
			end)
		end)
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
multiSelectBtn.MouseButton1Click:Connect(function()
	print("SELEZIONA PREMUTO")
	multiSelectMode = true
	selectedPets = {}
	multiSelectBtn.Visible = false
	sellSelectedBtn.Visible = true
	cancelSelectBtn.Visible = true
	aggiornaPetList()
end)

cancelSelectBtn.MouseButton1Click:Connect(function()
	multiSelectMode = false
	selectedPets = {}
	multiSelectBtn.Visible = true
	sellSelectedBtn.Visible = false
	cancelSelectBtn.Visible = false
	aggiornaPetList()
end)

sellSelectedBtn.MouseButton1Click:Connect(function()
	if #selectedPets == 0 then return end
	local totalValue = 0
	local pets = HttpService:JSONDecode(petsValue.Value)
	for _, petId in ipairs(selectedPets) do
		for _, pet in ipairs(pets) do
			if pet.id == petId then
				local info = ConfigPets.GetPetInfo(pet.nome)
				if info then totalValue = totalValue + info.valoreDiVendita end
				break
			end
		end
	end
	sellText.Text = "Vendere " .. #selectedPets .. " pet per " .. totalValue .. " Coins?"
	sellConfirm.Visible = true
	sellYes.MouseButton1Click:Connect(function()
		sellConfirm.Visible = false
		for _, petId in ipairs(selectedPets) do
			ReplicatedStorage:WaitForChild("SellPet"):FireServer(petId)
			task.wait(0.05)
		end
		selectedPets = {}
		multiSelectMode = false
		multiSelectBtn.Visible = true
		sellSelectedBtn.Visible = false
		cancelSelectBtn.Visible = false
	end)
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