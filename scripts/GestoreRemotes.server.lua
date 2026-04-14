local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ConfigRebirth = require(ReplicatedStorage:WaitForChild("ConfigRebirth"))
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
	if coins then
		coins.Value = coins.Value + math.floor(amount * moltiplicatore)
	end
end)

addDiamonds.OnServerEvent:Connect(function(player, amount)
	if typeof(amount) ~= "number" then return end
	amount = math.floor(math.abs(amount))
	if amount <= 0 or amount > 10000 then return end
	local diamonds = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Diamonds")
	local rebirths = player:FindFirstChild("Rebirths")
	local moltiplicatore = ConfigRebirth.GetMoltiplicatore(rebirths and rebirths.Value or 0)
	if diamonds then
		diamonds.Value = diamonds.Value + math.floor(amount * moltiplicatore)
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