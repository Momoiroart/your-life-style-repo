-- DataManager.lua
-- ServerScriptService/DataManager
-- Handles all DataStoreService save/load for Your Life Style

local DataStoreService = game:GetService("DataStoreService")
local PlayerData = DataStoreService:GetDataStore("YourLifeStyle_v1")

local DEFAULT_DATA = {
	playerName    = "Player",
	currentDay    = 1,
	totalPlaytime = 0,
	relationships = {
		Maya    = 30,
		Leo     = 10,
		Sam     = 20,
		MrsChen = 40,
	},
	unlockedEvents = {},
}

local DataManager = {}

function DataManager.load(player)
	local key = "player_" .. player.UserId
	local success, data = pcall(function()
		return PlayerData:GetAsync(key)
	end)

	if success and data then
		-- Merge with defaults to handle new fields added in updates
		for k, v in pairs(DEFAULT_DATA) do
			if data[k] == nil then
				data[k] = v
			end
		end
		print("[DataManager] Loaded data for", player.Name)
		return data
	else
		print("[DataManager] No save found for", player.Name, "— using defaults")
		return DEFAULT_DATA
	end
end

function DataManager.save(player, updates)
	local key = "player_" .. player.UserId

	-- Retry logic — DataStore can fail transiently
	local attempts = 0
	local success, err

	repeat
		attempts += 1
		success, err = pcall(function()
			PlayerData:UpdateAsync(key, function(existing)
				local data = existing or {}
				for k, v in pairs(DEFAULT_DATA) do
					if data[k] == nil then data[k] = v end
				end
				for k, v in pairs(updates) do
					data[k] = v
				end
				return data
			end)
		end)
		if not success then
			warn("[DataManager] Save attempt", attempts, "failed:", err)
			task.wait(2)
		end
	until success or attempts >= 3

	if success then
		print("[DataManager] Saved data for", player.Name)
	else
		warn("[DataManager] All save attempts failed for", player.Name)
	end
end

return DataManager
