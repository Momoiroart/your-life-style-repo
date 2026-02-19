-- RemoteConfig.lua
-- ReplicatedStorage/RemoteEvents/RemoteConfig
-- Single source of truth for all RemoteEvent names

return {
	-- Dialogue flow
	StartDialogue     = "StartDialogue",       -- Client → Server: player interacts with NPC
	ChoiceMade        = "ChoiceMade",          -- Client → Server: player selects a choice
	DialogueNodeSent  = "DialogueNodeSent",    -- Server → Client: send a dialogue node to render
	DialogueEnded     = "DialogueEnded",       -- Server → Client: conversation is over

	-- Game state
	ActivitySelected  = "ActivitySelected",    -- Client → Server: player picks Study/Rest/etc
	DayEnded          = "DayEnded",            -- Client → Server: player sleeps
	StateUpdated      = "StateUpdated",        -- Server → Client: push updated energy/rel/time

	-- Events
	RandomEventTriggered = "RandomEventTriggered", -- Server → Client: notify of a random event
}
