local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")


task.wait(8)

local guis = {
	{name = "Coins", guiName = "CoinShopGui", frameName = "MainFrame", color = Color3.fromRGB(255, 215, 0), image = "rbxassetid://117969822420359"},
	{name = "Diamanti", guiName = "DiamondShopGui", frameName = "MainFrame", color = Color3.fromRGB(0, 240, 255), image = "rbxassetid://134359558204341"},
	{name = "Pet", guiName = "PetGui", frameName = "PetMain", color = Color3.fromRGB(50, 200, 50), image = "rbxassetid://102390095114221"},
}

local function createNavBar(parentGui)
	local existing = parentGui:FindFirstChild("NavBar")
	if existing then return end
	
	local navBar = Instance.new("Frame")
	navBar.Name = "NavBar"
	navBar.Size = UDim2.new(0, 60, 0, (#guis * 60) + 15)
	navBar.Position = UDim2.new(0, -65, 0, 0)
	navBar.AnchorPoint = Vector2.new(0, 0)
	navBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	navBar.BackgroundTransparency = 0
	navBar.Parent = parentGui
	Instance.new("UICorner", navBar).CornerRadius = UDim.new(0, 8)
	
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Vertical
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.Padding = UDim.new(0, 5)
	layout.Parent = navBar
	
	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, 5)
	padding.PaddingRight = UDim.new(0, 5)
	padding.Parent = navBar
	
	for _, info in ipairs(guis) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0, 50, 0, 50)
		btn.BackgroundColor3 = info.color
		btn.BackgroundTransparency = 0.5
		btn.Text = ""
		btn.Parent = navBar
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		
		local icon = Instance.new("ImageLabel")
		icon.Size = UDim2.new(0.75, 0, 0.75, 0)
		icon.Position = UDim2.new(0.5, 0, 0.5, 0)
		icon.AnchorPoint = Vector2.new(0.5, 0.5)
		icon.BackgroundTransparency = 1
		icon.Image = info.image
		icon.ScaleType = Enum.ScaleType.Fit
		icon.Parent = btn
		
		btn.MouseButton1Click:Connect(function()
			for _, g in ipairs(guis) do
				local gui = playerGui:FindFirstChild(g.guiName)
				if gui then
					gui.Enabled = false
				end
			end
			local targetGui = playerGui:FindFirstChild(info.guiName)
			if targetGui then
				targetGui.Enabled = true
			end
		end)
	end
end

for _, info in ipairs(guis) do
	task.spawn(function()
		while true do
			local targetGui = playerGui:FindFirstChild(info.guiName)
			if targetGui then
				local wasEnabled = targetGui.Enabled
				targetGui.Enabled = true
				local targetFrame = targetGui:FindFirstChild(info.frameName)
				if targetFrame and not targetFrame:FindFirstChild("NavBar") then
					createNavBar(targetFrame)
				end
				targetGui.Enabled = wasEnabled
			end
			task.wait(1)
		end
	end)
end