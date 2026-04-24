local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local prodotti = {
	[3580457391] = {tipo = "Coins", quantita = 500},
	[3580457824] = {tipo = "Coins", quantita = 5000},
	[3580458311] = {tipo = "Coins", quantita = 25000},
	[3580458674] = {tipo = "Coins", quantita = 50000},
	[3580459094] = {tipo = "Coins", quantita = 75000},
	[3580459323] = {tipo = "Coins", quantita = 100000},
	[3580460991] = {tipo = "Diamonds", quantita = 100},
	[3580461166] = {tipo = "Diamonds", quantita = 500},
	[3580461471] = {tipo = "Diamonds", quantita = 1000},
	[3580461713] = {tipo = "Diamonds", quantita = 2500},
	[3580461877] = {tipo = "Diamonds", quantita = 5000},
	[3580462052] = {tipo = "Diamonds", quantita = 10000},
	[3580482248] = {tipo = "PetSlots", quantita = 40},
	[3580482376] = {tipo = "EquippedPetSlots", quantita = 1},
}

MarketplaceService.ProcessReceipt = function(receiptInfo)
	local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)
	if not player then return Enum.ProductPurchaseDecision.NotProcessedYet end

	local prodotto = prodotti[receiptInfo.ProductId]
	if not prodotto then return Enum.ProductPurchaseDecision.NotProcessedYet end
	
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then return Enum.ProductPurchaseDecision.NotProcessedYet end
	
	local valuta = leaderstats:FindFirstChild(prodotto.tipo)
	if valuta then
		valuta.Value = valuta.Value + prodotto.quantita
	else
		local altroValore = player:FindFirstChild(prodotto.tipo)
		if altroValore then
			altroValore.Value = altroValore.Value + prodotto.quantita
		else
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
	end
	
	return Enum.ProductPurchaseDecision.PurchaseGranted
end