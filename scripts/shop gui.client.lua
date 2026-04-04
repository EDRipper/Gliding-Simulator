local ReplicatedStorage = game:GetService("ReplicatedStorage")

local OpenShopEvent =ReplicatedStorage:WaitForChild("OpenShopEvent")

local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")


local shopGui = Instance.new("ScreenGui")

shopGui.Name ="ShopGui"

shopGui.ResetOnSpawn = false

shopGui.Enabled = false

shopGui.Parent = playerGui


local mainFrame  = Instance.new("Frame")

mainFrame.Name = "MainFrame"

mainFrame.Size  = UDim2.new(0.6, 0, 0.7, 0)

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

closeButton.Size = UDim2.new(0.008, 0, 0.08, 0)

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

listFrame.CanvasSize = UDim2.new(0, 0, 2, 0)

listFrame.Parent = mainFrame


local shopItems = {
	
	{
		name = "Paper Plane"
		price = 0,
		rarity = "Comune"
		desc = "Leggero ma difficile da controllare nelle correnti forti"
		image = "rbxassetid://0"
	},
	{
		name = "Sky-Runner",
		price = 150,
		rarity = "Comune"
		desc = "Un classico deltaplano sportivo. Ottimo bilanciamento tra velocità e stabilità.",
		
	}

}
	
	



	
	

	
	

