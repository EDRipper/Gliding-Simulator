local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local rebirthEvent = ReplicatedStorage:WaitForChild("RebirthEvent")
local openRebirthShop = ReplicatedStorage:WaitForChild("OpenRebirthShop")
local ConfigRebirth = require(ReplicatedStorage:WaitForChild("ConfigRebirth"))

local leaderstats = player:WaitForChild("leaderstats")
local coins = leaderstats:WaitForChild("Coins")
local rebirths = player:WaitForChild("Rebirths")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RebirthGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local shopFrame = Instance.new("Frame")
shopFrame.Size = UDim2.new(0, 420, 0, 400)
shopFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
shopFrame.AnchorPoint = Vector2.new(0.5, 0.5)
shopFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
shopFrame.Visible = false
shopFrame.Parent = screenGui
Instance.new("UICorner", shopFrame).CornerRadius = UDim.new(0, 14)
local shopStroke = Instance.new("UIStroke", shopFrame)
shopStroke.Color = Color3.fromRGB(255, 50, 50)
shopStroke.Thickness = 2


local shopTitle = Instance.new("TextLabel")
shopTitle.Size = UDim2.new(1, 0, 0, 55)
shopTitle.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
shopTitle.Font = Enum.Font.LuckiestGuy
shopTitle.TextColor3 = Color3.new(1, 1, 1)
shopTitle.TextSize = 24
shopTitle.Text = "REBIRTH SHOP"
shopTitle.Parent = shopFrame
Instance.new("UICorner", shopTitle).CornerRadius = UDim.new(0, 14)

local closeButton = Instance.new("TextButton")
closeButton.Text = "X"
closeButton.Size = UDim2.new(0, 35, 0, 35)
closeButton.Position = UDim2.new(0.97, 0, 0.5, 0)
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeButton.Font = Enum.Font.LuckiestGuy
closeButton.TextSize = 18
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Parent = shopTitle
Instance.new("UICorner", closeButton).CornerRadius = UDim.new(0, 8)

local rebirthNumLabel = Instance.new("TextLabel")
rebirthNumLabel.Size = UDim2.new(1, 0, 0, 35)
rebirthNumLabel.Position = UDim2.new(0, 0, 0, 60)
rebirthNumLabel.BackgroundTransparency = 1
rebirthNumLabel.Font = Enum.Font.LuckiestGuy
rebirthNumLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
rebirthNumLabel.TextSize = 20
rebirthNumLabel.Text = ""
rebirthNumLabel.Parent = shopFrame

local costoFrame = Instance.new("Frame")
costoFrame.Size = UDim2.new(0.9, 0, 0, 40)
costoFrame.Position = UDim2.new(0.05, 0, 0, 105)
costoFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
costoFrame.Parent = shopFrame
Instance.new("UICorner", costoFrame).CornerRadius = UDim.new(0, 8)

local coinIcon = Instance.new("ImageLabel")
coinIcon.Size = UDim2.new(0, 30, 0, 30)
coinIcon.Position = UDim2.new(0, 5, 0.5, 0)
coinIcon.AnchorPoint = Vector2.new(0, 0.5)
coinIcon.BackgroundTransparency = 1
coinIcon.Image = "rbxassetid://117969822420359"
coinIcon.ScaleType = Enum.ScaleType.Fit
coinIcon.Parent = costoFrame

local costoLabel = Instance.new("TextLabel")
costoLabel.Size = UDim2.new(1, -40, 1, 0)
costoLabel.Position = UDim2.new(0, 40, 0, 0)
costoLabel.BackgroundTransparency = 1
costoLabel.Font = Enum.Font.GothamBold
costoLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
costoLabel.TextSize = 15
costoLabel.TextXAlignment = Enum.TextXAlignment.Left
costoLabel.Text = ""
costoLabel.Parent = costoFrame

local multCoinsFrame = Instance.new("Frame")
multCoinsFrame.Size = UDim2.new(0.9, 0, 0, 40)
multCoinsFrame.Position = UDim2.new(0.05, 0, 0, 155)
multCoinsFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
multCoinsFrame.Parent = shopFrame
Instance.new("UICorner", multCoinsFrame).CornerRadius = UDim.new(0, 8)

local coinIcon2 = Instance.new("ImageLabel")
coinIcon2.Size = UDim2.new(0, 30, 0, 30)
coinIcon2.Position = UDim2.new(0, 5, 0.5, 0)
coinIcon2.AnchorPoint = Vector2.new(0, 0.5)
coinIcon2.BackgroundTransparency = 1
coinIcon2.Image = "rbxassetid://117969822420359"
coinIcon2.ScaleType = Enum.ScaleType.Fit
coinIcon2.Parent = multCoinsFrame

local multCoinsLabel = Instance.new("TextLabel")
multCoinsLabel.Size = UDim2.new(1, -40, 1, 0)
multCoinsLabel.Position = UDim2.new(0, 40, 0, 0)
multCoinsLabel.BackgroundTransparency = 1
multCoinsLabel.Font = Enum.Font.GothamBold
multCoinsLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
multCoinsLabel.TextSize = 15
multCoinsLabel.TextXAlignment = Enum.TextXAlignment.Left
multCoinsLabel.Text = ""
multCoinsLabel.Parent = multCoinsFrame

local multDiamFrame = Instance.new("Frame")
multDiamFrame.Size = UDim2.new(0.9, 0, 0, 40)
multDiamFrame.Position = UDim2.new(0.05, 0, 0, 205)
multDiamFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
multDiamFrame.Parent = shopFrame
Instance.new("UICorner", multDiamFrame).CornerRadius = UDim.new(0, 8)

local diamIcon = Instance.new("ImageLabel")
diamIcon.Size = UDim2.new(0, 30, 0, 30)
diamIcon.Position = UDim2.new(0, 5, 0.5, 0)
diamIcon.AnchorPoint = Vector2.new(0, 0.5)
diamIcon.BackgroundTransparency = 1
diamIcon.Image = "rbxassetid://134359558204341"
diamIcon.ScaleType = Enum.ScaleType.Fit
diamIcon.Parent = multDiamFrame

local multDiamLabel = Instance.new("TextLabel")
multDiamLabel.Size = UDim2.new(1, -40, 1, 0)
multDiamLabel.Position = UDim2.new(0, 40, 0, 0)
multDiamLabel.BackgroundTransparency = 1
multDiamLabel.Font = Enum.Font.GothamBold
multDiamLabel.TextColor3 = Color3.fromRGB(0, 240, 255)
multDiamLabel.TextSize = 15
multDiamLabel.TextXAlignment = Enum.TextXAlignment.Left
multDiamLabel.Text = ""
multDiamLabel.Parent = multDiamFrame

local warningLabel = Instance.new("TextLabel")
warningLabel.Size = UDim2.new(0.9, 0, 0, 30)
warningLabel.Position = UDim2.new(0.05, 0, 0, 255)
warningLabel.BackgroundTransparency = 1
warningLabel.Font = Enum.Font.GothamBold
warningLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
warningLabel.TextSize = 12
warningLabel.Text = "ATTENZIONE! Perderai tutti i Coins, Diamanti e Glider!"
warningLabel.Parent = shopFrame

local rebirthButton = Instance.new("TextButton")
rebirthButton.Size = UDim2.new(0.9, 0, 0, 45)
rebirthButton.Position = UDim2.new(0.05, 0, 0, 295)
rebirthButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
rebirthButton.Font = Enum.Font.LuckiestGuy
rebirthButton.TextColor3 = Color3.new(1, 1, 1)
rebirthButton.TextSize = 20
rebirthButton.Text = "REBIRTH"
rebirthButton.Parent = shopFrame
Instance.new("UICorner", rebirthButton).CornerRadius = UDim.new(0, 10)

local confirmGui = Instance.new("Frame")
confirmGui.Size = UDim2.new(0, 300, 0, 150)
confirmGui.Position = UDim2.new(0.5, 0, 0.5, 0)
confirmGui.AnchorPoint = Vector2.new(0.5, 0.5)
confirmGui.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
confirmGui.Visible = false
confirmGui.ZIndex = 10
confirmGui.Parent = screenGui
Instance.new("UICorner", confirmGui).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", confirmGui).Color = Color3.fromRGB(255, 255, 0)

local confirmText = Instance.new("TextLabel")
confirmText.Size = UDim2.new(0.9, 0, 0, 60)
confirmText.Position = UDim2.new(0.05, 0, 0, 15)
confirmText.BackgroundTransparency = 1
confirmText.Font = Enum.Font.GothamBold
confirmText.TextColor3 = Color3.new(1, 1, 1)
confirmText.TextSize = 16
confirmText.TextWrapped = true
confirmText.Text = "Sei sicuro di voler fare il Rebirth?"
confirmText.ZIndex = 11
confirmText.Parent = confirmGui

local confirmYes = Instance.new("TextButton")
confirmYes.Size = UDim2.new(0.42, 0, 0, 38)
confirmYes.Position = UDim2.new(0.04, 0, 1, -48)
confirmYes.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
confirmYes.Font = Enum.Font.LuckiestGuy
confirmYes.TextColor3 = Color3.new(1, 1, 1)
confirmYes.TextSize = 16
confirmYes.Text = "CONFERMA"
confirmYes.ZIndex = 11
confirmYes.Parent = confirmGui
Instance.new("UICorner", confirmYes).CornerRadius = UDim.new(0, 8)

local confirmNo = Instance.new("TextButton")
confirmNo.Size = UDim2.new(0.42, 0, 0, 38)
confirmNo.Position = UDim2.new(0.54, 0, 1, -48)
confirmNo.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
confirmNo.Font = Enum.Font.LuckiestGuy
confirmNo.TextColor3 = Color3.new(1, 1, 1)
confirmNo.TextSize = 16
confirmNo.Text = "ANNULLA"
confirmNo.ZIndex = 11
confirmNo.Parent = confirmGui
Instance.new("UICorner", confirmNo).CornerRadius = UDim.new(0, 8)

local function aggiornaShop()
	local livello = rebirths.Value
	local prossimoLivello = livello + 1
	local costo = ConfigRebirth.GetCosto(prossimoLivello)
	local moltiplicatoreAttuale = ConfigRebirth.GetMoltiplicatore(livello)
	local moltiplicatoreNuovo = ConfigRebirth.GetMoltiplicatore(prossimoLivello)
	rebirthNumLabel.Text = "Rebirth attuale: " .. livello .. " | Prossimo: " .. prossimoLivello
	costoLabel.Text = "Costo: " .. costo .. " Coins"
	multCoinsLabel.Text = "Coins: " .. moltiplicatoreAttuale .. "x →" .. moltiplicatoreNuovo .. "x"
	multDiamLabel.Text = "Diamanti: " .. moltiplicatoreAttuale .. "x →" .. moltiplicatoreNuovo .. "x"
	if coins.Value >= costo then
		rebirthButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
	else
		rebirthButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	end
	rebirthButton.Text = "REBIRTH (" .. costo .. " C)"
end

closeButton.MouseButton1Click:Connect(function()
	shopFrame.Visible = false
end)

rebirthButton.MouseButton1Click:Connect(function()
	local costo = ConfigRebirth.GetCosto(rebirths.Value + 1)
	if coins.Value < costo then return end
	confirmGui.Visible = true
end)

confirmYes.MouseButton1Click:Connect(function()
	confirmGui.Visible = false
	shopFrame.Visible = false
	rebirthEvent:FireServer()
end)

confirmNo.MouseButton1Click:Connect(function()
	confirmGui.Visible = false
end)

openRebirthShop.OnClientEvent:Connect(function()
	aggiornaShop()
	shopFrame.Visible = true
end)

coins.Changed:Connect(function()
	if shopFrame.Visible then
		aggiornaShop()
	end
end)

rebirths.Changed:Connect(function()
	if shopFrame.Visible then
		aggiornaShop()
	end
end)