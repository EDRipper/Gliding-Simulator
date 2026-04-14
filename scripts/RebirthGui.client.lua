local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForcChild("PlayerGui")
local rebirthEvent = ReplicatedStorage:WaitForChild("RebirthEvent")
local ConfigRebirth = require(ReplicatedStorage:WaitForChild("ConfigRebirth"))

local leaderstats = player:WaitForChild("leaderstats")
local coins = leaderstats:WaitForChild("Coins")
local rebirths = player:WaitForChild("Rebirths")

local leaderstats = player:WaitForChild("leaderstats")
local coins = leaderstats:WaitForChild("Coins")
local rebirths = player:WaitForChild("Rebirths")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RebirthGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local rebirthButton = Instance.new("TextButton")
rebirthButton.Name = "RebirthButton"
rebirthButton.Size = UDim2.new(0, 200, 0, 55)
rebirthButton.Position = UDim2.new(0.5, 0, 1, -75)
rebirthButton.AnchorPoint = Vector2.new(0.5, 1)
rebirthButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
rebirthButton.Font = Enum.Font.LuckiestGuy
rebirthButton.TextColor3 = Color3.new(1, 1, 1)
rebirthButton.TextSize = 22
rebirthButton.Text = "REBIRTH"
rebirthButton.Parent = screenGui
Instance.new("UICorner", rebirthButton).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", rebirthButton)
stroke.Color = Color3.new(0, 0, 0)
stroke.Thickness = 2

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(0, 300, 0, 20)
infoLabel.Position = UDim2.new(0.5, 0, 1, -48)
infoLabel.AnchorPoint = Vector2.new(0.5, 1)
infoLabel.BackgroundTransparency = 1
infoLabel.Font = Enum.Font.GothamBold
infoLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
infoLabel.TextSize = 12
infoLabel.Text = ""
infoLabel.Parent = screenGui

local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.new(0, 0, 0)
overlay.BackgroundTransparency = 0.5
overlay.Visible = false
overlay.ZIndex = 5
overlay.Parent = screenGui

local confirmGui = Instance.new("Frame")
confirmGui.Name = "ConfirmFrame"
confirmGui.Size = UDim2.new(0, 400, 0, 320)
confirmGui.Position = UDim2.new(0.5, 0, 0.5, 0)
confirmGui.AnchorPoint = Vector2.new(0.5, 0.5)
confirmGui.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
confirmGui.Visible = false
confirmGui.ZIndex = 6
confirmGui.Parent = screenGui
Instance.new("UICorner", confirmGui).CornerRadius = UDim.new(0, 14)
local confirmStroke = Instance.new("UIStroke", confirmGui)
confirmStroke.Color = Color3.fromRGB(255, 50, 50)
confirmStroke.Thickness = 2

local confirmTitle = Instance.new("TextLabel")
confirmTitle.Size = UDim2.new(1, 0, 0, 55)
confirmTitle.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
confirmTitle.Font = Enum.Font.LuckiestGuy
confirmTitle.TextColor3 = Color3.new(1, 1, 1)
confirmTitle.TextSize = 22
confirmTitle.Text = " CONFERMA REBIRTH"
confirmTitle.ZIndex = 7
confirmTitle.Parent = confirmGui
local titleCorner = Instance.new("UICorner", confirmTitle)
titleCorner.CornerRadius = UDim.new(0, 14)

local rebirthNumLabel = Instance.new("TextLabel")
rebirthNumLabel.Size = UDim2.new(1, 0, 0, 35)
rebirthNumLabel.Position = UDim2.new(0, 0, 0, 60)
rebirthNumLabel.BackgroundTransparency = 1
rebirthNumLabel.Font = Enum.Font.LuckiestGuy
rebirthNumLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
rebirthNumLabel.TextSize = 20
rebirthNumLabel.Text = ""
rebirthNumLabel.ZIndex = 7
rebirthNumLabel.Parent = confirmGui

local confirmFrame = Instance.new("Frame")
costoFrame.Size = UDim2.new(0.9, 0, 0, 40)
costoFrame.Position = UDim2.new(0.05, 0, 0, 100)
costoFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
costoFrame.ZIndex = 7
costoFrame.Parent = confirmGui
Instance.new("UICorner", costoFrame).CornerRadius = UDim.new(0, 8)

local coinIcon = Instance.new("ImageLabel")
coinsIcon.Size = UDim2.new(0, 30, 0, 30)
coinsIcon.Position = UDim2..new(0, 5, 0.5, 0)
coinsIcon.AnchorPoint = Vector2.new(0, 0.5)
coinsIcon.BackgroundTransparency = 1
coinsIcon.Image = "rbxassetid://117969822420359"
coinsIcon.ZIndex = 8
coinsIcon.Parent = costoFrame

local costoLabel = Instance.new("TextLabel")
costoLabel.Size =UDim2.new(1, -40, 1, 0)
costoLabel.Position = UDim2.new(0, 40, 0, 0)
costoLabel.BackgroundTransparency = 1
costoLabel.Font = Enum.Font.GothamBold
costoLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
costoLabel.TextSize = 15
costoLabel.TextXAlignment = Enum.TextXAlignment.Left
costoLabel.Text = ""
costoLabel.ZIndex = 8
costoLabel.Parent = costoFrame

local multCoinsFrame = Instance.new("Frame")
multCoinsFrame.Size = UDim2.new(0.9, 0, 0, 40)
multCoinsFrame.Position = UDim2.new(0.05, 0, 0, 148)
multCoinsFrame.BackgroundColor3 = Color3.fromRGB(0.05, 0, 0, 148)
multCoinsFrame.ZIndex = 7
multCoinsFrame.Parent = confirmGui
Instance.new("UICorner", multCoinsFrame).CornerRadius = UDim.new(0, 8)

local coinIcon2 = Instance.new("ImageLabel")
coinsIcon2.Size = UDim2.new(0, 30, 0, 30)
coinsIcon2.Position = UDim2.new(0, 5, 0.5, 0)
coinsIcon2.AnchorPoint = Vector2.new(0, 0.5)
coinsIcon2.BackgroundTransparency = 1
coinsIcon.ZIndex = 8
coinsIcon2.Parent = multCoinsFrame

local multCoinsLabel = Instance.new("TextLabel")
multCoinsLabel.Size = UDim2.new(1, -40, 1, 0)
multCoinsLabel.Position = UDim2.new(0, 40, 0, 0)
multCoinsLabel.BackgroundTransparency = 1
multCoinsLabel.Font = Enum.Font.GothamBold
multCoinsLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
multCoinsLabel.TextSize = 15
multCoinsLabel.TextXAlignment = Enum.TextXAlignment.Left
multCoinsLabel.Text = ""
multCoinsLabel.ZIndex = 8
multCoinsLabel.Parent = multCoinsFrame

local multDiamFrame = Instance("Frame")
multDiamFrame.Size = UDim2.new(0.9, 0, 0, 40)
multDiamFrame.Position = UDim2.new(0.05, 0, 0, 196)
multDiamFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
multDiamFrame.ZIndex = 7
multDiamFrame.Parent = confirmGui
Instance.new("UICorner", multDiamFrame).CornerRadius = UDim.new(0, 8)

local diamIcon = Instance.new("ImageLabel")
diamIcon.Size = UDim2.new(0, 30, 0, 30)
diamIcon.Position = UDim2.new(0, 5, 0.5, 0)
diamIcon.AnchorPoint = Vector2.new(0, 0.5)
diamIcon.BackgroundTransparency = 1
diamIcon.Image = "rbxasseid://134359558204341"
diamIcon.ZIndex = 8
diamIcon.Parent = multDiamFrame

local multDiamLabel = Instance.new("TextLabel")