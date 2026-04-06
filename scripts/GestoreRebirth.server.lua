local ReplicatedStorage = game:GetService("ReplicatedStorage")


local RebirthEvent = ReplicatedStorage:FindFirstChild("RebirthEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
RebirthEvent.Name = "RebirthEvent"


local rebirthCosts = {1000, 2500, 5000, 10000, 25000}

RebirthEvent.OnServerEvent:Connect(function(player)

	local stats = player:FindFirstChild("leaderstats")
	if not stats then return end

	local coins = stats:FindFirstChild("Coins")
	local rebirths = stats:FindFirstChild("Rebirths")

	if coins and rebirths then
		local currentLevel = rebirths.Value
		local nextCost = rebirthCosts[currentLevel + 1]

	
		if not nextCost then
			print(player.Name .. " ha raggiunto il livello massimo di Rebirth!")
			return
		end

		
		if coins.Value >= nextCost then
			-- Reset monete e aumento Rebirth
			coins.Value = 0
			rebirths.Value = rebirths.Value + 1

		
			print(player.Name .. " ha effettuato un Rebirth! Nuovo livello: " .. rebirths.Value)
		else
		
			local suonoEvent = ReplicatedStorage:FindFirstChild("SuonoMoneteEvent")
			if suonoEvent then
				suonoEvent:FireClient(player, "Errore")
			end
		end
	end
end)
