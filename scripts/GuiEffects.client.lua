local TweenService = game:GetService("TweenService")
local playerGui = script.Parent

local originalSizes = {}
local activeConnection = {}

local function applyEffect(button)
	if activeConnection[button] then return end
	activeConnection[button] = true
	
	if not originalSizes[button] then
		originalSizes[button] = button.Size
	end

	local originalSize = originalSizes[button]
	local hoveredSize = UDim2.new(
		originalSize.X.Scale + 0.02, originalSize.X.Offset,
		originalSize.Y.Scale + 0.02, originalSize.Y.Offset
	)

	button.MouseEnter:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = hoveredSize}):Play()    
	end)

	button.MouseLeave:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = originalSize}):Play()
	end)
end

local function checkDescendant(descendant)
	if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
		applyEffect(descendant)
	end
end

playerGui.DescendantAdded:Connect(checkDescendant)

for _, descendant in ipairs(playerGui:GetDescendants()) do
	checkDescendant(descendant)
end