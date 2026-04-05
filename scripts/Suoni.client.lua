local player = game.Players.LocalPlayer
local SoundService = game:GetService("SoundService")

local leaderstats = player:WaitForChild("leaderstats")
local coins = leaderstats:WaitForChild("Coins")

local ultimoValore = coins.Value
local comboCount = 0
local lastGainTime = 0
local lastComboSoundTime = 0 -- Variabile per il cooldown del suono

coins.Changed:Connect(function(nuovoValore)
	local sGuadagno = SoundService:FindFirstChild("Suonoottenimento")
	local sPerdita = SoundService:FindFirstChild("Suonoperdita")
	local sErrore = SoundService:FindFirstChild("Suonoerrore")
	local sCombo = SoundService:FindFirstChild("moneteloop")
	local currentTime = tick()

	if nuovoValore > ultimoValore then
		if (currentTime - lastGainTime) <= 0.5 then
			comboCount = comboCount + 1
		else
			comboCount = 1
		end
		lastGainTime = currentTime

		if comboCount >= 3 and sCombo then
			-- Suona solo se sono passati almeno 2 secondi dall'ultima volta
			if (currentTime - lastComboSoundTime) >= 2 then
				lastComboSoundTime = currentTime
				sCombo:Play()
			end

			task.delay(0.6, function()
				if tick() - lastGainTime >= 0.5 then
					task.wait(5)
					if tick() - lastGainTime >= 5 then
						sCombo:Stop()
						lastComboSoundTime = 0 -- Resetta il cooldown quando si ferma
					end
				end
			end)
		elseif sGuadagno then
			sGuadagno:Play()
			task.delay(3, function() sGuadagno:Stop() end)
		end
		ultimoValore = nuovoValore
	elseif nuovoValore < ultimoValore and nuovoValore >= 0 then
		comboCount = 0
		if sPerdita then
			sPerdita:Play()
			task.delay(5, function() sPerdita:Stop() end)
		end
		ultimoValore = nuovoValore
	elseif nuovoValore == ultimoValore then
		if sErrore then sErrore:Play() end
	end
end)