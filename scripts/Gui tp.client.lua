local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")


local screenGui = Instance.new("ScreenGui")


screenGui.Name = "TopMenuGui"

screenGui.ResetOnSpawn = false

screenGui.Parent = playerGui


local topContainer = Instance.new("Frame")

topContainer.Name = "TopButtonContainer"

topContainer.Size = UDim2.new(0.5, 0, 0.1, 0)

topContainer.Position = UDim2.new(0.5, 0, 0, 0)

topContainer.AnchorPoint = Vector2.new(0.5,0)

topContainer.BackgroundTransparency = 1
topContainer.Parent = screenGui


local layout = Instance.new("UIListLayout")

layout.FillDirection = Enum.FillDirection.Horizontal

layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

layout.VerticalAlignment = Enum.VerticalAlignment.Center

layout.Padding = UDim.new(0, 15)

layout.Parent =topContainer


local function createTopButton(name, text, color)
	local button = Instance.new("TextButton")

button.Name  = name

button.Text =text:upper()

button.Size = UDim2.new(0.25, 0, 0.7, 0)

button.BackgroundColor3 = color

button.Font = Enum.Font.LuckiestGuy

button.TextColor3 = Color3.new(1, 1, 1)

button.TextSize = 24

button.BorderSizePixel = 0

button.Parent = topContainer


local uiStroke = Instance.new("UIStroke")
uiStroke.Thickness = 3
uiStroke.Color = Color3.new(0, 0, 0)
uiStroke.Parent = button


local uiCorner  = Instance.new("UICorner")

uiCorner.CornerRadius = UDim.new(0, 6)

uiCorner.Parent = button

return button
end

local glidingBtn = createTopButton("Gliding", "Gliding", Color3.fromRGB(0, 170, 255))
	
local shopBtn = createTopButton("Shop", "Shop", Color3.fromRGB(135, 90, 60))

local hobbyBtn = createTopButton("Hobby", "Hobby", Color3.fromRGB(255, 0, 0))


shopBtn.MouseButton1Click:Connect(function()
	print("Apertura Shop...")
end)

