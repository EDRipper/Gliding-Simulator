local ReplicatedStorage = game:GetService("ReplicatedStorage") 
local HttpService = game:GetService("HttpService")
local ConfigPets = require(ReplicatedStorage:WaitForChild("ConfigPets"))
local MarketplaceService = game:GetService("MarketplaceService")
local GAMEPASS_ID = 1805354546
local cooldowns = {}

for eggName, eggInfo in pairs(ConfigPets.Uova) do
	local eggPart = workspace:FindFirstChild(eggName)
	if eggPart then
		local function apriUovo(player)
			local leaderstats = player:FindFirstChild("leaderstats")
			if not leaderstats then return end
			local rebirths = player:FindFirstChild("Rebirths")
			if eggInfo.rebirthRichiesto and rebirths and rebirths.Value < eggInfo.rebirthRichiesto then return end
			local petsValue = player:FindFirstChild("Pets")
			local petSlots = player:FindFirstChild("PetSlots")
			if not petsValue or not petSlots then return end
			local pets = HttpService:JSONDecode(petsValue.Value)
			if #pets >= petSlots.Value then 
				local petFullEvent = ReplicatedStorage:FindFirstChild("PetFull")
				if not petFullEvent then
					petFullEvent = Instance.new("RemoteEvent")
					petFullEvent.Name = "PetFull"
					petFullEvent.Parent = ReplicatedStorage
				end
				petFullEvent:FireClient(player)
				cooldowns[player.UserId] = nil
				return
			end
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
				petResultEvent:FireClient(player, petName, eggName)
			end
		end
		local prompt1 = eggPart:FindFirstChild("ProximityPrompt1")
		if not prompt1 then
			prompt1 = Instance.new("ProximityPrompt")
			prompt1.Name = "ProximityPrompt1"
			prompt1.Parent = eggPart
		end
		prompt1.ActionText = "Apri 1 (" .. eggInfo.prezzo .. " " .. eggInfo.valuta .. ")"
		prompt1.ObjectText = eggInfo.nome
		prompt1.MaxActivationDistance = 10
		prompt1.HoldDuration = 0
		prompt1.KeyboardKeyCode = Enum.KeyCode.E
		prompt1.UIOffset = Vector2.new(-150, 0)
		
		local prompt2 = eggPart:FindFirstChild("ProximityPrompt2")
		if not prompt2 then
			prompt2 = Instance.new("ProximityPrompt")
			prompt2.Name = "ProximityPrompt2"
			prompt2.Parent = eggPart
		end
		prompt2.ActionText = "Apri 3 (Gamepass)"
		prompt2.ObjectText = eggInfo.nome
		prompt2.MaxActivationDistance = 10
		prompt2.HoldDuration = 0
		prompt2.KeyboardKeyCode = Enum.KeyCode.R
		prompt2.UIOffset = Vector2.new(150, 0)
		local eggReadyEvent = ReplicatedStorage:FindFirstChild("EggReady")
		if not eggReadyEvent then
			eggReadyEvent = Instance.new("RemoteEvent")
			eggReadyEvent.Name = "EggReady"
			eggReadyEvent.Parent = ReplicatedStorage
		end
		eggReadyEvent.OnServerEvent:Connect(function(player)
			cooldowns[player.UserId] = nil
		end)
		
		prompt1.Triggered:Connect(function(player)
			if cooldowns[player.UserId] then return end
			cooldowns[player.UserId] = true
			apriUovo(player)
		end)
		
		prompt2.Triggered:Connect(function(player)
			if cooldowns[player.UserId] then return end
			cooldowns[player.UserId] = true
			if GAMEPASS_ID == 0 then
				cooldowns[player.UserId] = nil
				return
			end
			local success, ownsPass = pcall(function()
				return MarketplaceService:UserOwnsGamePassAsync(player.UserId, GAMEPASS_ID)
			end)
			if success and ownsPass then 
				for i = 1, 3 do
					apriUovo(player)
					task.wait(0.1)
				end
			else
				MarketplaceService:PromptGamePassPurchase(player, GAMEPASS_ID)
				cooldowns[player.UserId] = nil
			end
		end)
	end
end