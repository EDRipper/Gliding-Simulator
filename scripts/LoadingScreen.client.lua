local Players = game:GetService("Players")
local ContentProvider = game:GetService("ContentProvider")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
repeat task.wait() until playerGui

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LoadingScreen"
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 100
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local blur = Instance.new("BlurEffect")
blur.Size = 15
blur.Parent = Lighting
local targetCFrame = CFrame.lookAt(
	Vector3.new(-293.105, 196.535, -36.25),
	Vector3.new(-393.105, 130.535, -36.25)
)

task.spawn(function()
	local camera = nil
	repeat
		camera = workspace.CurrentCamera
		task.wait()
	until camera
	while screenGui.Parent do
		camera.CameraType = Enum.CameraType.Scriptable
		camera.CFrame = targetCFrame
		task.wait()
	end
end)

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bg.BackgroundTransparency = 0.5
bg.Parent = screenGui

bg.ZIndex = 100
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 80)
titleLabel.Position = UDim2.new(0, 0, 0.2, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.LuckiestGuy
titleLabel.TextColor3 = Color3.fromRGB(0, 200, 255)
titleLabel.TextSize = 50
titleLabel.Text = "GLIDING SIMULATOR"
titleLabel.TextStrokeTransparency = 0
titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
titleLabel.ZIndex = 101
titleLabel.Parent = bg

local subtitleLabel = Instance.new("TextLabel")
subtitleLabel.Size = UDim2.new(1, 0, 0, 30)
subtitleLabel.Position = UDim2.new(0, 0, 0.3, 0)
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.Font = Enum.Font.GothamBold
subtitleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
subtitleLabel.TextSize = 16
subtitleLabel.Text = "Caricamento in corso..."
subtitleLabel.TextStrokeTransparency = 0
subtitleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
subtitleLabel.ZIndex = 101
subtitleLabel.Parent = bg

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0.5, 0, 0, 30)
barBg.Position = UDim2.new(0.25, 0, 0.45, 0)
barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
barBg.ZIndex = 101
barBg.Parent = bg
Instance.new("UICorner", barBg).CornerRadius = UDim.new(0, 10)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
barFill.ZIndex = 102
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(0, 10)

local countLabel = Instance.new("TextLabel")
countLabel.Size = UDim2.new(1, 0, 0, 25)
countLabel.Position = UDim2.new(0, 0, 0.5, 5)
countLabel.BackgroundTransparency = 1
countLabel.Font = Enum.Font.GothamBold
countLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
countLabel.TextSize = 14
countLabel.Text = "0 / 0"
countLabel.TextStrokeTransparency = 0
countLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
countLabel.ZIndex = 101
countLabel.Parent = bg

local skipBtn = Instance.new("TextButton")
skipBtn.Size = UDim2.new(0, 150, 0, 40)
skipBtn.Position = UDim2.new(0.5, 0, 0.6, 0)
skipBtn.AnchorPoint = Vector2.new(0.5, 0)
skipBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
skipBtn.Font = Enum.Font.LuckiestGuy
skipBtn.TextSize = 18
skipBtn.TextColor3 = Color3.new(1, 1, 1)
skipBtn.Text = "SKIP"
skipBtn.ZIndex = 101
skipBtn.Parent = bg
Instance.new("UICorner", skipBtn).CornerRadius = UDim.new(0, 8)

local playBtn = Instance.new("TextButton")
playBtn.Size = UDim2.new(0, 200, 0, 55)
playBtn.Position = UDim2.new(0.5, 0, 0.55, 0)
playBtn.AnchorPoint = Vector2.new(0.5, 0)
playBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
playBtn.Font = Enum.Font.LuckiestGuy
playBtn.TextColor3 =  Color3.new(1, 1, 1)
playBtn.TextSize = 28
playBtn.Text = "GIOCA!"
playBtn.Visible = false
playBtn.ZIndex = 101
playBtn.TextStrokeTransparency = 0
playBtn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
playBtn.Parent = bg
Instance.new("UICorner", playBtn).CornerRadius = UDim.new(0, 10)

local skipped = false
local loaded = false

local function mostraGioca()
	skipBtn.Visible = false
	barBg.Visible = false
	countLabel.Visible = false
	subtitleLabel.Text = "Tutto caricato!"
	subtitleLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
	subtitleLabel.TextSize = 20
	playBtn.Visible = true
end

local function chiudiLoading()
	TweenService:Create(bg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
	for _, child in pairs(bg:GetChildren()) do
		if child:IsA("GuiObject") then
			pcall(function()
				TweenService:Create(child, TweenInfo.new(0.5), {
					BackgroundTransparency = 1,
					TextTransparency = 1,
					ImageTransparency = 1,
				}):Play()
			end)
		end
	end
	task.wait(0.5)
	workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
	blur:Destroy()
	screenGui:Destroy()
	game:GetService("ReplicatedStorage"):WaitForChild("PlayerReady"):FireServer()
end

skipBtn.MouseButton1Click:Connect(function()
	skipped = true
	mostraGioca()
end)

playBtn.MouseButton1Click:Connect(function()
	chiudiLoading()
end)

task.spawn(function()
	local assets = game:GetDescendants()
	local total = #assets
	local count = 0
	
	for i, asset in ipairs(assets) do
		if skipped then break end
		if asset:IsA("Decal") or asset:IsA("Texture") or asset:IsA("Sound") or asset:IsA("Animation") then
			pcall(function()
				ContentProvider:PreloadAsync({asset})
			end)
		end
		count = i
		local progress = count / total
		barFill.Size = UDim2.new(progress, 0, 1, 0)
		countLabel.Text = count .. " / " .. total 
		if i % 10 == 0 then
			task.wait()
		end
	end
	loaded = true
	if not skipped then
		mostraGioca()
	end
end)