local Players = game:GetService("Players")

Players.CharacterAutoLoads = false

game:GetService("ReplicatedStorage"):WaitForChild("PlayerReady").OnServerEvent:Connect(function(player)
	Players.CharacterAutoLoads = true
	player:LoadCharacter()
end)