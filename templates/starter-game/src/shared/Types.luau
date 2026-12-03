--!strict

export type ItemId = string

export type ItemDefinition = {
	Id: ItemId,
	DisplayName: string,
	Price: number,
	MaxStack: number,
}

export type PlayerData = {
	SchemaVersion: number,
	Coins: number,
	Inventory: { [ItemId]: number },
}

export type PurchaseResult = {
	Ok: boolean,
	Reason: string,
	RemainingCoins: number,
}

return {}
