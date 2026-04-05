	local part = script.Parent
	local cooldownTime = 86400

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 200, 0, 50)
	billboard.Adornee = part
	billboard.StudsOffset = Vector3.new(0, 3, 0)
	billboard.MaxDistance = 100
	billboard.Parent = part
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextStrokeTransparency = 0
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.Text = "Torna fra 24 ore per riscuotere altri 1000 Coins!"
	label.Parent = billboard
	label.Visible = false

	local function onTouch(hit)
		local character = hit.Parent
		local player = game.Players:GetPlayerFromCharacter(character)
		if player and part.Color == Color3.fromRGB(255, 0, 0) then
			local leaderstats = player:FindFirstChild("leaderstats")
			local coins = leaderstats and leaderstats:FindFirstChild("Coins")
			if coins then
				part.Color = Color3.fromRGB(128, 128, 128)
				label.Visible = true
				coins.Value = coins.Value + 1000
				local originalPos = part.Position
				part.Position = originalPos - Vector3.new(0, 0.2, 0)
				task.delay(0.2, function()
					part.Position = originalPos
				end)
				task.wait(cooldownTime)
				part.Color = Color3.fromRGB(255, 0, 0)
			end
		end
	end
	part.Shape = Enum.PartType.Ball
	part.Color = Color3.fromRGB(255, 0, 0)
	part.Anchored = true
	part.CanCollide = false
	part.Touched:Connect(onTouch)