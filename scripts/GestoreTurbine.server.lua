local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local FORZA_SPINTA = 200
local RAGGIO = 100
local ALTEZZA_MAX = 500

local function getTurbine()
	local turbine = {}
	for _, obj in pairs(workspace:GetChildren()) do
		if obj.Name == "Turbina" then
			table.insert(turbine, obj)
		end
	end
	return turbine
end

RunService.Heartbeat:Connect(function()
	local turbine = getTurbine()
	for _, player in pairs(Players:GetPlayers()) do
		local char = player.Character
		if not  char then continue end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then continue end
		
		for _, turbina in pairs(turbine) do
			local turbPos = turbina:IsA("Model") and turbina:GetPivot().Position or turbina.Position
			local distanza = (Vector3.new(root.Position.X, turbPos.Y, root.Position.Z) - turbPos).Magnitude
			local altezzaSopra = root.Position.Y - turbPos.Y
			if distanza < RAGGIO and altezzaSopra > 0 and altezzaSopra < ALTEZZA_MAX then
				local forza = FORZA_SPINTA * (1 - altezzaSopra / ALTEZZA_MAX)
				root.AssemblyLinearVelocity = Vector3.new(
					root.AssemblyLinearVelocity.X,
					math.max(root.AssemblyLinearVelocity.Y, forza),
					root.AssemblyLinearVelocity.Z
				)
			end
		end
	end
end)