local player = game.Players.LocalPlayer
local coinsValue = player:WaitForChild("leaderstats"):WaitForChild("Coins")
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "EconomyGui"
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 160, 0, 45)
frame.AnchorPoint = Vector2.new(1, 0.5)
frame.Position = UDim2.new(1, -10, 0.35, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.3
frame.Parent = screenGui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local icon = Instance.new("ImageLabel")
icon.ScaleType = Enum.ScaleType.Fit
icon.Size = UDim2.new(0.3, 0, 0.85, 0)
icon.Position = UDim2.new(0.02, 0, 0.075, 0)
icon.BackgroundTransparency = 1
icon.Image = "rbxassetid://117969822420359"
icon.ScaleType = Enum.ScaleType.Fit 
icon.Parent = frame

local label = Instance.new("TextLabel")
label.Size = UDim2.new(0.6, 0, 1, 0)
label.Position = UDim2.new(0.33, 0, 0, 0)
label.BackgroundTransparency = 1
label.Font = Enum.Font.GothamBold
label.TextColor3 = Color3.fromRGB(255, 215, 0)
label.TextSize = 18
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = frame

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

label.Text = formatNumber(coinsValue.Value)

local plusButton = Instance.new("TextButton")
plusButton.Name = "PlusButton"
plusButton.Size = UDim2.new(0, 30, 0, 30)
plusButton.Position = UDim2.new(1, -35, 0.5, 0)
plusButton.AnchorPoint = Vector2.new(0.5, 0.5)
plusButton.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
plusButton.Text = "+"
plusButton.Font = Enum.Font.GothamBold
plusButton.TextSize = 18
plusButton.TextColor3 = Color3.new(1, 1, 1)
plusButton.Parent = frame
Instance.new("UICorner", plusButton).CornerRadius = UDim.new(0, 5)

coinsValue.Changed:Connect(function(newVal)
	label.Text = formatNumber(newVal)

	frame:TweenSize(UDim2.new(0, 165, 0, 48), "Out", "Quad", 0.1, true)
	plusButton:TweenSize(UDim2.new(0, 34, 0, 34), "Out", "Quad", 0.1, true)
	plusButton.TextSize = 22

	task.delay(0.1, function()
		frame:TweenSize(UDim2.new(0, 160, 0, 45), "Out", "Quad", 0.1, true)
		plusButton:TweenSize(UDim2.new(0, 30, 0, 30), "Out", "Quad", 0.1, true)
		plusButton.TextSize = 18
	end)
end)
local shopGui = Instance.new("ScreenGui")
shopGui.Name = "CoinShopGui"
shopGui.ResetOnSpawn = true
shopGui.Enabled = false
shopGui.Parent = screenGui.Parent

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0.7, 0, 0.8, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(80, 50, 20)
mainFrame.Parent = shopGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Text = "Negozio Monete"
titleLabel.Size = UDim2.new(1, 0, 0.1, 0)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.fromRGB(130, 90, 60)
titleLabel.Font = Enum.Font.LuckiestGuy
titleLabel.TextSize = 28
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.Parent = mainFrame

local closeButton = Instance.new("TextButton")
closeButton.Text = "X"
closeButton.Size = UDim2.new(0, 35, 0, 35)
closeButton.Position = UDim2.new(0.97, 0, 0.5, 0)
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeButton.Font = Enum.Font.LuckiestGuy
closeButton.TextSize = 20
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Parent = titleLabel

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

closeButton.MouseButton1Click:Connect(function()
	shopGui.Enabled = false
end)

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 0.85, 0)
contentFrame.Position = UDim2.new(0, 0, 0.1, 0)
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
layout1.Padding = UDim.new(0, 10)
layout1.Parent = row1

local layout2 = Instance.new("UIListLayout")
layout2.FillDirection = Enum.FillDirection.Horizontal
layout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout2.VerticalAlignment = Enum.VerticalAlignment.Center
layout2.Padding = UDim.new(0, 10)
layout2.Parent = row2

local coinPackages = {
	{amount = 500, price = 20, image = "rbxassetid://117969822420359", productId = 3580457391},
	{amount = 5000, price = 100, image = "rbxassetid://117969822420359", productId = 3580457824},
	{amount = 25000, price = 500, image = "rbxassetid://117969822420359", productId = 3580458311},
	{amount = 50000, price = 1000, image = "rbxassetid://117969822420359", productId = 3580458674},
	{amount = 75000, price = 1250, image = "rbxassetid://117969822420359", productId = 3580459094},
	{amount = 1000000, price = 1500, image = "rbxassetid://117969822420359", productId = 3580459323},
}

local function createPackageButton(packageData, parentFrame)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0, 180, 0, 180)
	button.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
	button.Text = ""
	button.Parent = parentFrame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = button

	local imageLabel = Instance.new("ImageLabel")
	imageLabel.Size = UDim2.new(0.8, 0, 0.55, 0)
	imageLabel.ScaleType = Enum.ScaleType.Fit
	imageLabel.Position = UDim2.new(0.5, 0, 0.25, 0)
	imageLabel.AnchorPoint = Vector2.new(0.5, 0)
	imageLabel.BackgroundTransparency = 1
	imageLabel.Image = packageData.image
	imageLabel.Parent = button

	local priceLabel = Instance.new("TextLabel")
	priceLabel.Size = UDim2.new(1, 0, 0.25, 0)
	priceLabel.Position = UDim2.new(0, 0, 0.75, 0)
	priceLabel.BackgroundTransparency = 1
	priceLabel.Font = Enum.Font.GothamBold
	priceLabel.TextSize = 14
	priceLabel.TextColor3 = Color3.new(0, 0, 0)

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

	priceLabel.Text = formatNumberShop(packageData.amount) .. " = " .. packageData.price .. "R$"
	priceLabel.Parent = button
	
	button.MouseButton1Click:Connect(function()
		if packageData.productId and packageData.productId > 0 then
			game:GetService("MarketplaceService"):PromptProductPurchase(player, packageData.productId)
		end	
	end)
end

for i = 1, 3 do
	createPackageButton(coinPackages[i], row1)
end
for i = 4, #coinPackages do
	createPackageButton(coinPackages[i], row2)
end

plusButton.MouseButton1Click:Connect(function()
	shopGui.Enabled = true
end)