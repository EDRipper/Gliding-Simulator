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