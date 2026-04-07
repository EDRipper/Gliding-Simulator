local TweenService = game:GetService("TweenService")
local playerGui = script.Parent
local originalSizes = {}
local function applyEffect(button)
	originalSizes[button] = button.Size

	local zoomTween = nil

	button.MouseEnter:Connect(function()
		if zoomTween then
			zoomTween:Cancel()
		end

		zoomTween = TweenService:Create(
			button,
			TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{Size = originalSizes[button] + UDim2.new(0.04, 0, 0.04, 0)}
		)
		zoomTween:Play()
	end)

	button.MouseLeave:Connect(function()
		if zoomTween then
			zoomTween:Cancel()
		end

		zoomTween = TweenService:Create(
			button,
			TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{Size = originalSizes[button]}
		)
		zoomTween:Play()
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