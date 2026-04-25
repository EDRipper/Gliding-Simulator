local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local petBasePositions = {}

RunService.Heartbeat:Connect(function(dt)
	local character = player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	
	for _, petModel in pairs(workspace:GetChildren()) do
		if petModel.Name:find("FollowPet_" .. player.UserId) then
			if petModel:IsA("Model") and petModel.PrimaryPart then
				local offsetAttr = petModel:GetAttribute("Offset")
				if not offsetAttr then continue end
				
				local targetPos = (root.CFrame * CFrame.new(offsetAttr)).Position
				if not petBasePositions[petModel] then
					petBasePositions[petModel] = targetPos
				end
				
				local currentBasePos = petBasePositions[petModel]
				local newBasePos = currentBasePos:Lerp(targetPos, math.clamp(dt * 5, 0, 1))
				petBasePositions[petModel] = newBasePos
				
				local breathOffset = math.sin(tick() * 2 + offsetAttr.X) * 0.08
				local finalPos = newBasePos + Vector3.new(0, breathOffset, 0)
				local direction = (root.Position - finalPos)
				local flatDirection = Vector3.new(direction.X, 0, direction.Z)
				if flatDirection.Magnitude > 0.1 then
					local baseCFrame = CFrame.lookAt(finalPos, finalPos + flatDirection)
					petModel:PivotTo(baseCFrame * CFrame.Angles(0, math.rad(180), 0))
				else
					petModel:PivotTo(CFrame.new(finalPos))
				end
			end
		end
	end
end)

RunService.Heartbeat:Connect(function()
	for petModel in pairs(petBasePositions) do
		if not petModel or not petModel.Parent then
			petBasePositions[petModel] = nil
		end
	end
end)