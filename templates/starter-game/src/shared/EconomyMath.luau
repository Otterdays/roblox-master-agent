--!strict
-- Pure, Roblox-independent economy validation logic so Lune can unit-test it headlessly.

local EconomyMath = {}

export type PurchaseCheck = {
	Ok: boolean,
	Reason: string,
	TotalCost: number,
}

function EconomyMath.IsValidQuantity(qty: unknown, maxQty: number): boolean
	if typeof(qty) ~= "number" then
		return false
	end
	if qty ~= qty or math.abs(qty) == math.huge then
		return false
	end
	if qty ~= math.floor(qty) then
		return false
	end
	return qty >= 1 and qty <= maxQty
end

function EconomyMath.EvaluatePurchase(
	currentCoins: number,
	currentOwned: number,
	unitPrice: number,
	maxStack: number,
	requestedQty: unknown
): PurchaseCheck
	if not EconomyMath.IsValidQuantity(requestedQty, maxStack) then
		return { Ok = false, Reason = "InvalidQuantity", TotalCost = 0 }
	end

	local qty = requestedQty :: number
	if currentOwned + qty > maxStack then
		return { Ok = false, Reason = "ExceedsMaxStack", TotalCost = 0 }
	end

	local totalCost = unitPrice * qty
	if totalCost < 0 or totalCost ~= totalCost or totalCost == math.huge then
		return { Ok = false, Reason = "InvalidPrice", TotalCost = 0 }
	end

	if currentCoins < totalCost then
		return { Ok = false, Reason = "InsufficientCoins", TotalCost = totalCost }
	end

	return { Ok = true, Reason = "OK", TotalCost = totalCost }
end

return EconomyMath
