local TweenService = game:GetService("TweenService")
local playerGui = script.Parent

local function applyEffect(button)
	button.MouseEnter:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.2), {Size = button.Size + UDim2.new(0.02, 0, 0.02, 0)}):Play()	
	end)

	button.MouseLeave:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.2), {Size = button.Size - UDim2.new(0.02, 0, 0.02, 0)}):Play()

	end)
end

playerGui.DescendantAdded:Connect(function(descendant)
	if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
		applyEffect(descendant)
	end
end)

for _, descendant in ipairs(playerGui:GetDescendants()) do
	if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
		applyEffect(descendant)
	end
end