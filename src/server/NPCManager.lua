-- NPCManager.lua
-- ServerScriptService/NPCManager
-- Handles NPC proximity detection and dialogue initiation

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local StartDialogue = RemoteEvents:WaitForChild("StartDialogue")
local ChoiceMade    = RemoteEvents:WaitForChild("ChoiceMade")

-- Load all dialogue trees
local Dialogues = {
	Maya    = require(ReplicatedStorage.DialogueTrees.Maya_Dialogue),
	Leo     = require(ReplicatedStorage.DialogueTrees.Leo_Dialogue),
	Sam     = require(ReplicatedStorage.DialogueTrees.Sam_Dialogue),
	MrsChen = require(ReplicatedStorage.DialogueTrees.MrsChen_Dialogue),
}

-- Active dialogue sessions per player
local activeSessions = {}

-- Build id-lookup map from a dialogue table
local function buildMap(dialogueTable)
	local map = {}
	for _, node in ipairs(dialogueTable) do
		if node.id then
			map[node.id] = node
		end
	end
	return map
end

local dialogueMaps = {}
for npcName, tree in pairs(Dialogues) do
	dialogueMaps[npcName] = buildMap(tree)
end

-- Given relationship level, pick the right root node
local function getRootNode(npcName, relationship)
	local tree = Dialogues[npcName]
	-- Dialogue trees can have multiple root nodes keyed by min_rel
	-- Default: use first node that fits the relationship tier
	for _, node in ipairs(tree) do
		if not node.id then  -- root nodes have no id
			local minRel = node.min_rel or 0
			local maxRel = node.max_rel or 100
			if relationship >= minRel and relationship <= maxRel then
				return node
			end
		end
	end
	return tree[1]  -- fallback
end

-- Player initiates dialogue with an NPC
StartDialogue.OnServerEvent:Connect(function(player, npcName)
	local userId = player.UserId

	-- Get relationship level from GameManager state
	-- (In production, pull from shared state module)
	local relationship = 30  -- placeholder; wire to GameManager.getState()

	local rootNode = getRootNode(npcName, relationship)
	if not rootNode then
		warn("[NPCManager] No dialogue found for", npcName)
		return
	end

	activeSessions[userId] = { npc = npcName, currentNode = rootNode }

	-- Send first node to client
	RemoteEvents:WaitForChild("DialogueNodeSent"):FireClient(player, rootNode)
end)

-- Player makes a choice
ChoiceMade.OnServerEvent:Connect(function(player, choiceIndex)
	local userId = player.UserId
	local session = activeSessions[userId]
	if not session then return end

	local node = session.currentNode
	local choice = node.choices[choiceIndex]
	if not choice then return end

	-- Apply deltas (wire to GameManager in production)
	print("[NPCManager]", player.Name, "chose:", choice.text,
		"| rel_delta:", choice.rel_delta, "| energy_delta:", choice.energy_delta)

	if choice.next then
		local nextNode = dialogueMaps[session.npc][choice.next]
		if nextNode then
			session.currentNode = nextNode
			RemoteEvents:WaitForChild("DialogueNodeSent"):FireClient(player, nextNode)
		end
	else
		-- Conversation ended
		activeSessions[userId] = nil
		RemoteEvents:WaitForChild("DialogueEnded"):FireClient(player)
	end
end)
