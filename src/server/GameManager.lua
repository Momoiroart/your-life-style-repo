-- GameManager.lua
-- ServerScriptService/GameManager
-- Core server-side game state for Your Life Style

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataManager = require(script.Parent.DataManager)
local EventManager = require(script.Parent.EventManager)

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local ActivitySelected = RemoteEvents:WaitForChild("ActivitySelected")
local DayEnded = RemoteEvents:WaitForChild("DayEnded")

-- Activity definitions: energy cost, relationship effect, time advance
local ACTIVITIES = {
	study   = { energy = -20, rel_all = 0,  time = 1, label = "Study" },
	hangout = { energy = -15, rel_all = 5,  time = 1, label = "Hang Out" },
	rest    = { energy = 30,  rel_all = 0,  time = 1, label = "Rest" },
	explore = { energy = -10, rel_all = 2,  time = 1, label = "Explore", random_event = true },
}

-- Per-player live session state (not persisted mid-session, saved on sleep)
local playerStates = {}

local function initPlayer(player)
	local saved = DataManager.load(player)
	playerStates[player.UserId] = {
		day          = saved.currentDay or 1,
		energy       = 100,
		timeIndex    = 0,  -- 0=morning 1=afternoon 2=evening 3=night
		relationships = saved.relationships or {
			Maya    = 30,
			Leo     = 10,
			Sam     = 20,
			MrsChen = 40,
		},
	}
	print("[GameManager] Player joined:", player.Name, "— Day", playerStates[player.UserId].day)
end

local function getState(player)
	return playerStates[player.UserId]
end

-- Handle activity selection from client
ActivitySelected.OnServerEvent:Connect(function(player, activityKey)
	local state = getState(player)
	if not state then return end

	local activity = ACTIVITIES[activityKey]
	if not activity then
		warn("[GameManager] Unknown activity:", activityKey)
		return
	end

	-- Apply energy
	state.energy = math.clamp(state.energy + activity.energy, 0, 100)

	-- Apply relationship boost for hang out / explore
	if activity.rel_all > 0 then
		for npc, _ in pairs(state.relationships) do
			state.relationships[npc] = math.clamp(state.relationships[npc] + activity.rel_all, 0, 100)
		end
	end

	-- Advance time of day
	state.timeIndex = math.min(state.timeIndex + 1, 3)

	-- Trigger random event on explore
	if activity.random_event and math.random() < 0.30 then
		EventManager.triggerRandom(player, state)
	end

	-- Sync updated state back to client
	local updateEvent = RemoteEvents:WaitForChild("StateUpdated")
	updateEvent:FireClient(player, {
		energy        = state.energy,
		timeIndex     = state.timeIndex,
		relationships = state.relationships,
	})
end)

-- Handle sleep / end of day
DayEnded.OnServerEvent:Connect(function(player)
	local state = getState(player)
	if not state then return end

	state.day += 1
	state.energy = 100
	state.timeIndex = 0

	-- Save to DataStore
	DataManager.save(player, {
		currentDay    = state.day,
		relationships = state.relationships,
	})

	print("[GameManager] Day ended for", player.Name, "— now Day", state.day)

	local updateEvent = RemoteEvents:WaitForChild("StateUpdated")
	updateEvent:FireClient(player, {
		energy        = state.energy,
		timeIndex     = state.timeIndex,
		relationships = state.relationships,
		day           = state.day,
		newDay        = true,
	})
end)

-- Player lifecycle
Players.PlayerAdded:Connect(initPlayer)

Players.PlayerRemoving:Connect(function(player)
	local state = getState(player)
	if state then
		DataManager.save(player, {
			currentDay    = state.day,
			relationships = state.relationships,
		})
	end
	playerStates[player.UserId] = nil
end)
