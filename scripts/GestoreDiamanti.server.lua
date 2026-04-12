local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DiamondConfirmed = ReplicatedStorage:WaitForChild("DiamondConfirmed")
local diamondCollected = ReplicatedStorage:WaitForChild("DiamondCollected")

local SPAWN_AREA = {
	Min = Vector3.new(-2150, -291, -112),
	Max = Vector3.new(-262, 172, 39)
}
local DIAMOND_DENSITY = 150

local PhysicsService = game:GetService("PhysicsService")
PhysicsService:RegisterCollisionGroup("Diamonds")
PhysicsService:RegisterCollisionGroup("Players")
PhysicsService:CollisionGroupSetCollidable("Diamonds", "Default", false)
PhysicsService:CollisionGroupSetCollidable("Diamonds", "Players", false)
local source = workspace:WaitForChild("Diamante")

local function getRandomPosition()
	local rng = Random.new()
	return Vector3.new(
		rng:NextInteger(SPAWN_AREA.Min.X, SPAWN_AREA.Max.X),
		rng:NextInteger(SPAWN_AREA.Min.Y, SPAWN_AREA.Max.Y),
		rng:NextInteger(SPAWN_AREA.Min.Z, SPAWN_AREA.Max.Z)
	)
end

local function isPositionFree(position)
	local overlapParams = OverlapParams.new()
	overlapParams.FilterType = Enum.RaycastFilterType.Exclude
	overlapParams.FilterDescendantsInstances = {source}
	local parts = workspace:GetPartBoundsInBox(
		CFrame.new(position),
		Vector3.new(4, 4, 4),
		overlapParams
	)
	return #parts == 0
	
end

local function spawnDiamond()
	local position = nil
	local attempts = 0
	repeat
		position = getRandomPosition()
		attempts = attempts + 1
	until isPositionFree(position) or attempts > 50
	if attempts > 50 then return end
	local d = source:Clone()
	d.Name = "ActiveDiamond"
	d.Position = position
	d.Anchored = true
	d.CanCollide = false
	d.CollisionGroup = "Diamonds"
	d.Parent = workspace
end

for _, obj in pairs(workspace:GetChildren()) do
	if obj.Name == "ActiveDiamond" then obj:Destroy() end
end
for i = 1, DIAMOND_DENSITY do
	spawnDiamond()
end
print("Spawnati " .. DIAMOND_DENSITY .. " diamanti")

task.spawn(function()
	while true do
		task.wait(300)
		local existing = 0
		for _, obj in pairs(workspace:GetChildren()) do
			if obj.Name == "ActiveDiamond" then existing = existing + 1 end
		end
		local toSpawn = DIAMOND_DENSITY - existing
		for i = 1, toSpawn do spawnDiamond() end
	end
end)

diamondCollected.OnServerEvent:Connect(function(player, position)
	if typeof(position) ~= "Vector3" then return end
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	if (root.Position - position).Magnitude > 20 then return end
	for _, obj in pairs(workspace:GetChildren()) do
		if obj.Name == "ActiveDiamond" then
			if (obj.Position - position).Magnitude < 5 then
				obj:Destroy()
				local diamonds = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Diamonds")
				if diamonds then
					diamonds.Value = diamonds.Value + 1
					DiamondConfirmed:FireClient(player)
				end
				break
			end
		end
	end	
end)

game:GetService("Players").PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		for _, part in pairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CollisionGroup = "Players"
			end
		end
		character.DescendantAdded:Connect(function(part)
			if part:IsA("BasePart") then
				part.CollisionGroup = "Players"
			end
		end)
	end)
end)