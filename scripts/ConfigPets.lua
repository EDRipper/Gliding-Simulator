local Config = {}

Config.Pets = {
	["Gatto"] = {
		nome = "Gatto",
		rarita = "Comune",
		moltiplicatoreCoins = 1.2,
		moltiplicatoreDiamanti = 1.1,
		valoreDiVendita = 50,
		image = "rbxassetid://75989506603668",
	},
	["Cane"] = {
		nome = "Cagnolino",
		rarita = "Non Comune",
		moltiplicatoreCoins = 1.5,
		moltiplicatoreDiamanti = 1.4,
		valoreDiVendita = 150,
		image = "rbxassetid://105630655514254",
	},
	["Drago"] = {
		nome = "Drago",
		rarita = "Raro",
		moltiplicatoreCoins = 2.0,
		moltiplicatoreDiamanti = 1.8,
		valoreDiVendita = 500,
		image = "rbxassetid://123842881406611",
	},
	["Fenice"] = {
		nome = "Fenice",
		rarita = "Epico",
		moltiplicatoreCoins = 3.0,
		moltiplicatoreDiamanti = 2.5,
		valoreDiVendita = 2000,
		image = "rbxassetid://134045788628023",
	},
	["Unicorno"] = {
		nome = "Unicorno",
		rarita = "Leggendario",
		moltiplicatoreCoins = 5.0,
		moltiplicatoreDiamanti = 4.0,
		valoreDiVendita = 10000,
		image = "rbxassetid://137381277913895",
	},
}

Config.Rarita = {
	["Comune"] = {colore = Color3.fromRGB(200, 200, 200)},
	["Non Comune"] = {colore = Color3.fromRGB(100, 255, 100)},
	["Raro"] = {colore = Color3.fromRGB(50, 100, 255)},
	["Epico"] = {colore = Color3.fromRGB(200, 50, 255)},
	["Leggendario"] = {colore = Color3.fromRGB(255, 215, 0)},
}

Config.Uova = {
	["UovoBase"] = {
		nome = "Uovo Base",
		prezzo = 100,
		valuta = "Coins",
		compra1Colore = Color3.fromRGB(50, 180, 50),
		compra3Colore = Color3.fromRGB(50, 100, 255),
		image = "rbxassetid://129512255924789",
		pets = {
			{nome = "Gatto", probabilita = 50},
			{nome = "Cane", probabilita = 50},
		},
	},
	["UovoRaro"] = {
		nome = "Uovo Raro",
		prezzo = 500,
		valuta = "Coins",
		rebirthRichiesto = 1,
		image = "rbxassetid://81659959386001",
		compra1Colore = Color3.fromRGB(50, 180, 50),
		compra3Colore = Color3.fromRGB(50, 100, 255),
		pets = {
			{nome = "Cane", probabilita = 40},
			{nome = "Drago", probabilita = 40},
			{nome = "Fenice", probabilita = 18},
			{nome = "Unicorno", probabilita = 2},
		},
	},
	["UovoDiamante"] = {
		nome = "Uovo Celeste",
		prezzo = 3000,
		valuta = "Coins",
		image = "rbxassetid://80303855374742gadsada",
		compra1Colore = Color3.fromRGB(50, 180, 50),
		compra3Colore = Color3.fromRGB(50, 100, 255),
		pets = {
			{nome = "Drago", probabilita = 50},
			{nome = "Fenice", probabilita = 35},
			{nome = "Unicorno", probabilita = 15},
		},
	},
}
function Config.GetPetInfo(petName)
	return Config.Pets[petName]
end

function Config.GetEggInfo(eggName)
	return Config.Uova[eggName]
end

function Config.GetRaritaColore(rarita)
	local info = Config.Rarita[rarita]
	return info and info.colore or Color3.new(1, 1, 1)
end

function Config.CalcolaMoltiplicatorePets(petsEquipaggiati)
	local multCoins = 0
	local multDiamanti = 0
	for _, petName in pairs(petsEquipaggiati) do
		local info = Config.Pets[petName]
		if info then
			multCoins = multCoins + (info.moltiplicatoreCoins - 1)
			multDiamanti = multDiamanti + (info.moltiplicatoreDiamanti - 1)
		end	
	end
	return 1 + multCoins, 1 + multDiamanti
end

function Config.EstraiPetDaUovo(eggName)
	local egg = Config.Uova[eggName]
	if not egg then return nil end
	local random = math.random(1, 100)
	local cumulo = 0
	for _, petData in ipairs(egg.pets) do
		cumulo = cumulo + petData.probabilita
		if random <= cumulo then
			return petData.nome
		end
	end
	return egg.pets[#egg.pets].nome
end
return Config