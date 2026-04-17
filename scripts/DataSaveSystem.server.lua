local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local PlayerDataStore = DataStoreService:GetDataStore("PlayerData_v1")

local DEFAULT_DATA = {
	Coins = 0,
	Diamonds = 0,
	EquippedGlider = "GliderModel",
	OwnedGliders = {"GliderModel"},
	Rebirths = 0,
	Pets = {},
	EquippedPets = {},
	PetSlots = 40,
	EquippedPetSlots = 3
}

local isSaving = {}
local dataLoaded = {}

local function loadPlayerData(player)
	local success, data = pcall(function()
		return PlayerDataStore:GetAsync("Player_" .. player.UserId)
	end)
	if success and data then
		if not data.OwnedGliders then
			data.OwnedGliders = {"GliderModel"}
		end
		if not data.Rebirths then
			data.Rebirths = 0
		end
		if not data.Pets then data.Pets = {} end
		if not data.EquippedPets then data.EquippedPets = {} end
		if not data.PetSlots then data.PetSlots = 40 end
		if not data.EquippedPetSlots then data.EquippedPetSlots = 3 end
		return data
	else
		return DEFAULT_DATA
	end
end

local function savePlayerData(player)
	if isSaving[player.UserId] then return end
	if not dataLoaded[player.UserId] then return end

	local leaderstats = player:FindFirstChild("leaderstats")
	local equippedGlider = player:FindFirstChild("EquippedGlider")

	if not leaderstats then return end

	local coins = leaderstats:FindFirstChild("Coins")
	local diamonds = leaderstats:FindFirstChild("Diamonds")
	local ownedGliders = player:FindFirstChild("OwnedGliders")
	local rebirths = player:FindFirstChild("Rebirths")
	local petsValue = player:FindFirstChild("Pets")
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	local petSlots = player:FindFirstChild("PetSlots")
	local equippedPetSlots = player:FindFirstChild("EquippedPetSlots")

	local dataToSave = {
		Coins = coins and coins.Value or 0,
		Diamonds = diamonds and diamonds.Value or 0,
		EquippedGlider = equippedGlider and equippedGlider.Value or "GliderModel",
		OwnedGliders = ownedGliders and string.split(ownedGliders.Value, ",") or {"GliderModel"},
		Rebirths = rebirths and rebirths.Value or 0,
		Pets = petsValue and game:GetService("HttpService"):JSONDecode(petsValue.Value) or {},
		EquippedPets = equippedPetsValue and game:GetService("HttpService"):JSONDecode(equippedPetsValue.Value) or {},
		PetSlots = petSlots and petSlots.Value or 40,
		EquippedPetSlots = equippedPetSlots and equippedPetSlots.Value or 3
	}

	isSaving[player.UserId] = true
	local success, err = pcall(function()
		PlayerDataStore:SetAsync("Player_" .. player.UserId, dataToSave)
	end)

	isSaving[player.UserId] = false
	if success then
		print("Salvato " .. player.Name .. ": " .. dataToSave.Coins .. " Coins, " .. dataToSave.Diamonds .. " Diamonds")
	else
		warn("Errore salvataggio per " .. player.Name .. ": " .. tostring(err))
	end
end

Players.PlayerAdded:Connect(function(player)
	local data = loadPlayerData(player)

	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = data.Coins
	coins.Parent = leaderstats

	local diamonds = Instance.new("IntValue")
	diamonds.Name = "Diamonds"
	diamonds.Value = data.Diamonds
	diamonds.Parent = leaderstats

	local equippedGlider = Instance.new("StringValue")
	equippedGlider.Name = "EquippedGlider"
	equippedGlider.Value = data.EquippedGlider
	equippedGlider.Parent = player
	local ownedGliders = Instance.new("StringValue")
	ownedGliders.Name = "OwnedGliders"
	ownedGliders.Value = table.concat(data.OwnedGliders, ",")
	ownedGliders.Parent = player
	local rebirths = Instance.new("IntValue")
	rebirths.Name = "Rebirths"
	rebirths.Value = data.Rebirths
	rebirths.Parent = player
	local petsValue = Instance.new("StringValue")
	petsValue.Name = "Pets"
	petsValue.Value = game:GetService("HttpService"):JSONEncode(data.Pets)
	petsValue.Parent = player
	
	local equippedPetsValue = Instance.new("StringValue")
	equippedPetsValue.Name = "EquippedPets"
	equippedPetsValue.Value = game:GetService("HttpService"):JSONEncode(data.EquippedPets)
	equippedPetsValue.Parent = player
	
	local petSlots = Instance.new("IntValue")
	petSlots.Name = "PetSlots"
	petSlots.Value = data.PetSlots
	petSlots.Parent = player
	
	local equippedPetSlots = Instance.new("IntValue")
	equippedPetSlots.Name = "EquippedPetSlots"
	equippedPetSlots.Value = data.EquippedPetSlots
	equippedPetSlots.Parent = player
	
	
	
	dataLoaded[player.UserId] = true
	print("Caricato " .. player.Name .. ": " .. data.Coins .. " Coins, " .. data.Diamonds .. " Diamonds, " .. data.EquippedGlider)
end)

Players.PlayerRemoving:Connect(function(player)
	if dataLoaded[player.UserId] then
		savePlayerData(player)
	end

	isSaving[player.UserId] = nil
	dataLoaded[player.UserId] = nil
	print("👋 " .. player.Name .. " uscito - dati salvati")
end)

-- Backup automatico ogni 60 secondi
task.spawn(function()
	while true do
		task.wait(60)
		for _, player in pairs(Players:GetPlayers()) do
			savePlayerData(player)
		end
		print("Backup automatico completato")
	end
end)

-- Salvataggio prima della chiusura
game:BindToClose(function()
	print(" Server in chiusura...")

	for _, player in pairs(Players:GetPlayers()) do
		savePlayerData(player)
	end

	if RunService:IsStudio() then
		task.wait(3)
	else
		task.wait(5)
	end

	print("Chiusura completata")
end)