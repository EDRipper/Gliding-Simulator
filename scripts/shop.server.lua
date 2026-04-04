local ReplicatedStorage = game:GetService("ReplicatedStorage")

local OpenShopEvent = ReplicatedStorage:WaitForChild("OpenShopEvent")


local npcLocation = Vector3.new(-26, 4, -7)


local interactionAnchor = Instance.new("Part")

interactionAnchor.Name = "ShopInteractionPoint"

interactionAnchor.Position = npcLocation

interactionAnchor.Size = Vector3.new(3, 3, 3)

interactionAnchor.Transparency = 1

interactionAnchor.Anchored = true

interactionAnchor.CanCollide = false

interactionAnchor.Parent = game.Workspace


local prompt = Instance.new("ProximityPrompt")

prompt.ObjectText = "Negozio"

prompt.ActionText = "Apri Lo Shop"

prompt.KeyboardKeyCode = Enum.KeyCode.E

prompt.HoldDuration = 1.5

prompt.MaxActivationDistance = 10

prompt.Parent = interactionAnchor


prompt.Triggered:Connect(function(player)
	OpenShopEvent:FireClient(player)
end)

