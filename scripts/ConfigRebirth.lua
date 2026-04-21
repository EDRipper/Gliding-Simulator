local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = {}
Config.Costi = {
	[1] = 1,
	[2] = 2000,
	[3] = 5000,
	[4] = 10000,
	[5] = 25000,
}

Config.CostoBase= 50000

Config.Moltiplicatori = {
	[1] = 1.5,
	[2] = 2.0,
	[3] = 3333.0,
	[4] = 4.0,
	[5] = 5.0,
}

Config.IncrementoMoltiplicatore = 0.5

Config.Requisiti = {
	["UovoRaro"] = 1,
	["UovoEpico"] = 3,
	["UovoLeggendario"] = 5,
	["Mondo2"] = 2,
	["Mondo3"] = 5,
}

function Config.GetCosto(livello)
	if Config.Costi[livello] then
		return Config.Costi[livello]
	else
		return Config.CostoBase * livello
	end
end

function Config.GetMoltiplicatore(livello)
	if livello <= 0 then return 1 end
	if Config.Moltiplicatori[livello] then
		return Config.Moltiplicatori[livello]
	else
		local ultimoLivello = 0
		local ultimoValore = 1
		for k, v in pairs(Config.Moltiplicatori) do
			if k > ultimoLivello then
				ultimoLivello = k
				ultimoValore = v
			end
		end
		local extra = (livello - ultimoLivello) * Config.IncrementoMoltiplicatore
		return ultimoValore + extra
	end
end
return Config