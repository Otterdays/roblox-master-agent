--!strict
-- Headless unit tests executed with: lune run scripts/test

local process = require("@lune/process")
local EconomyMath = require("../src/shared/EconomyMath")

local passed = 0
local failed = 0

local function test(name: string, fn: () -> ())
	local ok, err = pcall(fn)
	if ok then
		passed += 1
		print(`  PASS  {name}`)
	else
		failed += 1
		print(`  FAIL  {name}: {err}`)
	end
end

local function expect(condition: boolean, message: string)
	if not condition then
		error(message, 2)
	end
end

print("Running Lune headless unit tests...")

test("rejects NaN, inf, zero, negative, and fractional quantities", function()
	expect(not EconomyMath.IsValidQuantity(0 / 0, 10), "NaN should fail")
	expect(not EconomyMath.IsValidQuantity(math.huge, 10), "inf should fail")
	expect(not EconomyMath.IsValidQuantity(0, 10), "0 should fail")
	expect(not EconomyMath.IsValidQuantity(-3, 10), "negative should fail")
	expect(not EconomyMath.IsValidQuantity(1.5, 10), "fractional should fail")
	expect(not EconomyMath.IsValidQuantity("5", 10), "string should fail")
	expect(EconomyMath.IsValidQuantity(5, 10), "valid integer should pass")
end)

test("blocks purchase when coins are insufficient", function()
	local result = EconomyMath.EvaluatePurchase(20, 0, 15, 20, 2)
	expect(not result.Ok, "should fail")
	expect(result.Reason == "InsufficientCoins", `unexpected reason: {result.Reason}`)
	expect(result.TotalCost == 30, "expected total cost 30")
end)

test("blocks purchase that exceeds max stack", function()
	local result = EconomyMath.EvaluatePurchase(500, 1, 25, 1, 1)
	expect(not result.Ok, "should fail")
	expect(result.Reason == "ExceedsMaxStack", `unexpected reason: {result.Reason}`)
end)

test("approves valid purchase", function()
	local result = EconomyMath.EvaluatePurchase(100, 2, 15, 20, 3)
	expect(result.Ok, "should pass")
	expect(result.TotalCost == 45, "expected total cost 45")
end)

print(`\nSummary: {passed} passed, {failed} failed`)
if failed > 0 then
	process.exit(1)
end
