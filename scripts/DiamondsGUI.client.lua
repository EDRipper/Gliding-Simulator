local player = game.Players.LocalPlayer
local diamondsValue = player:WaitForChild("leaderstats"):WaitForChild("Diamonds")
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DiamondsGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 170, 0, 50)
frame.AnchorPoint = Vector2.new(1, 0.5)
frame.Position = UDim2.new(1, -15, 0.45, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 20, 40)
frame.BackgroundTransparency = 0.1
frame.Parent = screenGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Thickness = 3
stroke.Color = Color3.fromRGB(100, 70, 255)
stroke.Parent = frame
local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 30, 80)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 10, 60))
})
gradient.Parent = frame
local icon = Instance.new("ImageLabel")
icon.Size = UDim2.new(0, 35, 0, 35)
icon.Position = UDim2.new(0.05, 0, 0.5, 0)
icon.AnchorPoint = Vector2.new(0, 0.5)
icon.BackgroundTransparency = 1
icon.BackgroundSizePixel = 0
icon.Image = "rbxassetid://6811754064"
icon.Parent = frame
local iconStroke = Instance.new("UIStroke")
iconStroke.Thickness = 2
iconStroke.Color = Color3.fromRGB(200, 180, 255)
iconStroke.Parent = icon
local label = Instance.new("TextLabel")
label.Size = UDim2.new(0.4, 0, 1, 0)
label.Position = UDim2.new(0.32, 0, 0, 0)
label.BackgroundTransparency = 1
label.Font = Enum.Font.FredokaOne
label.TextColor3 = Color3.fromRGB(180, 160, 255)
label.TextSize = 20
label.TextXAlignment = Enum.TextXAlignment.Left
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
		return format(num / 1000000000000, "T")
	elseif num >= 1000000000 then
		return format(num / 1000000000, "B")
	elseif num >= 1000000 then
		return format(num / 1000000, "M")
	elseif num >= 1000 then
		return format(num / 1000, "k")
	else
		return tostring(num)
	end
end
label.Text = formatNumber(diamondsValue.Value)
local plusButton = Instance.new("TextButton")
plusButton.Name = "PlusButton"
plusButton.Size = UDim2.new(0, 34, 0, 34)
plusButton.Position = UDim2.new(1, -25, 0.5, 0)
plusButton.AnchorPoint = Vector2.new(0.5, 0.5)
plusButton.BackgroundColor3 = Color3.fromRGB(100, 80, 255)
plusButton.Text = "+"
plusButton.Font = Enum.Font.FredokaOne
plusButton.TextSize = 24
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
plusGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 100, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 60, 220))
})
plusGradient.Parent = plusButton
plusButton.MouseEnter:Connect(function()
	plusButton:TweenSize(UDim2.new(0, 50, 0, 50), "Out", "Quad", 0.2, true)
end)
plusButton.MouseLeave:Connect(function()
	plusButton:TweenSize(UDim2.new(0, 45, 0, 45), "Out", "Quad", 0.2, true)
end)
diamondsValue.Changed:Connect(function(newVal)
	label.Text = formatNumber(newVal)
	frame:TweenSize(UDim2.new(0, 230, 0, 75), "Out", "Quad", 0.15, true)
	plusButton:TweenSize(UDim2.new(0, 50, 0, 50), "Out", "Quad", 0.15, true)
	task.delay(0.15, function()
		frame:TweenSize(UDim2.new(0, 220, 0, 70), "Out", "Quad", 0.15, true)
		plusButton:TweenSize(UDim2.new(0, 45, 0, 45), "Out", "Quad", 0.15, true)
	end)
end)
local shopGui = Instance.new("ScreenGui")
shopGui.Name = "DiamondShopGui"
shopGui.ResetOnSpawn = false
shopGui.Enabled = false
shopGui.Parent = screenGui.Parent
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0.75, 0, 0.85, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 20, 80)
mainFrame.Parent = shopGui
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 20)
mainCorner.Parent = mainFrame
local mainStroke = Instance.new("UIStroke")
mainStroke.Thickness = 4
mainStroke.Color = Color3.fromRGB(120, 80, 200)
mainStroke.Parent = mainFrame
local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 30, 120)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 10, 70))
})
mainGradient.Parent = mainFrame
local titleLabel = Instance.new("TextLabel")
titleLabel.Text = "NEGOZIO DIAMANTI"
titleLabel.Size = UDim2.new(1, 0, 0.12, 0)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.fromRGB(80, 50, 150)
titleLabel.Font = Enum.Font.FredokaOne
titleLabel.TextSize = 32
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.Parent = mainFrame
local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 20)
titleCorner.Parent = titleLabel
local titleStroke = Instance.new("UIStroke")
titleStroke.Thickness = 3
titleStroke.Color = Color3.fromRGB(150, 120, 255)
titleStroke.Parent = titleLabel
local closeButton = Instance.new("TextButton")
closeButton.Text = "X"
closeButton.Size = UDim2.new(0, 40, 0, 40)
closeButton.Position = UDim2.new(0.96, 0, 0.5, 0)
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
closeButton.Font = Enum.Font.FredokaOne
closeButton.TextSize = 24
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Parent = titleLabel
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 10)
closeCorner.Parent = closeButton
local closeStroke = Instance.new("UIStroke")
closeStroke.Thickness = 2
closeStroke.Color = Color3.fromRGB(150, 40, 40)
closeStroke.Parent = closeButton
closeButton.MouseButton1Click:Connect(function()
	shopGui.Enabled = false
end)
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 0.83, 0)
contentFrame.Position = UDim2.new(0, 0, 0.12, 0)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame
local row1 = Instance.new("Frame")
row1.Size = UDim2.new(1, 0, 0.5, 0)
row1.Position = UDim2.new(0, 0, 0, 0)
row1.BackgroundTransparency = 1
row1.Parent = contentFrame
local row2 = Instance.new("Frame")
row2.Size = UDim2.new(1, 0, 0.5, 0)
row2.Position = UDim2.new(0, 0, 0.5, 0)
row2.BackgroundTransparency = 1
row2.Parent = contentFrame
local layout1 = Instance.new("UIListLayout")
layout1.FillDirection = Enum.FillDirection.Horizontal
layout1.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout1.VerticalAlignment = Enum.VerticalAlignment.Center
layout1.Padding = UDim.new(0, 15)
layout1.Parent = row1
local layout2 = Instance.new("UIListLayout")
layout2.FillDirection = Enum.FillDirection.Horizontal
layout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout2.VerticalAlignment = Enum.VerticalAlignment.Center
layout2.Padding = UDim.new(0, 15)
layout2.Parent = row2
local diamondPackages = {
	{amount = 100, price = 20, image = "rbxassetid://6811754064"},
	{amount = 1000, price = 100, image = "rbxassetid://6811754064"},
	{amount = 5000, price = 500, image = "rbxassetid://6811754064"},
	{amount = 10000, price = 1000, image = "rbxassetid://6811754064"},
	{amount = 100000, price = 10000, image = "rbxassetid://6811754064"},
	{amount = 1000000, price = 100000, image = "rbxassetid://6811754064"},
}
local function createPackageButton(packageData, parentFrame)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0, 200, 0, 200)
	button.BackgroundColor3 = Color3.fromRGB(140, 100, 255)
	button.Text = ""
	button.Parent = parentFrame
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 15)
	corner.Parent = button
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 3
	stroke.Color = Color3.fromRGB(100, 60, 220)
	stroke.Parent = button
	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 120, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 80, 220))
	})
	gradient.Parent = button
	local imageLabel = Instance.new("ImageLabel")
	imageLabel.Size = UDim2.new(0.75, 0, 0.6, 0)
	imageLabel.ScaleType = Enum.ScaleType.Fit
	imageLabel.Position = UDim2.new(0.5, 0, 0.25, 0)
	imageLabel.AnchorPoint = Vector2.new(0.5, 0)
	imageLabel.BackgroundTransparency = 1
	imageLabel.Image = packageData.image
	imageLabel.Parent = button
	local imageStroke = Instance.new("UIStroke")
	imageStroke.Thickness = 2
	imageStroke.Color = Color3.fromRGB(220, 200, 255)
	imageStroke.Parent = imageLabel
	local priceLabel = Instance.new("TextLabel")
	priceLabel.Size = UDim2.new(1, 0, 0.25, 0)
	priceLabel.Position = UDim2.new(0, 0, 0.75, 0)
	priceLabel.BackgroundTransparency = 1
	priceLabel.Font = Enum.Font.FredokaOne
	priceLabel.TextSize = 18
	priceLabel.TextColor3 = Color3.new(1, 1, 1)
	local function formatNumberShop(num)
		local function format(value, suffix)
			local formatted = string.format("%.1f", value)
			if string.sub(formatted, -2) == ".0" then
				return string.sub(formatted, 1, -3) .. suffix
			else
				return formatted .. suffix
			end
		end
		if num >= 1000000000000 then
			return format(num / 1000000000000, "T")
		elseif num >= 1000000000 then
			return format(num / 1000000000, "B")
		elseif num >= 1000000 then
			return format(num / 1000000, "M")
		elseif num >= 1000 then
			return format(num / 1000, "k")
		else
			return tostring(num)
		end
	end
	priceLabel.Text = formatNumberShop(packageData.amount) .. " = " .. packageData.price .. "R{{CODE_BLOCK_1}}quot;
	priceLabel.Parent = button
	button.MouseEnter:Connect(function()
		button:TweenSize(UDim2.new(0, 210, 0, 210), "Out", "Quad", 0.2, true)
	end)
	button.MouseLeave:Connect(function()
		button:TweenSize(UDim2.new(0, 200, 0, 200), "Out", "Quad", 0.2, true)
	end)
end
for i = 1, 3 do
	createPackageButton(diamondPackages[i], row1)
end
for i = 4, #diamondPackages do
	createPackageButton(diamondPackages[i], row2)
end
plusButton.MouseButton1Click:Connect(function()
	shopGui.Enabled = true
end)