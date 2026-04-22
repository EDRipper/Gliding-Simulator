local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local guiNames = {
	"CoinShopGui",
	"DiamondShopGui",
	"PetGui",
	"ShopGui",
}

local function chiudeTutteTrannne(tranne)
	for _, name in ipairs(guiNames) do
		if name ~= tranne then
			local gui = playerGui:FindFirstChild(name)
			if gui and gui:IsA("ScreenGui") then
				gui.Enabled = false
			end
		end
	end
end

task.wait(5)

for _, name in ipairs(guiNames) do
	task.spawn(function()
		while true do
			local gui = playerGui:FindFirstChild(name)
			if gui and gui:IsA("ScreenGui") then
				gui:GetPropertyChangedSignal("Enabled"):Connect(function()
					if gui.Enabled then
						chiudeTutteTrannne(name)
					end
				end)
				break
			end
			task.wait(1)
		end
	end)
end

player.CharacterAdded:Connect(function(char)
	local hum = char:WaitForChild("Humanoid")
	hum.Died:Connect(function()
		for _, name in ipairs(guiNames) do
			local gui = playerGui:FindFirstChild(name)
			if gui and gui:IsA("ScreenGui") then
				gui.Enabled = false
			end
		end
	end)
end)

local guiIcons = {
	{name = "CoinShopGui", color = Color3.fromRGB(255, 215, 0), image = "rbxassetid://117969822420359"},
	{name = "DiamondShopGui", color = Color3.fromRGB(0, 240, 255), image = "rbxassetid://134359558204341"},
	{name = "PetGui", color = Color3.fromRGB(50, 200, 50), image = "rbxassetid://102390095114221"},
}

for _, guiInfo in ipairs(guiIcons) do
	task.spawn(function()
		while true do
			local gui = playerGui:FindFirstChild(guiInfo.name)
			if gui and gui:IsA("ScreenGui") then
				for _, child in pairs(gui:GetChildren()) do
					if child:IsA("Frame") and (child.Size.X.Scale > 0.3 or child.Size.X.Offset > 300) and not child:FindFirstChild("NavButtons") then
						local navFrame = Instance.new("Frame")
						navFrame.Name = "NavButtons"
						navFrame.Size = UDim2.new(0, 55, 0, (#guiIcons * 55) + 15)
						navFrame.Position = UDim2.new(0, -60, 0, 0)
						navFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
						navFrame.Parent = child
						Instance.new("UICorner", navFrame).CornerRadius = UDim.new(0, 8)
						local layout = Instance.new("UIListLayout")
						layout.FillDirection = Enum.FillDirection.Vertical
						layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
						layout.VerticalAlignment = Enum.VerticalAlignment.Center
						layout.Padding = UDim.new(0, 5)
						layout.Parent = navFrame
						
						for _, info in ipairs(guiIcons) do
							local btn = Instance.new("TextButton")
							btn.Size = UDim2.new(0, 45, 0, 45)
							btn.BackgroundColor3 = info.color
							btn.BackgroundTransparency = 0.3
							btn.Text = ""
							btn.Parent = navFrame
							Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
							
							local btnIcon = Instance.new("ImageLabel")
							btnIcon.Size = UDim2.new(0.75, 0, 0.75, 0)
							btnIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
							btnIcon.AnchorPoint = Vector2.new(0.5, 0.5)
							btnIcon.BackgroundTransparency = 1
							btnIcon.Image = info.image
							btnIcon.ScaleType = Enum.ScaleType.Fit
							btnIcon.Parent = btn
							
							btn.MouseButton1Click:Connect(function()
								local targetGui = playerGui:FindFirstChild(info.name)
								if targetGui then
									targetGui.Enabled = true
								end
							end)
						end
					end
				end
				break
			end
			task.wait(1)
		end
	end)
end