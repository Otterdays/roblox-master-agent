--!strict

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(Shared:WaitForChild("Config") :: ModuleScript)

local playerCleanups: { [Player]: { () -> () } } = {}

local function onPlayerAdded(player: Player)
	playerCleanups[player] = {}

	local charConn = player.CharacterAdded:Connect(function(_character: Model)
		-- Attach per-character server systems here and clean up on CharacterRemoving
	end)

	table.insert(playerCleanups[player], function()
		charConn:Disconnect()
	end)
end

local function onPlayerRemoving(player: Player)
	local cleanups = playerCleanups[player]
	if cleanups then
		for _, cleanup in cleanups do
			cleanup()
		end
		playerCleanups[player] = nil
	end
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end

print(`[Server] Booted starter game v{Config.GameVersion}`)
