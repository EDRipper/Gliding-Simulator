local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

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
				local currentPos = petModel.PrimaryPart.Position
				local targetPos = (root.CFrame * CFrame.new(offsetAttr)).Position
				local newPos = currentPos:Lerp(targetPos, math.clamp(dt * 5, 0, 1))
				local breathOffset = math.sin(tick() * 2 + offsetAttr.X) * 0.05
				local finalPos = newPos + Vector3.new(0, breathOffset, 0)
				local direction = (root.Position - finalPos)
				local flatDirection = Vector3.new(direction.X, 0, direction.Z)
				if flatDirection.Magnitude > 0.1 then
					petModel:PivotTo(CFrame.lookAt(finalPos, finalPos + flatDirection))
				else
					petModel:PivotTo(CFrame.new(finalPos))
				end
			end
		end
	end
end)