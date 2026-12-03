--!strict

local Types = require(script.Parent.Types)

local Config = {
	GameVersion = "0.1.0",
	StartingCoins = 100,
	Items = {
		wooden_sword = {
			Id = "wooden_sword",
			DisplayName = "Wooden Sword",
			Price = 25,
			MaxStack = 1,
		},
		health_potion = {
			Id = "health_potion",
			DisplayName = "Health Potion",
			Price = 15,
			MaxStack = 20,
		},
	} :: { [string]: Types.ItemDefinition },
}

return table.freeze(Config)
