local BASE = "https://raw.githubusercontent.com/vplu/y45y54y54y4y/main/"

local games = {
	["Phantom Forces"] = "pf.luau",
	["Bloxstrike"] = "bloxstrike.luau",
	["Apocalypse Rising 2"] = "ar2.luau",
	["Operation One"] = "op1.luau",
	["Overkill"] = "overkill.luau",
	["Murderers vs Sheriffs Duels"] = "mvsd.luau",
	["Rivals"] = "rivals.luau",
	["BedWars"] = "bedwars.luau",
	["Da Hood"] = "dahood.luau",
}

local ok, info = pcall(function()
	return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
end)

local file = (ok and info and games[info.Name]) or "universal.luau"

loadstring(game:HttpGet(BASE .. file))()
