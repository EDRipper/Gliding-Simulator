local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local petModelsFolder = ReplicatedStorage:WaitForChild("PetModels")
local activePets = {}

local function rimuoviPets(player)
	if activePets[player.UserId] then
		for _, petData in pairs(activePets[player.UserId]) do
			if petData.model and petData.model.Parent then
				petData.model:Destroy()
			end
		end
		activePets[player.UserId] = nil
	end
end

local function getOffsets(count)
	local offsets = {
		Vector3.new(3, 0, 0),
		Vector3.new(-3, 0, 0),
		Vector3.new(0, 0, 3),
		Vector3.new(4, 0, 3),
		Vector3.new(-4, 0, 3),
		Vector3.new(0, 0, 5),
	}
	return offsets
end

local function aggiornaPets(player)
	rimuoviPets(player)
	local character = player.Character
	if not character then return end
	
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	
	local petsValue = player:FindFirstChild("Pets")
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	if not petsValue or not equippedPetsValue then return end
	
	local successPets, pets = pcall(function()
		return HttpService:JSONDecode(petsValue.Value)
	end)
	
	local successEquipped, equipped = pcall(function()
		return HttpService:JSONDecode(equippedPetsValue.Value)
	end)
	
	if not successPets or not successEquipped then return end
	
	activePets[player.UserId] = {}
	local offsets = getOffsets(#equipped)
	
	for i, equippedId in ipairs(equipped) do
		if i > 6 then break end
		local petData = nil
		for _, pet in ipairs(pets) do
			if pet.id == equippedId then
				petData = pet
				break
			end
		end
		
		if petData then
			local modelTemplate = petModelsFolder:FindFirstChild(petData.nome)
			if modelTemplate then
				local petModel = modelTemplate:Clone()
				petModel.Name = "FollowPet_" .. player.UserId .. "_" .. i
				petModel.Parent = workspace
				petModel:ScaleTo(0.6)
				
				if not petModel.PrimaryPart then
					local firstPart = petModel:FindFirstChildWhichIsA("BasePart")
					if firstPart then
						petModel.PrimaryPart = firstPart
					end
				end
				
				if petModel.PrimaryPart then
					local startPos = root.Position + offsets[i]
					petModel:PivotTo(CFrame.new(startPos))
					
					local PhysicsService = game:GetService("PhysicsService")
					pcall(function()
						PhysicsService:RegisterCollisionGroup("Pets")
						PhysicsService:CollisionGroupSetCollidable("Pets", "Default", false)
						PhysicsService:CollisionGroupSetCollidable("Pets", "Players", false)
					end)
					for _, obj in ipairs(petModel:GetDescendants()) do
						if obj:IsA("BasePart") then
							obj.CanCollide = false
							obj.Anchored = true
							obj.CollisionGroup = "Pets"
						end
					end
					
					petModel:SetAttribute("Offset", offsets[i])
					table.insert(activePets[player.UserId], {
						model = petModel,
						offset = offsets[i],
						currentPosition = startPos
					})
				else
					petModel:Destroy()
				end
			end
		end
	end
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(1)
		aggiornaPets(player)
	end)
	
	task.spawn(function()
		local equippedPetsValue = player:WaitForChild("EquippedPets", 30)
		if equippedPetsValue then
			equippedPetsValue.Changed:Connect(function()
				aggiornaPets(player)
			end)
		end
	end)
end)

Players.PlayerRemoving:Connect(function(player)
	rimuoviPets(player)
end)
