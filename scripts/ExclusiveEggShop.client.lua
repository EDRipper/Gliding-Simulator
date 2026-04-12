local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local playerGui  = player:WaitForChild("PlayerGui")

local PRODUCT_IDS= {
	TWO_EGGS = 1791189861,
	EIGHT_EGGS = 1791775634
	
}

local IMAGE_IDS = {
	EGG = "rbxassetid://6811754064",
	STAR = "rbxassetid://6811754064",
	BACKGROUND = "rbxassetid://6811754064"
	
}

local SHOP_POSITION = UDim2.new(0.05, 0, 0.5, 0)
local INVENTORY_POSITION = UDim2.new(0.05, 0, 0.75, 0)

local function formatNumber(num)
	if num >= 1000000 then
		return string.format("%.1fK", num / 1000)
	else
		return tostring(num)
	end
end

local shopGui = Instance.new("ScreenGui")
shopGui.Name = "ExclusiveEggShop"
shopGui.ResetOnSpawn = false
shopGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0.25, 0, 0.35, 0)
mainFrame.Position = SHOP_POSITION
mainFrame.AnchorPoint = Vector2.new(0, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(100, 50, 200)
mainFrame.BackgroundTransparency = 0.1
mainFrame.Parent = shopGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = mainFrame

local starContainer = Instance.new("Frame")
starContainer.Size = UDim2.new(1, 0, 1, 0)
starContainer.BackgroundTransparency = 1
starContainer.ClipsDescendants = true
starContainer.Parent = mainFrame

local stars = {}
for i = 1, 15 do
	local star = Instance.new("ImageLabel")
	star.Name = "Star" .. i
	star.Image = IMAGE_IDS.STAR
	star.BackgroundTransparency = 1
	star.Size = UDim2.new(math.random(), 0, -0.1, 0)
	star.Parent = starContainer
	table.insert(stars, star)
end

local starSpeed = 0.5
for i, star in ipairs(stars) do
	spawn(function()
		while true do
			star.Position = UDim2.new(math.random(), 0, -0.1, 0)
			star.Visible = true
			
			local startTime = tick()
			while tick() -startTime < starSpeed do
				local progress = (tick() - startTime) / starSpeed
				star.Position = UDim2.new(
					star.Position.X.Scale,
					star.Position.X.Offset,
					-0.1 + progress * 1.1,
					0
				
				)
				star.ImageTransparency = 0.5 + progress * 0.5
				wait(0.03)
			end
			star.Visible = false
			wait(math.random(0.5, 2))
		end
	end)
end

local title = Instance.new("TextLabel")
title.Text = "Exclusive Egg Shop"
title.Size = UDim2.new(1, 0, 0.15, 0)
title.Position  = UDim2.new(0, 0, 0.05, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.LuckiestGuy
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextStrokeTransparency = 0.5
title.Parent = mainFrame

local closeButton = Instance.new("TextButton")
closeButton.Text = "X"
closeButton.Size = UDim2.new (0, 35, 0, 35)
closeButton.Position = UDim2.new(1, -40, 0, 5)
closeButton.AnchorPoint = Vector2.new(1, 0)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeButton.Font = Enum.Font.LuckiestGuy
closeButton.TextSize = 18
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Parent = mainFrame
local closeCorner = Instance.new ("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton
closeButton.MouseButton1Click:Connect(function()
	shopGui.Enabled = not shopGui.Enabled
	inventoryGui.Enabled = not inventoryGui.Enabled
end)

local optionsFrame = Instance.new("Frame")
optionsFrame.Size = UDim2.new(0.9, 0, 0.6, 0)
optionsFrame.Position = UDim2.new(0.05, 0, 0.25, 0)
optionsFrame.BackgroundTransparency = 1
optionsFrame.Parent = mainFrame
local layout = Instance.new ("UIListLayout")
layout.FillDirection = Enum.FillDirection.Vertical
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Center
layout.Padding = UDim.new(0, 15)
layout.Parent = optionsFrame

local button2Eggs = Instance.new("TextButton")
button2Eggs.Text = ""
button2Eggs.Size = UDim2.new(1, 0, 0, 80)
button2Eggs.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
button2Eggs.Parent = optionsFrame
local corner2 = Instance.new("UICorner")
corner2.CornerRadius = UDim.new(0, 10)
corner2.Parent = button2Eggs
local icon2 = Instance.new("ImageLabel")
icon2.Image = IMAGE_IDS.EGG
icon2.Size = UDim2.new(0.4, 0, 0.7, 0)
icon2.Position = UDim2.new(0.1, 0, 0.15, 0)
icon2.BackgroundTransparency = 1
icon2.Parent = button2Eggs
local text2 = Instance.new("TextLabel")
text2.Text = "2 Exclusive Eggs\n240 Robux"
text2.Size = UDim2.new(0.5, 0, 0.8, 0)
text2.Position = UDim2.new(0.5, 0, 0.1, 0)
text2.BackgroundTransparency = 1
text2.Font = Enum.Font.GothamBold
text2.TextSize = 14
text2.TextColor3 = Color3.new(0, 0, 0)
text2.TextXAlignment = Enum.TextXAlignment.Left
text2.Parent = button2Eggs

local button8Eggs = Instance.new("TextButton")
button8Eggs.Text = ""
button8Eggs.Size = UDim2.new(1, 0, 0, 80)
button8Eggs.BackgroundColor3 = Color3.fromRGB(180, 160, 255)
button8Eggs.Parent = optionsFrame
local corner8 = Instance.new("UICorner")
corner8.CornerRadius = UDim.new(0, 10)
corner8.Parent = button8Eggs
local icon8 = Instance.new("ImageLabel")
icon8.Image = IMAGE_IDS.EGG
icon8.Size = UDim2.new(0.4, 0, 0.7, 0)
icon8.Position = UDim2.new(0.1, 0, 0.15, 0)
icon8.BackgroundTransparency = 1
icon8.Parent = button8Eggs
local text8 = Instance.new("TextLabel")
text8.Text = "8 Exclusive Eggs\n950 Robux"
text8.Size = UDim2.new(0.5, 0, 0.8, 0)
text8.Position = UDim2.new(0.5, 0, 0.1, 0)
text8.BackgroundTransparency = 1
text8.Font = Enum.Font.GothamBold
text8.TextSize = 14
text8.TextColor3 = Color3.new(0, 0, 0)
text8.TextXAlignment = Enum.TextXAlignment.Left
text8.Parent = button8Eggs

local inventoryGui = Instance.new("ScreenGui")
inventoryGui.Name = "EggInventory"
inventoryGui.ResetOnSpawn = false
inventoryGui.Parent = playerGui
local invFrame = Instance.new("Frame")
invFrame.Name = "InventoryFrame"
invFrame.Size = UDim2.new(0.25, 0, 0.15, 0)
invFrame.Position = INVENTORY_POSITION
invFrame.AnchorPoint = Vector2.new(0, 0.5)
invFrame.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
invFrame.BackgroundTransparency = 0.1
invFrame.Parent = inventoryGui
local invCorner = Instance.new("UICorner")
invCorner.CornerRadius = UDim.new(0, 12)
invCorner.Parent = invFrame
local invStroke = Instance.new("UIStroke")
invStroke.Color = Color3.fromRGB(150, 100, 50)
invStroke.Thickness = 3
invStroke.Parent = invFrame

local invTitle = Instance.new("TextLabel")
invTitle.Text = "📦 LE TUE UOVA"
invTitle.Size = UDim2.new(1, 0, 0.3, 0)
invTitle.Position = UDim2.new(0, 0, 0, 0)
invTitle.BackgroundTransparency = 1
invTitle.Font = Enum.Font.Cartoon
invTitle.TextSize = 16
invTitle.TextColor3 =  Color3.fromRGB(100, 50, 0)
invTitle.Parent = invFrame

local eggsContainer = Instance.new("Frame")
eggsContainer.Size = UDim2.new(1, 0, 0.7, 0)
eggsContainer.Position = UDim2.new(0, 0, 0.3, 0)
eggsContainer.BackgroundTransparency = 1
eggsContainer.Parent = invFrame

local eggsLayout = Instance.new("UIListLayout")
eggsLayout.FillDirection = Enum.FillDirection.Horizontal
eggsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
eggsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
eggsLayout.Padding = UDim.new(0, 5)
eggsLayout.Parent = eggsContainer

local emptyLabel = Instance.new("TextLabel")
emptyLabel.Text = "Nessun uovo acquistato"
emptyLabel.Size = UDim2.new(1, 0, 1, 0)
emptyLabel.BackgroundTransparency = 1
emptyLabel.Font = Enum.Font.Cartoon
emptyLabel.TextSize = 14
emptyLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
emptyLabel.Parent = eggsContainer

local DataStoreService = game:GetService("DataStoreService")
local eggsDataStore = DataStoreService:GetDataStore("PlayerEggs_" .. game.PlaceId)

local playerEggs = {}
local function loadPlayerEggs()
	local success, data = pcall(function()
		return eggsDataStore:GetAsync("Player_" .. player.UserId)
	end)
	if success and data then
		playerEggs = data
	else
		playerEggs = {count = 0, lastPurchase = os.time()}
	end
	updateInventoryDisplay()
end

local function savePlayerEggs()
	local success, errorMsg = pcall(function()
		eggsDataStore:SetAsync("Player_" .. player.UserId, playerEggs)
	end)
	if not success then
		warn("Errore salvataggio uova:", errorMsg)
	end
end

local function updateInventoryDisplay()
	
	for _, child in ipairs(eggsContainer:GetChildren()) do
		if child:IsA("ImageLabel") then
			child:Destroy()
		end
	end
	
	if emptyLabel then
		emptyLabel.Visible = (playerEggs.count or 0) == 0
	end
	
	local eggCount = playerEggs.count or 0
	for i = 1, math.min(eggCount, 10) do
		local eggIcon = Instance.new("ImageLabel")
		eggIcon.Size = UDim2.new(0, 30, 0, 30)
		eggIcon.BackgroundTransparency = 1
		eggIcon.Parent = eggsContainer
		
	end
	
	if eggCount > 10 then
		local counter = Instance.new("TextLabel")
		counter.Text = "+" .. (eggCount - 10)
		counter.Size = UDim2.new(0, 30, 0, 30)
		counter.BackgroundTransparency = 1
		counter.Font = Enum.Font.Cartoon
		counter.TextSize = 12
		counter.TextColor3 = Color3.fromRGB(100, 50, 0)
		counter.Parent = eggsContainer
	end
	
	invTitle.Text = "📦 LE TUE UOVA: " .. eggCount
end

local function puchaseEggs(productId, eggAmount)
	
	if game:GetService("RunService"):IsStudio() then
		
		playerEggs.count = (playerEggs.count or 0) + eggAmount
		updateInventoryDisplay()
		savePlayerEggs()
		
		local notif = Instance.new("TextLabel")
		notif.Text = "Test: +" .. eggAmount .. " uova!"
		notif.Size = UDim2.new(0.5, 0, 0, 40)
		notif.Position = UDim2.new(0.25, 0, 0.8, 0)
		notif.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
		notif.TextColor3 = Color3.new (1, 1, 1)
		notif.Font = Enum.Font.GothamBold
		notif.TextSize = 16
		notif.Parent = mainFrame
		Instance.new("UICorner", notif).CornerRadius = UDim.new(0, 8)
		wait(2)
		notif:Destroy()
		return
	end
	
	MarketplaceService:PromptProductPurchase(player, productId)
end

button2Eggs.MouseButton1Click:Connect(function()
	puchaseEggs(PRODUCT_IDS.TWO_EGGS, 2)
end)
button8Eggs.MouseButton1Click:Connect(function()
	puchaseEggs(PRODUCT_IDS.EIGHT_EGGS, 8)
end)

local function onPurchaseSuccess(receiptInfo)
	local productId = receiptInfo.ProductId
	if productId == PRODUCT_IDS.TWO_EGGS then
		playerEggs.count = (playerEggs.count or 0) + 2
	elseif productId == PRODUCT_IDS.EIGHT_EGGS then
		playerEggs.count = (playerEggs.count or 0) + 8
	else
		warn("Product ID sconosciuto", productId)
		return
	end
	playerEggs.lastPurchase = os.time()
	
	savePlayerEggs()
	updateInventoryDisplay()
	
	print("Acquisto completato! Nuove uova:" .. playerEggs.count)
end

if not game:GetService("RunService"):IsStudio() then
	MarketplaceService.PromptProductPurchaseFinished:Connect(function(player, productId, wasPurchased)
		if player == game.Players.LocalPlayer and wasPurchased then
			onPurchaseSuccess({ProductId = productId})
		end
	end)
end

loadPlayerEggs()

shopGui.Enabled = true
inventoryGui.Enabled = true
print("Exclusive Egg Shop caricato!")
print("Prodotti configurati: 2 Eggs → " .. PRODUCT_IDS.TWO_EGGS)
print("Prodotti configurati: 8 Eggs →" ..PRODUCT_IDS.EIGHT_EGGS)