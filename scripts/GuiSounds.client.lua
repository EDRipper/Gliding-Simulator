local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local hoverSound = Instance.new("Sound")
hoverSound.Name = "HoverSound"
hoverSound.SoundId = "rbxassetid://110146254750711"
hoverSound.Volume = 0.3
hoverSound.Parent = SoundService

local clickSound = Instance.new("Sound")
clickSound.Name = "ClickSoundGui"
clickSound.SoundId = "rbxassetid://107143117308765"
clickSound.Volume = 0.5
clickSound.Parent = SoundService

local connectedButtons = {}
local escludiClick = {Gliding = true, Hobby = true, Shop = true}

local function connectButton(button)
	if connectedButtons[button] then return end
	connectedButtons[button] = true
	
	button.MouseEnter:Connect(function()
		hoverSound:Play()
	end)
	
	if not escludiClick[button.Name] then
		button.MouseButton1Click:Connect(function()
			clickSound:Play()
		end)
	end
end

local function scanGui()
	for _, desc in pairs(playerGui:GetDescendants()) do
		if desc:IsA("TextButton") or desc:IsA("ImageButton") then
			connectButton(desc)
		end
	end
end

scanGui()

playerGui.DescendantAdded:Connect(function(desc)
	if desc:IsA("TextButton") or desc:IsA("ImageButton") then
		connectButton(desc)
	end
end)