local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ConfigRebirth = require(ReplicatedStorage:WaitForChild("ConfigRebirth"))
local ConfigPets = require(ReplicatedStorage:WaitForChild("ConfigPets"))
local HttpService = game:GetService("HttpService")
local sellPetEvent = ReplicatedStorage:WaitForChild("SellPet")
local equipPetEvent = ReplicatedStorage:WaitForChild("EquipPet")
local unequipPetEvent = ReplicatedStorage:WaitForChild("UnequipPet")
local addCoins = ReplicatedStorage:WaitForChild("AddCoins")
local addDiamonds = ReplicatedStorage:WaitForChild("AddDiamonds")
local removeCoins = ReplicatedStorage:WaitForChild("RemoveCoins")

addCoins.OnServerEvent:Connect(function(player, amount)
	if typeof(amount) ~= "number" then return end
	amount = math.floor(math.abs(amount))
	if amount <= 0 or amount > 10000 then return end
	local coins = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins")
	local rebirths = player:FindFirstChild("Rebirths")
	local moltiplicatore = ConfigRebirth.GetMoltiplicatore(rebirths and rebirths.Value or 0)
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	local petMultCoins = 1
	if equippedPetsValue then
		local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
		local petsValue = player:FindFirstChild("Pets")
		if petsValue then
			local pets = HttpService:JSONDecode(petsValue.Value)
			local petNames = {}
			for _, eqId in pairs(equipped) do
				for _, pet in pairs(pets) do
					if pet.id == eqId then
						table.insert(petNames, pet.nome)
					end
				end
			end
			petMultCoins = ConfigPets.CalcolaMoltiplicatorePets(petNames)
		end
	end
	if coins then
		coins.Value = coins.Value + math.floor(amount * moltiplicatore * petMultCoins)
	end
end)

addDiamonds.OnServerEvent:Connect(function(player, amount)
	if typeof(amount) ~= "number" then return end
	amount = math.gloor(math.abs(amount))
	if amount <= 0 or amount > 10000 then return end
	local diamonds = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Diamonds")
	local rebirths = player:FindFirstChild("Rebirths")
	local moltiplicatore = ConfigRebirth.GetMoltiplicatore(rebirths and rebirths.Value or 0)
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	local petMultDiam = 1
	if equippedPetsValue then
		local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
		local petsValue = player:FindFirstChild("Pets")
		if petsValue then
			local pets = HttpService:JSONDecode(petsValue.Value)
			local petNames = {}
			for _, eqId in pairs(equipped) do
				for _, pet in pairs(pets) do
					if pet.id == eqId then
						table.insert(petNames, pet.nome)
					end
				end
			end
			local _, multDiam = ConfigPets.CalcolaMoltiplicatorePets(petNames)
			petMultDiam = multDiam
		end
	end
	if diamonds then
		diamonds.Value = diamonds.Value + math.floor(amount * moltiplicatore * petMultDiam)
	end
end)

removeCoins.OnServerEvent:Connect(function(player, amount)
	if typeof(amount) ~= "number" then return end
	amount = math.floor(math.abs(amount))
	if amount <= 0 then return end
	local coins = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins")
	if coins and coins.Value >= amount then
		coins.Value = coins.Value - amount
	end
end)

local equipGlider = ReplicatedStorage:WaitForChild("EquipGlider")
local rebirthEvent = ReplicatedStorage:WaitForChild("RebirthEvent")
local buyGlider = ReplicatedStorage:WaitForChild("BuyGlider")

equipGlider.OnServerEvent:Connect(function(player, gliderName)
	if typeof(gliderName) ~= "string" then return end
	local equippedGlider = player:FindFirstChild("EquippedGlider")
	local ownedGliders = player:FindFirstChild("OwnedGliders")
	if not equippedGlider or not ownedGliders then return end
	local owned = string.split(ownedGliders.Value, ",")
	for _, g in pairs(owned) do
		if g == gliderName then
			equippedGlider.Value = gliderName
			return
		end
	end
end)

buyGlider.OnServerEvent:Connect(function(player, gliderName, price)
	if typeof(gliderName) ~= "string" then return end
	if typeof(price) ~= "number" then return end
	local coins = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins")
	local ownedGliders = player:FindFirstChild("OwnedGliders")
	local equippedGlider = player:FindFirstChild("EquippedGlider")
	if not coins or not ownedGliders or not equippedGlider then return end
	local owned = string.split(ownedGliders.Value, ",")
	for _, g in pairs(owned) do
		if g == gliderName then
			equippedGlider.Value = gliderName
			return
		end
	end
	if coins.Value >= price then
		coins.Value = coins.Value - price
		ownedGliders.Value = ownedGliders.Value .. "," .. gliderName
		equippedGlider.Value = gliderName
	end
end)

rebirthEvent.OnServerEvent:Connect(function(player)
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then return end
	local coins = leaderstats:FindFirstChild("Coins")
	local diamonds = leaderstats:FindFirstChild("Diamonds")
	local rebirths = player:FindFirstChild("Rebirths")
	local ownedGliders = player:FindFirstChild("OwnedGliders")
	local equippedGlider = player:FindFirstChild("EquippedGlider")
	if not coins or not diamonds or not rebirths then return end
	local prossimoRebirth = rebirths.Value + 1
	local costo = ConfigRebirth.GetCosto(prossimoRebirth)
	if coins.Value < costo then return end
	coins.Value = 0
	diamonds.Value = 0
	if ownedGliders then ownedGliders.Value = "GliderModel" end
	if equippedGlider then equippedGlider.Value = "GliderModel" end
	rebirths.Value = rebirths.Value +1
end)
sellPetEvent.OnServerEvent:Connect(function(player, petId)
	if typeof(petId) ~= "string" then return end
	local petsValue = player:FindFirstChild("Pets")
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	local leaderstats = player:FindFirstChild("leaderstats")
	if not petsValue or not equippedPetsValue or not leaderstats then return end
	local pets = HttpService:JSONDecode(petsValue.Value)
	local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
	local petToSell = nil
	local petIndex = nil
	for i, pet in ipairs(pets) do
		if pet.id == petId then
			petToSell = pet
			petIndex = i
			break
		end
	end
	if not petToSell then return end
	local petInfo = ConfigPets.GetPetInfo(petToSell.nome)
	if not petInfo then return end
	for i, eqId in ipairs(equipped) do
		if eqId == petId then
			table.remove(equipped, i)
			break
		end
	end
	table.remove(pets, petIndex)
	local coins = leaderstats:FindFirstChild("Coins")
	if coins then
		coins.Value = coins.Value + petInfo.valoreDiVendita
	end
	petsValue.Value = HttpService:JSONEncode(pets)
	equippedPetsValue.Value = HttpService:JSONEncode(equipped)
end)
equipPetEvent.OnServerEvent:Connect(function(player, petId)
	if typeof(petId) ~= "string" then return end
	local petsValue = player:FindFirstChild("Pets")
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	local equippedPetSlots = player:FindFirstChild("EquippedPetSlots")
	if not petsValue or not equippedPetsValue or not equippedPetSlots then return end
	local pets = HttpService:JSONDecode(petsValue.Value)
	local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
	if #equipped >= equippedPetSlots.Value then return end
	local found = false
	for _, pet in ipairs(pets) do
		if pet.id == petId then found = true break end
	end
	if not found then return end
	for _, eqId in ipairs(equipped) do
		if eqId == petId then return end
	end
	table.insert(equipped, petId)
	equippedPetsValue.Value = HttpService:JSONEncode(equipped)
end)

unequipPetEvent.OnServerEvent:Connect(function(player, petId)
	if typeof(petId) ~= "string" then return end
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	if not equippedPetsValue then return end
	local equipped = HttpService:JSONDecode(equippedPetsValue.Value)
	for i, eqId in ipairs(equipped) do
		if eqId == petId then
			table.remove(equipped, i)
			break
		end
	end
	equippedPetsValue.Value = HttpService:JSONEncode(equipped)
end)