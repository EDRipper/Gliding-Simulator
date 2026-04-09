local ReplicatedStorage = game:GetService("ReplicatedStorage")
local suonoEvent = ReplicatedStorage:FindFirstChild("SuonoMoneteEvent")

game.Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = leaderstats

	local rebirths = Instance.new("IntValue")
	rebirths.Name = "Rebirths"
	rebirths.Value = 0
	rebirths.Parent = leaderstats
	
	local diamonds = Instance.new("IntValue")
	diamonds.Name = "Diamonds"
	diamonds.Value = 0
	diamonds.Parent = leaderstats
	


	local ultimoValore = coins.Value

	coins.Changed:Connect(function(nuovoValore)
	
		if nuovoValore < 0 then
			coins.Value = ultimoValore 

		
			if suonoEvent then
				suonoEvent:FireClient(player, "Errore")
			end

			local pGui = player:WaitForChild("PlayerGui")
			local ecoGui = pGui:FindFirstChild("EconomyGui")
			if ecoGui then
				local msg = Instance.new("TextLabel")
				msg.Name = "ErroreSoldi"
				msg.Parent = ecoGui
				msg.Size = UDim2.new(1, 0, 0.1, 0)
				msg.Position = UDim2.new(0, 0, 0.2, 0)
				msg.BackgroundTransparency = 1
				msg.Text = "Non hai abbastanza monete!"
				msg.TextColor3 = Color3.fromRGB(255, 0, 0)
				msg.Font = Enum.Font.LuckiestGuy
				msg.TextSize = 35
				msg.TextStrokeTransparency = 0.5
				game:GetService("Debris"):AddItem(msg, 2)
			end
			return 
		end


		if suonoEvent then
			if nuovoValore > ultimoValore then
				suonoEvent:FireClient(player, "Guadagno")
			elseif nuovoValore < ultimoValore then
				suonoEvent:FireClient(player, "Perdita")
			end
		end

		ultimoValore = nuovoValore
	end)
end)