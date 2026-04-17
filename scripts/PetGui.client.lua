local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PetSystemGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local petButton = Instance.new("TextButton")
petButton.Name = "PetButton"
petButton.Size = UDim2.new(0, 45, 0, 45)
petButton.AnchorPoint = Vector2.new(1, 0.5)
petButton.Position = UDim2.new(1, -10, 0.50, 0)
petButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
petButton.Text = ""
petButton.Parent = screenGui
Instance.new("UICorner", petButton).CornerRadius = UDim.new(0, 10)

local petBtnIcon = Instance.new("ImageLabel")
petBtnIcon.Size = UDim2.new(0.85, 0, 0.85, 0)
petBtnIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
petBtnIcon.AnchorPoint = Vector2.new(0.5, 0.5)
petBtnIcon.BackgroundTransparency = 1
petBtnIcon.Image = "rbxassetid://108083637881220"
petBtnIcon.ScaleType = Enum.ScaleType.Fit
petBtnIcon.Parent = petButton

local petGui = Instance.new("ScreenGui")
petGui.Name = "PetGui"
petGui.ResetOnSpawn = false
petGui.Enabled = false
petGui.Parent = playerGui

local petMain = Instance.new("Frame")
petMain.Name = "PetMain"
petMain.Size = UDim2.new(0, 500, 0, 400)
petMain.Position = UDim2.new(0.5, 0, 0.5, 0)
petMain.AnchorPoint = Vector2.new(0.5, 0.5)
petMain.BackgroundColor3 = Color3.fromRGB(30, 50, 30)
petMain.Parent = petGui
Instance.new("UICorner", petMain).CornerRadius = UDim.new(0, 14)
local petStroke = Instance.new("UIStroke", petMain)
petStroke.Color = Color3.fromRGB(50, 150, 50)
petStroke.Thickness = 2

local petTitle = Instance.new("TextLabel")
petTitle.Size = UDim2.new(1, 0, 0, 50)
petTitle.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
petTitle.Font = Enum.Font.LuckiestGuy
petTitle.TextColor3 = Color3.new(1, 1, 1)
petTitle.TextSize = 22
petTitle.Text = "I TUOI PET"
petTitle.Parent = petMain
Instance.new("UICorner", petTitle).CornerRadius = UDim.new(0, 14)

local petClose = Instance.new("TextButton")
petClose.Text = "X"
petClose.Size = UDim2.new(0, 35, 0, 35)
petClose.Position = UDim2.new(0.97, 0, 0.5, 0)
petClose.AnchorPoint = Vector2.new(1, 0.5)
petClose.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
petClose.Font = Enum.Font.LuckiestGuy
petClose.TextColor3 = Color3.new(1, 1, 1)
petClose.Parent = petTitle
Instance.new("UICorner", petClose).CornerRadius = UDim.new(0, 8)

local petScroll = Instance.new("ScrollingFrame")
petScroll.Size = UDim2.new(0.95, 0, 0.82, 0)
petScroll.Position = UDim2.new(0.5, 0, 0.55, 0)
petScroll.AnchorPoint = Vector2.new(0.5, 0.5)
petScroll.BackgroundTransparency = 1
petScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
petScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
petScroll.ScrollBarThickness = 6
petScroll.Parent = petMain

local petGrid = Instance.new("UIGridLayout")
petGrid.CellSize = UDim2.new(0, 55, 0, 55)
petGrid.CellPadding = UDim2.new(0, 5, 0, 5)
petGrid.FillDirection = Enum.FillDirection.Horizontal
petGrid.HorizontalAlignment = Enum.HorizontalAlignment.Left
petGrid.SortOrder = Enum.SortOrder.LayoutOrder
petGrid.Parent = petScroll

local noPetLabel = Instance.new("TextLabel")
noPetLabel.Size = UDim2.new(1, 0, 0, 50)
noPetLabel.BackgroundTransparency = 1
noPetLabel.Font = Enum.Font.GothamBold
noPetLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
noPetLabel.TextSize = 16
noPetLabel.Text = "Non hai ancora nessun pet!"
noPetLabel.Parent = petMain
noPetLabel.Position = UDim2.new(0, 0, 0.5, 0)
noPetLabel.AnchorPoint = Vector2.new(0, 0.5)

local sellConfirm = Instance.new("Frame")
sellConfirm.Size = UDim2.new(0, 280, 0, 140)
sellConfirm.Position = UDim2.new(0.5, 0, 0.5, 0)
sellConfirm.AnchorPoint = Vector2.new(0.5, 0.5)
sellConfirm.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
sellConfirm.Visible = false
sellConfirm.ZIndex = 10
sellConfirm.Parent = petGui
Instance.new("UICorner", sellConfirm).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", sellConfirm).Color = Color3.fromRGB(255, 100, 100)

local sellText = Instance.new("TextLabel")
sellText.Size = UDim2.new(0.9, 0, 0, 50)
sellText.Position = UDim2.new(0.05, 0, 0, 15)
sellText.BackgroundTransparency = 1
sellText.Font = Enum.Font.GothamBold
sellText.TextColor3 = Color3.new(1, 1, 1)
sellText.TextSize = 14
sellText.TextWrapped = true
sellText.Text = "Sei sicuro di voler vendere questo pet?"
sellText.ZIndex = 11
sellText.Parent = sellConfirm

local sellYes = Instance.new("TextButton")
sellYes.Size = UDim2.new(0.42, 0, 0, 35)
sellYes.Position = UDim2.new(0.04, 0, 1, -45)
sellYes.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
sellYes.Font = Enum.Font.LuckiestGuy
sellYes.TextColor3 =  Color3.new(1, 1, 1)
sellYes.TextSize = 14
sellYes.Text = "Vendi"
sellYes.ZIndex = 11
sellYes.Parent = sellConfirm
Instance.new("UICorner", sellYes).CornerRadius = UDim.new(0, 8)

local sellNo = Instance.new("TextButton")
sellNo.Size = UDim2.new(0.42, 0, 0, 35)
sellNo.Position = UDim2.new(0.54, 0, 1, -45)
sellNo.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
sellNo.Font = Enum.Font.LuckiestGuy
sellNo.TextColor3 = Color3.new(1, 1, 1)
sellNo.TextSize = 14
sellNo.Text = "Annulla"
sellNo.ZIndex = 11
sellNo.Parent = sellConfirm
Instance.new("UICorner", sellNo).CornerRadius = UDim.new(0, 8)

petButton.MouseButton1Click:Connect(function()
	petGui.Enabled = not petGui.Enabled
end)

petClose.MouseButton1Click:Connect(function()
	petGui.Enabled = false
end)

sellNo.MouseButton1Click:Connect(function()
	sellConfirm.Visible = false
end)