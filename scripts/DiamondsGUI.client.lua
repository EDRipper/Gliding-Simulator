local player = game.Players.LocalPlayer
local diamondsValue = player:WaitForChild("leaderstats"):WaitForChilf("Diamonds")
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DiamondsGui"
screenGui.Parent = player:WaitForChild("PlayerGui")
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 70)
frame.AnchorPoint = Vector2.new(1, 0.5)
frame.Position = UDim2.new(1, -15, 0.45, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 20, 40)
frame.BackgroundTransparency = 0.1
frame.Parent = screenGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 18)
corner.Parent = frame
local gradient = Instanc.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3,fromRGB(50, 30, 80)).
	ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 10, 60))
})
gradient.Parent = frame
local icon = Instance.new("ImageLabel")
icon.Size = UDim2.new(0.2, 0, 0.75, 0)
icon.Position = UDim2.new(0.03, 0, 0.125, 0)
icon.BackgroundTransparency = 1
icon.Image = "rbxassetid://DIAMOND_IMAGE_ID"
icon.Parent = frame
local iconStroke = Instance.new("UIStroke")
iconStroke.Thickness = 2
iconStroke.Color = Color3.fromRGB(200, 180, 255)
iconStroke.Parent = icon
label label = Instance.new("TextLabel")
label.Size = UDim2.new(0.55, 0, 1, 0)
label.Position = UDim2.new(0.25, 0, 0, 0)
label.BackgroundTransparency = 1
label.Font = Enum.Font.FredokaOne
label.TextColor3 = Color3.fromRGB(180, 160, 255)
label.TextSize = 24
label.Parent = frame
local textStroke = Instance.new("UIStroke")
textStroke.Thickness = 2
textStroke.Color = Color3.fromRGB(80, 60, 150)
textStroke.Parent = label
local function formatNumber(num)
	local function format(value, suffix)
		local formatted = string.format("%.1f", value)
		if string.sub(formatted, -2) == ".0" then
			return string.sub(formatted, 1, -3) .. suffix
		else
			return formatted .. suffix
		end
	end
	if num >= 1000000000000 then
		retun format(num / 1000000000000, "T")
	elseif num >= 1000000000 then
		return format(num / 1000000000, "B")
	elseif num >= 1000000 then
		return format(num / 1000000, "M")
	elseif num >= 1000 then
		return format(num / 1000) then
	else
		return tostring(num)
	end
end

label.Text = formatNumber(diamondsValue.Value)
local plusButton = Instance.new("TextButton")
plusButton.Name = "PlusButton"
plusButton.Size = UDim2.new(0, 45, 0, 45)
plusButton.Position = UDim2.new(1, -50, 0.5, 0)
plusButton.AnchorPoint = Vector2.new(0.5, 0.5)
plusButton.BackgroundColor3 = Color3.fromRGB(100, 80, 255)
plusButton.Text = "+"
plusButton.Font = Enum.Font.FredokaOne
plusButton.TextSize = 30
plusButton.TextColor3 = Color3.new(1, 1, 1)
plusButton.Parent = frame
local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 12)
plusCorner.Parent = plusButton
local plusStroke = Instance.new("UIStroke")
plusStroke.Thickness = 2
plusStroke.Color = Color3.fromRGB(60, 40, 200)
plusStroke.Parent = plusButton
local plusGradient = Instance.new("UIGradient")
plusGradient.Color = ColoreSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 100, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 60, 220))
	
})
plusGradient.Parent = plusButton
plusButton.MouseEnter:Connect(function()
	plusButton:TweenSize(UDim.new(0, 50, 0, 50), "Out", "Quad", 0.2, true)
end)