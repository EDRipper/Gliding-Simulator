local RunService = game:GetService("RunService")

local TweenService = game:GetService("TweenService")

local Players = game:GetService("Players")

local ConfigRebirth = require(game:GetService("ReplicatedStorage"):WaitForChild("ConfigRebirth"))


local player = Players.LocalPlayer

local character = player.Character or player.CharacterAdded:Wait()

local humanoid = character:WaitForChild("Humanoid")

local root = character:WaitForChild("HumanoidRootPart")


local leaderstats = player:WaitForChild("leaderstats")

local coins = leaderstats:WaitForChild("Coins")

local rebirths = player:WaitForChild("Rebirths")


local playerGui = player:WaitForChild("PlayerGui")

local screenGui = playerGui:WaitForChild("EconomyGui")


local START_X = -253.331

local Z_MIN = -116

local Z_MAX = 41

local lastCoinX = START_X

local tempoInAria = 0

local effettiAttivi = true





local function spawnPopup()
	local moltiplicatore = ConfigRebirth.GetMoltiplicatore(rebirths.Value)
	local ConfigPets = require(game:GetService("ReplicatedStorage"):WaitForChild("ConfigPets"))
	local HttpService = game:GetService("HttpService")
	local equippedPetsValue = player:FindFirstChild("EquippedPets")
	local petMultCoins = 1
	if equippedPetsValue then
		local petsValue = player:FindFirstChild("Pets")
		if petsValue then
			local success1, equipped = pcall(function() return HttpService:JSONDecode(equippedPetsValue.Value) end)
			local success2, pets = pcall(function() return HttpService:JSONDecode(petsValue.Value) end)
			if success1 and success2 then
				local petNames = {}
				for _, eqId in pairs(equipped) do
					for _, pet in pairs(pets) do
						if pet.id == eqId then
							table.insert(petNames, pet.nome)
						end
					end
				end
				petMultCoins = ConfigPets.CalcolaMoltiplicatorePets(petNames)
			end
		end
	end
	local guadagno = math.floor(1 * moltiplicatore * petMultCoins * 100) / 100

	if not effettiAttivi then return end

	local rx, ry = math.random(20, 80)/100, math.random(20, 80)/100

	local p = Instance.new("TextLabel", screenGui)

	p.BackgroundTransparency = 1

	p.Size = UDim2.new(0, 100, 0, 40)

	p.Position = UDim2.new(rx, 0, ry, 0)

	p.Text = "+" .. guadagno

	p.TextColor3 = Color3.fromRGB(255, 215, 0)

	p.Font = Enum.Font.GothamBlack

	p.TextSize = 26

	p.TextStrokeTransparency = 0


	TweenService:Create(p, TweenInfo.new(0.6), {

		Position = UDim2.new(rx, 0, ry - 0.1, 0),

		TextTransparency = 1,

		TextStrokeTransparency = 1

	}):Play()

	game:GetService("Debris"):AddItem(p, 0.7)

end

local function isPet(obj)
	while obj do
		if obj.Name:find("FollowPet_") then return true end
		obj = obj.Parent
	end
	return false
end
local function setupMorte()

	for _, part in pairs(character:GetChildren()) do

		if part:IsA("BasePart") then

			part.Touched:Connect(function(hit)

				if tempoInAria > 0.2 and not hit:IsDescendantOf(character) and hit.Name ~= "ActiveDiamond" and not isPet(hit) then

					local pos = root.Position

					if pos.Z > Z_MIN and pos.Z < Z_MAX then

						humanoid.Health = 0

					end

				end

			end)

		end

	end

end


setupMorte()

character.ChildAdded:Connect(setupMorte)


RunService.Heartbeat:Connect(function(dt)

	local pos = root.Position

	local inZona = pos.X < START_X and pos.Z > Z_MIN and pos.Z < Z_MAX

	_G.StatoVolo = inZona


	if inZona and humanoid.FloorMaterial == Enum.Material.Air then

		tempoInAria = tempoInAria + dt


		if tempoInAria >= 0 then

			if pos.X <= lastCoinX - 10 then

			
				game:GetService("ReplicatedStorage"):WaitForChild("AddCoins"):FireServer(1)
				
				lastCoinX = pos.X
				spawnPopup()

			end

		end

	else

		tempoInAria = 0

		if pos.X >= START_X then

			lastCoinX = START_X

		end

	end

end) 