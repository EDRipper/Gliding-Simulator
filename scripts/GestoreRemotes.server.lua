local ReplicatedStorage = game:GetService("ReplicatedStorage")
local addCoins = ReplicatedStorage:WaitForChild("AddCoins")
local addDiamonds = ReplicatedStorage:WaitForChild("AddDiamonds")
local removeCoins = ReplicatedStorage:WaitForChild("RemoveCoins")

addCoins.OnServerEvent:Connect(function(player, amount)
	if typeof(amount) ~= "number" then return end
	amount = math.floor(math.abs(amount))
	if amount <= 0 or amount > 10000 then return end
	local coins = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins")
	if coins then
		coins.Value = coins.Value + amount
	end
end)

addDiamonds.OnServerEvent:Connect(function(player, amount)
	if typeof(amount) ~= "number" then return end
	amount = math.floor(math.abs(amount))
	if amount <= 0 or amount > 10000 then return end
	local diamonds = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Diamonds")
	if diamonds then
		diamonds.Value = diamonds.Value + amount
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

equipGlider.OnServerEvent:Connect(function(player, gliderName)
	if typeof(gliderName) ~= "string" then return end
	local equippedGlider = player:FindFirstChild("EquippedGlider")
	if equippedGlider then
		equippedGlider.Value = gliderName
	end
end)