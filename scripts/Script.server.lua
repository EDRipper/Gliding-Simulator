local ReplicatedStorage = game:GetService("ReplicatedStorage")
local OpenShopEvent = ReplicatedStorage:WaitForChild("OpenShopEvent")

local prompt = script.Parent 

prompt.Triggered:Connect(function(player)
	OpenShopEvent:FireClient(player)
	print("Negozio aperto per: " .. player.Name)
end)
