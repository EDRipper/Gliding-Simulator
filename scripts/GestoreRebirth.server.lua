local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RebirthEvent = ReplicatedStorage:FindFirstChild("RebirthEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
RebirthEvent.Name = "RebirthEvent"

RebirthEvent.Name = "RebirthEvent"


local rebirthCosts = {1000, 2500, 5000, 10000, 25000}


RebirthEvent.OnServerEvent:Connect(function(player)
	local coins = player.leaderstats.Coins
	
	local rebirths = player.leaderstats.Rebirths
	
	
	local currentLevel = rebirths.Value
	
	local nextCost = rebirthCosts[currentLevel + 1]
	
	
	if nextCost and coins.Value >= nextCost then
		
		coins.Value = 0
		
		rebirths.Value = rebirths.Value + 1
		
		print(player.Name .. "ha effettuato un Rebirth! Livello attuale" .. rebirths.Value)
		
	else
		
		
		local suonoEvent =  ReplicatedStorage:FindFirstChild("SuonoMoneteEvent")
		
		if suonoEvent then
			suonoEvent:FireClient(player,"Errore")
			
		end
	end
end)
