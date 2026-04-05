local ReplicatedStorage = game:GetService("ReplicatedStorage")

local OpenShopEvent =ReplicatedStorage:WaitForChild("OpenShopEvent")

local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")


local shopGui = Instance.new("ScreenGui")

shopGui.Name ="ShopGui"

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

mainCorner.Parent  = mainFrame


local mainStroke = Instance.new("UIStroke")

mainStroke.Thickness = 5

mainStroke.Color = Color3.new(0, 0, 0)

mainStroke.Parent = mainFrame


local titlelabel = Instance.new("TextLabel")

titlelabel.Text ="Negozio Paracaduti"

titlelabel.Size = UDim2.new(1, 0, 0.1, 0)

titlelabel.Position = UDim2.new(0, 0, -0.05, 0)

titlelabel.BackgroundColor3 = Color3.fromRGB(130, 90, 60)

titlelabel.Font = Enum.Font.LuckiestGuy

titlelabel.TextColor3 = Color3.new(1, 1, 1)

titlelabel.TextSize = 28

titlelabel.Parent = mainFrame


local titleStroke = Instance.new("UIStroke")

titleStroke.Thickness = 3

titleStroke.Color = Color3.new(0, 0, 0)

titleStroke.Parent = titlelabel


local closeButton = Instance.new("TextButton")

closeButton.Text ="X"

closeButton.Size = UDim2.new(0.08, 0, 0.08, 0)

closeButton.Position = UDim2.new(0.95, 0, 0.02, 0)

closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)

closeButton.Font = Enum.Font.LuckiestGuy

closeButton.TextColor3 = Color3.new(1, 1, 1)

closeButton.TextSize = 24

closeButton.Parent = mainFrame


local closeStroke = Instance.new("UIStroke")

closeStroke.Thickness = 2

closeStroke.Color = Color3.new(0, 0, 0)

closeStroke.Parent = closeButton


closeButton.MouseButton1Click:Connect(function()
	shopGui.Enabled = false	
end)


local listFrame = Instance.new ("ScrollingFrame")

listFrame.Name = "ItemField"

listFrame.Size = UDim2.new(0.95, 0, 0.8, 0)

listFrame.Position = UDim2.new(0.5, 0, 0.55, 0)

listFrame.AnchorPoint = Vector2.new(0.5, 0.5)

listFrame.BackgroundTransparency = 1

listFrame.BorderSizePixel = 0

listFrame.CanvasSize = UDim2.new(0, 0, 1.7, 0)

listFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")

listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

listLayout.Padding = UDim.new(0, 10)

listLayout.Parent = listFrame

local shopItems = {
	
	{
		name = "Aeroplano di carta",
		price = 0,
		rarity = "Comune",
		desc = "Leggero ma difficile da controllare nelle correnti forti",
		image = "rbxassetid://15286592966",
	},
	{
		name = "Sky-Runner",
		price = 150,
		rarity = "Comune",
		desc = "Un classico deltaplano sportivo. Ottimo bilanciamento tra velocità e stabilità.",
		image = "rbxassetid://10631671041",
	},
	{
		name = "Ali di Falco",
		price = 450,
		rarity = "Raro",
		desc = "Velocissimo ma instabile.",
		image = "rbxassetid://15444158485",
	},
	{
		name = "Deltaplano boost",
		price = 1200,
		rarity = "Epico",
		desc = "Dotato di piccoli propulsori che permettono di dare un piccolo boost quando si è contro vento",
		image = "rbxassetid://10600115715",
	},
	{
		name = "Ali del Drago",
		price = 5000,
		rarity = "Epico",
		desc = "Il deltaplano quasi perfetto dotato dall'incredibile potenza del drago millenario pecca in manegevolezza",
		image = "rbxassetid://15444155122",
	},
}

local function createShopEntry (itemData)
	
	local entryFrame = Instance.new("Frame")
	
	entryFrame.Size = UDim2.new(1, 0, 0.25, 0)
	
entryFrame.BackgroundColor3 = Color3.fromRGB(110, 70, 30)

entryFrame.BorderSizePixel = 0

entryFrame.Parent = listFrame
 
 
local entryCorner = Instance.new("UICorner")

entryCorner.CornerRadius = UDim.new(0, 8)
entryCorner.Parent = entryFrame


local entryStroke = Instance.new("UIStroke")
entryStroke.Thickness =2
entryStroke.Color = Color3.new(0, 0, 0)
entryStroke.Parent = entryFrame


local iconFrame = Instance.new("Frame")

iconFrame.Size = UDim2.new(0.18, 0, 0.85, 0)

iconFrame.Position = UDim2.new(0.02, 0, 0.5, 0)

iconFrame.AnchorPoint = Vector2.new(0, 0.5)

iconFrame.BackgroundColor3 = Color3.fromRGB(150, 100, 60)

iconFrame.Parent = entryFrame


local iconImage = Instance.new("ImageLabel")

iconImage.Size = UDim2.new(0.8, 0, 0.8, 0)

iconImage.Position = UDim2.new(0.5, 0, 0.5, 0)

iconImage.AnchorPoint = Vector2.new(0.5, 0.5)

iconImage.Image = itemData.image

iconImage.BackgroundTransparency = 1

iconImage.Parent = iconFrame


local nameLabel = Instance.new("TextLabel")
nameLabel.Text = itemData.name

nameLabel.Size = UDim2.new(0.5, 0, 0.3, 0)

nameLabel.Position = UDim2.new(0.22, 0, 0.1, 0)

nameLabel.BackgroundTransparency = 1

nameLabel.Font = Enum.Font.LuckiestGuy

nameLabel.TextColor3 = Color3.new (1, 1, 1)

nameLabel.TextSize = 22

nameLabel.TextXAlignment = Enum.TextXAlignment.Left

nameLabel.Parent = entryFrame


local descLabel = Instance.new("TextLabel")

descLabel.Text = itemData.desc

descLabel.Size = UDim2.new(0.45, 0, 0.4, 0)

descLabel.Position = UDim2.new(0.22, 0, 0.45, 0)

descLabel.BackgroundTransparency = 1

descLabel.Font = Enum.Font.SourceSansItalic
 
 descLabel.TextColor3 = Color3.new (0.9, 0.9, 0.9)
 
 descLabel.TextSize = 14
 
 descLabel.TextXAlignment = Enum.TextXAlignment.Left
 
 descLabel.TextYAlignment = Enum.TextYAlignment.Top
 
 descLabel.TextWrapped = true
 
 descLabel.Parent = entryFrame
 
 
 local priceLabel = Instance.new("TextLabel")
 
 priceLabel.Text ="$" .. itemData.price
 
 priceLabel.Size = UDim2.new(0.2, 0, 0.3, 0)
 
 priceLabel.Position = UDim2.new (0.75, 0, 0.15, 0)
 
 priceLabel.BackgroundTransparency = 1
 
 priceLabel.Font = Enum.Font.LuckiestGuy
 
 priceLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
 
 priceLabel.TextSize = 28
 
 priceLabel.Parent = entryFrame
 
 
 local rarityLabel = Instance.new("TextLabel")
 
 rarityLabel.Text = itemData.rarity:upper()
 
 rarityLabel.Size = UDim2.new(0.18, 0, 0.18, 0)
 
 rarityLabel.Position = UDim2.new(0.76, 0, 0.75, 0)
 
 rarityLabel.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
 
  rarityLabel.Font = Enum.Font.SourceSansBold
  
  rarityLabel.TextColor3 = Color3.new(1, 1, 1)
  
  rarityLabel.TextSize = 14
  
  rarityLabel.Parent = entryFrame
  
  
  local rCorner = Instance.new("UICorner")
  
  rCorner.CornerRadius = UDim.new(1, 0)
  
  rCorner.Parent = rarityLabel
  
  
  if itemData.rarity == "Raro" then rarityLabel.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
		
  elseif itemData.rarity == "Epico" then rarityLabel.BackgroundColor3 = Color3.fromRGB(180, 0, 255)
		
  elseif itemData.rarity == "Leggendario" then rarityLabel.BackgroundColor3 = Color3.fromRGB(255, 150, 0) end
  
  
  local buyButton = Instance.new ("TextButton")
  
  buyButton.Text = "ORDINA"
  
  buyButton.Size = UDim2.new (0.2, 0, 0.25, 0)
  
  buyButton.Position = UDim2.new(0.75, 0, 0.45, 0)
  
  buyButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
  
  buyButton.Font = Enum.Font.LuckiestGuy
  
  buyButton.TextColor3 = Color3.new(1, 1, 1)
  
  buyButton.TextSize = 18
  
  buyButton.Parent = entryFrame
  
  local bCorner = Instance.new("UICorner")
  
  bCorner.Parent = buyButton
  
  
  buyButton.MouseButton1Click:Connect(function()
		print("Richiesto acquisto: " .. itemData.name)
		-- invia richiesta al server per acquistare l'oggetto
  end)
  
end

for _, itemData in ipairs (shopItems) do
	
	createShopEntry(itemData)
	
end


OpenShopEvent.OnClientEvent:Connect(function()
	shopGui.Enabled = true
end)
  
  
  
	
	
	



	
	

	
	

