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
