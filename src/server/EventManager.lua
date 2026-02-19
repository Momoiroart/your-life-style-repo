-- EventManager.lua
-- ServerScriptService/EventManager
-- Triggers random events during Explore activity

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")

local RANDOM_EVENTS = {
	{
		id = "npc_gift",
		description = "🎁 Maya left a small gift by the door for you!",
		rel_delta = { Maya = 8 },
		energy_delta = 5,
	},
	{
		id = "surprise_rain",
		description = "🌧️ Surprise rain! You and Leo shared an umbrella.",
		rel_delta = { Leo = 10 },
		energy_delta = -5,
	},
	{
		id = "mystery_note",
		description = "📝 A mysterious note appeared on your doorstep. Who left it?",
		rel_delta = {},
		energy_delta = 0,
	},
	{
		id = "chen_tea",
		description = "🍵 Mrs. Chen noticed you looked tired and brewed you some tea.",
		rel_delta = { MrsChen = 7 },
		energy_delta = 15,
	},
	{
		id = "sam_prank",
		description = "😄 Sam tried to prank you — but it was actually pretty funny.",
		rel_delta = { Sam = 6 },
		energy_delta = -5,
	},
}

local EventManager = {}

function EventManager.triggerRandom(player, state)
	local event = RANDOM_EVENTS[math.random(1, #RANDOM_EVENTS)]

	-- Apply relationship deltas
	for npc, delta in pairs(event.rel_delta) do
		if state.relationships[npc] then
			state.relationships[npc] = math.clamp(state.relationships[npc] + delta, 0, 100)
		end
	end

	-- Apply energy delta
	state.energy = math.clamp(state.energy + event.energy_delta, 0, 100)

	-- Notify client
	local notifyEvent = RemoteEvents:WaitForChild("RandomEventTriggered")
	notifyEvent:FireClient(player, {
		id          = event.id,
		description = event.description,
	})

	print("[EventManager] Random event triggered for", player.Name, ":", event.id)
end

return EventManager
