local RunService = game:GetService("RunService")

local TweenService = game:GetService("TweenService")

local Players = game:GetService("Players")


local player = Players.LocalPlayer

local character = player.Character or player.CharacterAdded:Wait()

local humanoid = character:WaitForChild("Humanoid")

local root = character:WaitForChild("HumanoidRootPart")


local leaderstats = player:WaitForChild("leaderstats")

local coins = leaderstats:WaitForChild("Coins")

local playerGui = player:WaitForChild("PlayerGui")

local screenGui = playerGui:WaitForChild("EconomyGui")


local START_X = -253.331

local Z_MIN = -116

local Z_MAX = 41

local lastCoinX = START_X

local tempoInAria = 0

local effettiAttivi = true


local tasto = Instance.new("TextButton", screenGui)

tasto.Name = "ToggleEffetti"

tasto.Size = UDim2.new(0, 130, 0, 30)

tasto.Position = UDim2.new(1, -145, 0.5, -65)

tasto.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

tasto.Text = "EFFETTI: ON"

tasto.TextColor3 = Color3.fromRGB(0, 255, 0)

tasto.Font = Enum.Font.GothamBold

tasto.TextSize = 13

Instance.new("UICorner", tasto)


tasto.MouseButton1Click:Connect(function()

	effettiAttivi = not effettiAttivi

	tasto.Text = effettiAttivi and "EFFETTI: ON" or "EFFETTI: OFF"

	tasto.TextColor3 = effettiAttivi and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)

end)


local function spawnPopup()

	if not effettiAttivi then return end

	local rx, ry = math.random(20, 80)/100, math.random(20, 80)/100

	local p = Instance.new("TextLabel", screenGui)

	p.BackgroundTransparency = 1

	p.Size = UDim2.new(0, 100, 0, 40)

	p.Position = UDim2.new(rx, 0, ry, 0)

	p.Text = "+1 Coin"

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


local function setupMorte()

	for _, part in pairs(character:GetChildren()) do

		if part:IsA("BasePart") then

			part.Touched:Connect(function(hit)

				if tempoInAria > 0.2 and not hit:IsDescendantOf(character) then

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

				coins.Value = coins.Value + 1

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