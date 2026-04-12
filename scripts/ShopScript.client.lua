local ReplicatedStorage = game:GetService("ReplicatedStorage")
local OpenShopEvent = ReplicatedStorage:WaitForChild("OpenShopEvent")
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local shopGui = Instance.new("ScreenGui")
shopGui.Name = "ShopGui"
shopGui.ResetOnSpawn = false
shopGui.Enabled = false
shopGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0.6, 0, 0.7, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(80, 50, 20)
mainFrame.Parent = shopGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local titlelabel = Instance.new("TextLabel")
titlelabel.Text = "Negozio Paracaduti"
titlelabel.Size = UDim2.new(1, 0, 0.1, 0)
titlelabel.Position = UDim2.new(0, 0, 0, 0) 
titlelabel.BackgroundColor3 = Color3.fromRGB(130, 90, 60)
titlelabel.Font = Enum.Font.LuckiestGuy
titlelabel.TextSize = 28
titlelabel.TextColor3 = Color3.new(1, 1, 1)
titlelabel.Parent = mainFrame

local closeButton = Instance.new("TextButton")
closeButton.Text ="X"
closeButton.Size = UDim2.new(0, 35, 0, 35) 
closeButton.Position = UDim2.new(0.97, 0, 0.5, 0) 
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeButton.Font = Enum.Font.LuckiestGuy
closeButton.TextSize = 20
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Parent = titlelabel

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

closeButton.MouseButton1Click:Connect(function()
	shopGui.Enabled = false
end)

local listFrame = Instance.new("ScrollingFrame")
listFrame.Size = UDim2.new(0.95, 0, 0.85, 0)
listFrame.Position = UDim2.new(0.5, 0, 0.55, 0)
listFrame.AnchorPoint = Vector2.new(0.5, 0.5)
listFrame.BackgroundTransparency = 1
listFrame.CanvasSize = UDim2.new(0, 0, 2, 0)
listFrame.ScrollBarThickness = 6
listFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.Padding = UDim.new(0, 10)
listLayout.Parent = listFrame

local shopItems = {
	{name = "Aeroplano di carta", price = 0, gliderName = "GliderModel", image = "rbxassetid://15286592966"},
	{name = "Sky-Runner", price = 150, gliderName = "DeltaplanoVeloce", image = "rbxassetid://10631671041"},
	{name = "Ali di Falco", price = 450, gliderName = "DeltaplanoLeggero", image = "rbxassetid://15444158485"},
	{name = "Deltaplano boost", price = 1200, gliderName = "DeltaplanoBoost", image = "rbxassetid://10600115715"},
	{name = "Ali del Drago", price = 5000, gliderName = "DeltaplanoDrago", image = "rbxassetid://15444155122"},    
}

local function createShopEntry(itemData)
	local entryFrame = Instance.new("Frame")
	entryFrame.Size = UDim2.new(0.95, 0, 0, 80) 
	entryFrame.BackgroundColor3 = Color3.fromRGB(110, 70, 30)
	entryFrame.Parent = listFrame

	local entryCorner = Instance.new("UICorner")
	entryCorner.CornerRadius = UDim.new(0, 8)
	entryCorner.Parent = entryFrame

	-- Immagine più larga verso destra
	local iconFrame = Instance.new("Frame")
	iconFrame.Size = UDim2.new(0.25, 0, 0.8, 0) 
	iconFrame.Position = UDim2.new(0.02, 0, 0.5, 0)
	iconFrame.AnchorPoint = Vector2.new(0, 0.5)
	iconFrame.BackgroundColor3 = Color3.fromRGB(150, 100, 60)
	iconFrame.Parent = entryFrame

	local iconImage = Instance.new("ImageLabel")
	iconImage.Size = UDim2.new(0.9, 0, 0.9, 0)
	iconImage.Position = UDim2.new(0.5, 0, 0.5, 0)
	iconImage.AnchorPoint = Vector2.new(0.5, 0.5)
	iconImage.BackgroundTransparency = 1
	iconImage.ScaleType = Enum.ScaleType.Fit 
	iconImage.Image = itemData.image
	iconImage.Parent = iconFrame

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Text = itemData.name
	nameLabel.Size = UDim2.new(0.4, 0, 1, 0)
	nameLabel.Position = UDim2.new(0.3, 0, 0, 0) 
	nameLabel.BackgroundTransparency = 1
	nameLabel.Font = Enum.Font.LuckiestGuy
	nameLabel.TextColor3 = Color3.new(1, 1, 1)
	nameLabel.TextSize = 18
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.Parent = entryFrame

	local buyButton = Instance.new("TextButton")
	buyButton.Text = "ACQUISTA: " .. itemData.price .. " C"
	buyButton.Size = UDim2.new(0.25, 0, 0.5, 0)
	buyButton.Position = UDim2.new(0.97, 0, 0.5, 0)
	buyButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
	buyButton.Font = Enum.Font.LuckiestGuy
	buyButton.TextColor3 = Color3.new(1, 1, 1)
	buyButton.TextSize = 16 
	buyButton.TextScaled = false 
	buyButton.AnchorPoint = Vector2.new(1, 0.5)
	buyButton.Parent = entryFrame

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 6)
	btnCorner.Parent = buyButton
	
	local equippedGlider = player:FindFirstChild("EquippedGlider")
	if equippedGlider and equippedGlider.Value == itemData.gliderName then
		buyButton.Text = "EQUIPAGGIATO!"
		buyButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	end
	if equippedGlider then
		equippedGlider.Changed:Connect(function(newVal)
			if newVal == itemData.gliderName then
				buyButton.Text = "EQUIPAGGIATO!"
				buyButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
			else
				buyButton.Text = "ACQUISTA: " .. itemData.price .. " C"
				buyButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
			end
		end)
	end
	
	
	buyButton.MouseButton1Click:Connect(function()
		local leaderstats = player:WaitForChild("leaderstats")
		local coins = leaderstats:FindFirstChild("Coins")

		if coins and coins.Value >= itemData.price then
			game:GetService("ReplicatedStorage"):WaitForChild("RemoveCoins"):FireServer(itemData.price)

			game:GetService("ReplicatedStorage"):WaitForChild("EquipGlider"):FireServer(itemData.gliderName)

			buyButton.Text = "EQUIPAGGIATO!"
			buyButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
		else
			buyButton.Text = "Monete insufficienti!"
			buyButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
			task.wait(2)
			buyButton.Text = "ACQUISTA: " .. itemData.price .. " C"
			buyButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
			
		end
	end)
	
end

for _, item in ipairs(shopItems) do
	createShopEntry(item)
end

OpenShopEvent.OnClientEvent:Connect(function()
	shopGui.Enabled = true
end)