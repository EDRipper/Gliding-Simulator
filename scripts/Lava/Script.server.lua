local TweenService = game:GetService("TweenService")
local shop = script.Parent
local humanoid =shop:WaitForChild("Humanoid")
local torso = shop:FindFirstChild("UpperTorso") or shop:FindFirstChild("Torso") or shop.PrimaryPart
if not torso then
	warn("Non ho trovato niente!")
	return
end
local altezza = 0.45
local tempo =1.5
local posizioneIniziale = shop:GetPivot()
local info = TweenInfo.new(
	tempo,
	Enum.EasingStyle.Sine,
	Enum.EasingDirection.InOut,
	-1,
	true
)
local animationValue= Instance.new("NumberValue")
animationValue.Parent = shop
local animazione = TweenService:Create(animationValue, info, {Value = 1})
animationValue.Changed:Connect(function(val)
	local spostamento = CFrame.new(0, val * altezza, 0)
	shop:PivotTo(posizioneIniziale * spostamento)
end)
animazione:Play()