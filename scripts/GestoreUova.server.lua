local ReplicatedStorage = game:GetService("ReplicatedStorage") 
local HttpService = game:GetService("HttpService")
local ConfigPets = require(ReplicatedStorage:WaitForChild("ConfigPets"))

for eggName, eggInfo in pairs(ConfigPets.Uova) do
	local eggPart = workspace:FindFirstChild(eggName)
	if eggPart then
		local prompt = eggPart:FindFirstChild("ProximityPrompt")
		if not prompt then
			prompt = Instance.new("ProximityPrompt")
			prompt.Parent = eggPart
		end
		prompt.ActionText = "Apri " .. eggInfo.nome
		prompt.ObjectText = eggInfo.prezzo .. " " .. eggInfo.valuta
		prompt.MaxActivationDistance = 10
		prompt.HoldDuration = 0.5
		prompt.Triggered:Connect(function(player)
			local leaderstats = player:FindFirstChild("leaderstats")
			if not leaderstats then return end
			local rebirths = player:FindFirstChild("Rebirths")
			if eggInfo.rebirthRichiesto and rebirths and rebirths.Value < eggInfo.rebirthRichiesto then return end
			local petsValue = player:FindFirstChild("Pets")
			local petSlots = player:FindFirstChild("PetSlots")
			if not petsValue or not petSlots then return end
			local pets = HttpService:JSONDecode(petsValue.Value)
			if #pets >= petSlots.Value then return end
			local valuta = leaderstats:FindFirstChild(eggInfo.valuta)
			if not valuta or valuta.Value < eggInfo.prezzo then return end
			valuta.Value = valuta.Value - eggInfo.prezzo
			local petName = ConfigPets.EstraiPetDaUovo(eggName)
			if not petName then return end
			local newPet = {
				id = HttpService:GenerateGUID(false),
				nome = petName,
				image = ConfigPets.Pets[petName].image
			}
			table.insert(pets, newPet)
			petsValue.Value = HttpService:JSONEncode(pets)
			local petResultEvent = ReplicatedStorage:FindFirstChild("PetResult")
			if petResultEvent then
				petResultEvent:FireClient(player, petName)
			end
		end)
	end
end