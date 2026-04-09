local DSS = game:GetService("DataStoreService")
local salvataggio = DSS:GetDataStore("PremiV_Definitivo_V7")
local parte = script.Parent

-- Questa parte crea il testo sopra il pulsante automaticamente
local gui = parte:FindFirstChild("TestoPremio")
if not gui then
	gui = Instance.new("BillboardGui")
	gui.Name = "TestoPremio"
	gui.Parent = parte
	gui.Size = UDim2.new(0, 200, 0, 50)
	gui.StudsOffset = Vector3.new(0, 3, 0)
	gui.AlwaysOnTop = true

	local label = Instance.new("TextLabel")
	label.Parent = gui
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, 0, 1, 0)
	label.TextScaled = true
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.Text = "" -- Parte vuoto
end

local label = gui:FindFirstChild("TextLabel")
local inCorso = false

parte.Touched:Connect(function(tocco)
	if inCorso then return end

	local personaggio = tocco.Parent
	local player = game.Players:GetPlayerFromCharacter(personaggio)

	if player then
		inCorso = true

		local id = player.UserId
		local ora = os.time()
		local ultimo = 0

		pcall(function()
			ultimo = salvataggio:GetAsync(id) or 0
		end)

		local tempoPassato = ora - ultimo

		if tempoPassato >= 86400 then
			-- DAI I SOLDI
			pcall(function()
				salvataggio:SetAsync(id, ora)
			end)

			if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins") then
				player.leaderstats.Coins.Value += 1000
			end

			parte.Color = Color3.fromRGB(100, 100, 100)
			label.Text = "PREMIO PRESO!"
			label.TextColor3 = Color3.fromRGB(255, 255, 255)

			task.wait(2)
			label.Text = ""
		else
			-- MOSTRA QUANTO MANCA SOPRA IL PULSANTE
			local secondiMancanti = 86400 - tempoPassato
			local ore = math.floor(secondiMancanti / 3600)
			local minuti = math.floor((secondiMancanti % 3600) / 60)

			parte.Color = Color3.fromRGB(100, 100, 100)
			label.TextColor3 = Color3.fromRGB(255, 0, 0)
			label.Text = "Torna fra " .. ore .. " ore e " .. minuti .. " minuti!"

			task.wait(3)
			label.Text = ""
		end

		inCorso = false
	end
end)