local Config = {}

Config.Pets = {
	["Gattino"] = {
		nome = "Gattino",
		rarita = "Comune",
		moltiplicatoreCoins = 1.2,
		moltiplicatoreDiamanti = 1.1,
		valoreDiVendita = 50,
		image = "",
	},
	["Cagnolino"] = {
		nome = "Cagnolino",
		rarita = "Non Comune",
		moltiplicatoreCoins = 1.5,
		moltiplicatoreDiamanti = 1.3,
		valoreDiVendita = 150,
		image = "",
	},
	["Drago"] = {
		nome = "Drago",
		rarita = "Raro",
		moltiplicatoreCoins = 2.0,
		moltiplicatoreDiamanti = 1.8,
		valoreDiVendita = 500,
		image = "",
	},
	["Fenice"] = {
		nome = "Fenice",
		rarita = "Epico",
		moltiplicatoreCoins = 3.0,
		moltiplicatoreDiamanti = 2.5,
		valoreDiVendita = 2000,
		image = "",
	},
	["Unicorno"] = {
		nome = "Unicorno",
		rarita = "Leggendario",
		moltiplicatoreCoins = 5.0,
		moltiplicatoreDiamanti = 4.0,
		valoreDiVendita = 10000,
		image = "",
	},
}

Config.Rarita = {
	["Comune"] = {colore = Color3.fromRGB(200, 200, 200)},
	["Non Comune"] = {colore = Color3.fromRGB(100, 255, 100)},
	["Raro"] = {colore = Color3.fromRGB(100, 100, 255)},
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
		image = "",
		pets = {
			{nome = "Gattino", probabilita = 50},
			{nome = "Cagnolino", probabilita = 35},
			{nome = "Drago", probabilita = 15},
		},
	},
	["UovoRaro"] = {
		nome = "Uovo Raro",
		prezzo = 500,
		valuta = "Coins",
		rebirthRichiesto = 1,
		image = "",
		compra1Colore = Color3.fromRGB(50, 180, 50),
		compra3Colore = Color3.fromRGB(50, 100, 255),
		pets = {
			{nome = "Cagnolino", probabilita = 40},
			{nome = "Drago", probabilita = 40},
			{nome = "Fenice", probabilita = 18},
			{nome = "Unicorno", probabilita = 2},
		},
	},
	["UovoDiamante"] = {
		nome = "Uovo Diamanti",
		prezzo = 50,
		valuta = "Diamonds",
		image = "",
		compra1Colore = Color3.fromRGB(50, 180, 50),
		compra3Colore = Color3.fromRGB(50, 100, 255),
		pets = {
			{nome = "Drago", probabilita = 50},
			{nome = "Fenice", probabilita = 50},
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