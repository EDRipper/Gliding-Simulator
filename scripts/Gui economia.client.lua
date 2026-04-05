local player = game.Players.LocalPlayer
local coinsValue = player:WaitForChild("leaderstats"):WaitForChild("Coins")
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "EconomyGui"
screenGui.Parent = player:WaitForChild("PlayerGui")
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 160, 0, 45)
frame.AnchorPoint = Vector2.new(1, 0.5)
frame.Position = UDim2.new(1, -10, 0.5, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.3
frame.Parent = screenGui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,10)
local icon = Instance.new("ImageLabel")
icon.Size= UDim2.new(0.25, 0, 0.8, 0)
icon.Position = UDim2.new(0.05, 0, 0.1, 0)
icon.BackgroundTransparency = 1
icon.Image ="rbxassetid://6811754064"
icon.Parent = frame
local label = Instance.new("TextLabel")
label.Size = UDim2.new(0.65, 0, 1, 0)
label.Position = UDim2.new(0.35, 0, 0, 0)
label.BackgroundTransparency = 1
label.Font = Enum.Font.GothamBold
label.TextColor3 = Color3.fromRGB(255, 215, 0)
label.TextSize = 18
label.TextXAlignment = Enum.TextXAlignment.Left
label.Text = tostring(coinsValue.Value)
label.Parent = frame
coinsValue.Changed:Connect(function(newVal)
	label.Text = tostring(newVal)
	frame:TweenSize(UDim2.new(0, 185, 0, 55), "Out", "Quad", 0.1, true)
	task.delay(0.1, function()
		frame:TweenSize(UDim2.new(0, 160, 0, 45), "Out", "Quad", 0.1, true)
	end)
end)