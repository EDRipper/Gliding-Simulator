local START_X = -253.331
local Z_MIN = -116
local Z_MAX = 41

local TURBINA_RAGGIO = 50
local TURBINA_ALTEZZA = 500
local TURBINA_FORZA = 3000

local CONFIG_DELTAPLANI = {
	["GliderModel"] = {
		VelocitaMax = 100,
		Accelerazione = 50,
		Manovrabilita = 100,
		EfficienzaSalita = 1,
		PerditaStallo = 6.0
	},
	["DeltaplanoVeloce"] = {
		VelocitaMax = 150,
		Accelerazione = 75,
		Manovrabilita = 150,
		EfficienzaSalita = 1,
		PerditaStallo = 7.0
	},
	["DeltaplanoLeggero"] = {
		VelocitaMax = 250,
		Accelerazione = 125,
		Manovrabilita = 250,
		EfficienzaSalita = 0.5,
		PerditaStallo = 10.0
	},
	["DeltaplanoBoost"] = {
		VelocitaMax = 350,
		Accelerazione = 115,
		Manovrabilita = 300,
		EfficienzaSalita = 0.5,
		PerditaStallo = 10.0
	},
	["DeltaplanoDrago"] = {
		VelocitaMax = 400,
		Accelerazione = 150,
		Manovrabilita = 400,
		EfficienzaSalita = 0.5,
		PerditaStallo = 22.0
	}

}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local nomeDeltaplanoEquipaggiato = "GliderModel"

local function init()
	local char = player.Character or player.CharacterAdded:Wait()
	local root = char:WaitForChild("HumanoidRootPart")
	local hum = char:WaitForChild("Humanoid")
	local cam = workspace.CurrentCamera
	local mouse = player:GetMouse()

	local isGliding = false
	local currentGlider = nil
	local velocitaAttuale = 0
	local collisioneAttiva = false
	local ultimoVolo = 0 
	local stats = CONFIG_DELTAPLANI[nomeDeltaplanoEquipaggiato] or CONFIG_DELTAPLANI["GliderModel"]

	local windSound = Instance.new("Sound")
	windSound.SoundId = "rbxassetid://152203117"
	windSound.Looped = true
	windSound.Volume = 0
	windSound.Parent = root

	local function creaScieAli(modello)
		local trails = {}
		local partSinistra, partDestra = nil, nil
		local minX, maxX = 0, 0
		local mainPart = modello.PrimaryPart or modello:FindFirstChildWhichIsA("BasePart")
		if not mainPart then return trails end
		for _, p in pairs(modello:GetDescendants()) do
			if p:IsA("BasePart") then
				local localPos = mainPart.CFrame:PointToObjectSpace(p.Position)
				if localPos.X < minX then minX = localPos.X; partSinistra = p end
				if localPos.X > maxX then maxX = localPos.X; partDestra = p end
			end
		end
		local punte = {partSinistra, partDestra}
		for _, punta in pairs(punte) do
			if punta then
				local localPos = mainPart.CFrame:PointToObjectSpace(punta.Position)
				local offsetY = -(math.abs(localPos.Y) + -5 )
				local a0 = Instance.new("Attachment", punta)
				a0.Position = Vector3.new(0, offsetY, 0) 
				local a1 = Instance.new("Attachment", punta)
				a1.Position = Vector3.new(0, offsetY, 0.6)
				local trail = Instance.new("Trail")
				trail.Attachment0 = a0; trail.Attachment1 = a1
				trail.Color = ColorSequence.new(Color3.new(1, 1, 1))
				trail.Transparency = NumberSequence.new(0.4, 1)
				trail.Lifetime = 0
				trail.WidthScale = NumberSequence.new(1, 0)
				trail.LightEmission = 0.8
				trail.Parent = punta
				table.insert(trails, trail)
			end
		end
		return trails
	end

	local function stopVolo()
		if not isGliding then return end
		isGliding = false
		collisioneAttiva = false
		hum.PlatformStand = false
		hum:ChangeState(Enum.HumanoidStateType.GettingUp)
		windSound:Stop()
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") or part:IsA("Decal") then
				part.LocalTransparencyModifier = 0
				if part:IsA("BasePart") then part.CanCollide = true end
			end
		end
		ultimoVolo = tick() 
		if currentGlider then currentGlider:Destroy() end
		if root:FindFirstChild("GliderAttachment") then root.GliderAttachment:Destroy() end
		TweenService:Create(cam, TweenInfo.new(0.5), {FieldOfView = 70}):Play()
		RunService:UnbindFromRenderStep("VoloDeltaplano")
	end

	local function startVolo()
		if isGliding or hum.Health <= 0 or (tick() - ultimoVolo) < 1.2 then return end

		local assets = ReplicatedStorage:WaitForChild("AssetsDeltaplano", 5)
		local equippedGlider = player:FindFirstChild("EquippedGlider")
		nomeDeltaplanoEquipaggiato = (equippedGlider and equippedGlider.Value) or "GliderModel"
		local modelTemplate = assets:FindFirstChild(nomeDeltaplanoEquipaggiato) or assets:FindFirstChildWhichIsA("Model")
		if not modelTemplate then return end

		UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
		RunService.RenderStepped:Wait()
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default

		stats = CONFIG_DELTAPLANI[modelTemplate.Name] or CONFIG_DELTAPLANI["GliderModel"]

		isGliding = true
		velocitaAttuale = 115 
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero

		windSound:Play()
		hum:ChangeState(Enum.HumanoidStateType.Freefall)

		for _, part in pairs(char:GetDescendants()) do
			if (part:IsA("BasePart") or part:IsA("Decal")) and part.Name ~= "HumanoidRootPart" then
				part.LocalTransparencyModifier = 1
				if part:IsA("BasePart") then part.CanCollide = false end
			end
		end

		currentGlider = modelTemplate:Clone()
		currentGlider.Parent = char
		if currentGlider.PrimaryPart then
			currentGlider:PivotTo(root.CFrame)
		end

		print("Glider clonato:", currentGlider.Name)
		print("PrimaryPart:", currentGlider.PrimaryPart)
		if currentGlider.PrimaryPart then
			print("Posizione PrimaryPart:", currentGlider.PrimaryPart.Position)
		end
		print("Posizione root:", root.Position)

		local scie = creaScieAli(currentGlider)
		local main = currentGlider.PrimaryPart or currentGlider:FindFirstChildWhichIsA("BasePart")
		local weld = Instance.new("Weld", root)
		weld.Part0 = main; weld.Part1 = root
		weld.C1 = CFrame.new(0, 0.15, 0.4) 

		local attachment = Instance.new("Attachment", root)
		attachment.Name = "GliderAttachment"
		local velocity = Instance.new("LinearVelocity", attachment)
		velocity.MaxForce = 10^7; velocity.Attachment0 = attachment
		velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
		velocity.Parent = attachment

		local alignOri = Instance.new("AlignOrientation", attachment)
		alignOri.Mode = Enum.OrientationAlignmentMode.OneAttachment
		alignOri.Attachment0 = attachment
		alignOri.MaxTorque = math.huge
		alignOri.Responsiveness = stats.Manovrabilita

		root.AssemblyLinearVelocity = Vector3.zero
		task.delay(0.6, function()
			if isGliding then
				collisioneAttiva = true
				for _, part in pairs(currentGlider:GetDescendants()) do
					if part:IsA("BasePart") then
						part.Touched:Connect(function(hit)
							if not isGliding then return end
							if hit.Name == "ActiveDiamond" then return end
							if hit:IsDescendantOf(char) then return end
							if hit:IsDescendantOf(currentGlider) then return end
							hum.Health = 0
							stopVolo()
						end)
					end
				end
			end
		end)

		RunService:BindToRenderStep("VoloDeltaplano", 200, function(dt)
			if not isGliding or hum.Health <= 0 then stopVolo(); return end
			hum:ChangeState(Enum.HumanoidStateType.Freefall)

			local targetPos = mouse.Hit.Position
			local direzioneTarget = (targetPos - root.Position).Unit

			if velocitaAttuale < stats.VelocitaMax then
				velocitaAttuale = velocitaAttuale + (stats.Accelerazione * dt)
			end

			if direzioneTarget.Y < -0.1 then
				velocitaAttuale = velocitaAttuale + (math.abs(direzioneTarget.Y) * 11 * dt * 60)
			elseif direzioneTarget.Y > 0.05 then
				velocitaAttuale = velocitaAttuale - (direzioneTarget.Y * stats.PerditaStallo * dt * 60)
			end
			
			local decay = math.pow(0.997, dt * 60)
			velocitaAttuale = velocitaAttuale * decay
			velocitaAttuale = math.clamp(velocitaAttuale, 12, stats.VelocitaMax * 1.5)
			alignOri.CFrame = CFrame.lookAt(Vector3.zero, direzioneTarget)

			local spintaSalita = 0
			if direzioneTarget.Y > 0 then
				local perditaVelocita = direzioneTarget.Y * stats.PerditaStallo * (velocitaAttuale / stats.VelocitaMax) * 0.05 * dt * 60
				velocitaAttuale = velocitaAttuale - perditaVelocita
				local efficienza = math.clamp((velocitaAttuale - 30) / stats.VelocitaMax, 0, 0.8)
				spintaSalita = direzioneTarget.Y * velocitaAttuale * stats.EfficienzaSalita * efficienza * 1.2
				spintaSalita = math.clamp(spintaSalita, 0, stats.VelocitaMax * 1.5
					
				)
			else
				spintaSalita = direzioneTarget.Y * (velocitaAttuale * 0.45)
			end
			local turbinaBoost = 0
			for _, obj in pairs(workspace:GetChildren()) do
				if obj.Name == "Turbina" then
					local turbPos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
					local dist = (Vector3.new(root.Position.X, turbPos.Y, root.Position.Z) - turbPos).Magnitude
					local altSopra = root.Position.Y - turbPos.Y
					if dist < TURBINA_RAGGIO and altSopra > 0 and altSopra < TURBINA_ALTEZZA then
						turbinaBoost = TURBINA_FORZA * (1 - altSopra / TURBINA_ALTEZZA)
					end
				end
			end
			velocity.VectorVelocity = (root.CFrame.LookVector * velocitaAttuale) + Vector3.new(0, -40 + spintaSalita + turbinaBoost, 0)

			windSound.Volume = math.clamp(velocitaAttuale / 220, 0, 0.8)
			for _, trail in pairs(scie) do
				trail.Lifetime = math.clamp(velocitaAttuale / 320, 0, 0.5)
			end
			cam.FieldOfView = 75 + (velocitaAttuale / 11)
		end)
	end

	RunService.Heartbeat:Connect(function()
		if not char.Parent or isGliding then return end
		local pos = root.Position
		if pos.X < START_X and pos.Z > Z_MIN and pos.Z < Z_MAX and hum.FloorMaterial == Enum.Material.Air then
			startVolo()
		end
	end)
end

player.CharacterAdded:Connect(init)
if player.Character then init() end