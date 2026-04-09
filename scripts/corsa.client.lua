local UserInputService = game:GetService("UserInputService")
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local velocitaCamminata = 16
local velocitaCorsa = 32
local function cambiaVelocita(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			humanoid.WalkSpeed = velocitaCorsa
		end
	end
end
local function resettaVelocita(input, gameProcessed)
	if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
		humanoid.WalkSpeed = velocitaCamminata
	end
end
UserInputService.InputBegan:Connect(cambiaVelocita)
UserInputService.InputEnded:Connect(resettaVelocita)