local CONFIG_AEREI = {
	["AereoCarta"] = {Velocita = 1, Caduta = 1.5},
	["AereoGuerra"] = {Velocita = 2, Caduta = 0.8},
	["AlianteLeggero"] = {Velocita = 1.2, Caduta = 2}
}

local START_X = -253.331
local Z_MIN = -116
local Z_MAX = 41

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

local function init()
	local char = player.Character or player.CharacterAdded:Wait()
	local root = char:WaitForChild("HumanoidRootPart")
	local hum = char:WaitForChild("Humanoid")
	local torso = char:WaitForChild("UpperTorso")
	local cam = workspace.CurrentCamera
	local mouse = player:GetMouse()

	local isGliding = false
	local currentGlider = nil
	local velocitaAttuale = 0
	local collisioneAttiva = false
	local modVel = 1
	local resCad = 1

	local function setCharVisibility(visible)
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") or part:IsA("Decal") then
				if part.Name ~= "HumanoidRootPart" then
					part.LocalTransparencyModifier = visible and 0 or 1
				end
			end
		end
	end

	local function stopVolo()
		if not isGliding then return end
		isGliding = false
		collisioneAttiva = false
		hum.PlatformStand = false
		setCharVisibility(true)

		if currentGlider then currentGlider:Destroy() end
		if root:FindFirstChild("GliderAttachment") then root.GliderAttachment:Destroy() end

		TweenService:Create(cam, TweenInfo.new(0.5), {FieldOfView = 70}):Play()
		RunService:UnbindFromRenderStep("VoloDeltaplano")
	end

	local function startVolo()
		if isGliding or hum.Health <= 0 then return end

		local modelTemplate = ReplicatedStorage.AssetsDeltaplano:FindFirstChildWhichIsA("Model")
		if not modelTemplate then return end

		local nomeModello = modelTemplate.Name
		if CONFIG_AEREI[nomeModello] then
			modVel = CONFIG_AEREI[nomeModello].Velocita
			resCad = CONFIG_AEREI[nomeModello].Caduta
		else
			modVel = 1
			resCad = 1
		end

		root.AssemblyLinearVelocity = Vector3.new(0,0,0)
		root.AssemblyAngularVelocity = Vector3.new(0,0,0)

		isGliding = true
		velocitaAttuale = 80 * modVel
		hum.PlatformStand = true
		setCharVisibility(false)

		currentGlider = modelTemplate:Clone()
		for _, p in pairs(currentGlider:GetDescendants()) do
			if p:IsA("BasePart") then
				p.CanCollide = false 
				p.CanTouch = true    
				p.Massless = true
				p.Touched:Connect(function(hit)
					if isGliding and collisioneAttiva and not hit:IsDescendantOf(char) and hit.CanCollide then
						hum.Health = 0
					end
				end)
			end
		end
		currentGlider.Parent = char

		local main = currentGlider.PrimaryPart or currentGlider:FindFirstChildWhichIsA("BasePart")
		local weld = Instance.new("Weld", main)
		weld.Part0 = main
		weld.Part1 = torso
		weld.C0 = CFrame.new(0, 0, 0) 
		weld.C1 = CFrame.new(0, 0, 0) 

		local attachment = Instance.new("Attachment", root)
		attachment.Name = "GliderAttachment"

		local velocity = Instance.new("LinearVelocity", attachment)
		velocity.MaxForce = 10^6
		velocity.Attachment0 = attachment
		velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector

		local alignOri = Instance.new("AlignOrientation")
		alignOri.Name = "GliderGyro"
		alignOri.Mode = Enum.OrientationAlignmentMode.OneAttachment
		alignOri.Attachment0 = attachment
		alignOri.MaxTorque = 10^6
		alignOri.Responsiveness = 5

		local lookDir = cam.CFrame.LookVector
		local startCF = CFrame.lookAt(root.Position, root.Position + lookDir)
		root.CFrame = startCF
		alignOri.CFrame = startCF
		alignOri.Parent = attachment

		task.delay(1.5, function()
			if isGliding then collisioneAttiva = true end
		end)

		RunService:BindToRenderStep("VoloDeltaplano", 200, function(dt)
			if not isGliding or hum.Health <= 0 then
				stopVolo()
				return
			end

			local targetPos = mouse.Hit.Position
			local direzioneTarget = (targetPos - root.Position).Unit

			if direzioneTarget.Y < -0.2 then
				velocitaAttuale = math.min(velocitaAttuale + (math.abs(direzioneTarget.Y) * (4.5 * modVel)), 250 * modVel)
			elseif direzioneTarget.Y > 0.2 then
				velocitaAttuale = math.max(velocitaAttuale - (direzioneTarget.Y * (3.5 * modVel)), 30 * modVel)
			end
			velocitaAttuale = velocitaAttuale * 0.997 

			alignOri.CFrame = CFrame.lookAt(Vector3.zero, direzioneTarget)

			local baseCaduta = (velocitaAttuale < (55 * modVel)) and -35 or -10
			local cadutaFinale = baseCaduta / math.max(resCad, 0.01)

			velocity.VectorVelocity = (root.CFrame.LookVector * velocitaAttuale) + Vector3.new(0, cadutaFinale, 0)

			cam.FieldOfView = 70 + (velocitaAttuale / (12 * modVel))

			if collisioneAttiva then
				local rayParams = RaycastParams.new()
				rayParams.FilterDescendantsInstances = {char, currentGlider}
				local res = workspace:Raycast(root.Position, root.CFrame.LookVector * 8, rayParams)
				if res and res.Instance.CanCollide then 
					hum.Health = 0 
				end
			end

			if collisioneAttiva and hum.FloorMaterial ~= Enum.Material.Air then
				stopVolo()
			end
		end)
	end

	local connection
	connection = RunService.Heartbeat:Connect(function()
		if not char or not char.Parent then 
			if connection then connection:Disconnect() end 
			return 
		end
		if not isGliding and hum.Health > 0 then
			local pos = root.Position
			if pos.X < START_X and pos.Z > Z_MIN and pos.Z < Z_MAX then
				if hum.FloorMaterial == Enum.Material.Air then
					startVolo()
				end
			end
		end
	end)

	hum.Died:Connect(function()
		stopVolo()
		if connection then connection:Disconnect() end
	end)
end

player.CharacterAdded:Connect(init)
if player.Character then init() end