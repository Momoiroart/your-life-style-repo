-- HUDClient.lua
-- StarterPlayerScripts/HUDClient
-- Updates energy bar, relationship icons, and day display in the HUD

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local HUDGui = PlayerGui:WaitForChild("HUDGui")

local EnergyFill   = HUDGui:WaitForChild("EnergyBar"):WaitForChild("Fill")
local EnergyLabel  = HUDGui:WaitForChild("EnergyLabel")
local DayLabel     = HUDGui:WaitForChild("DayLabel")
local TimeLabel    = HUDGui:WaitForChild("TimeLabel")

-- Relationship bars (one per NPC)
local RelBars = {
	Maya    = HUDGui:WaitForChild("RelMaya"):WaitForChild("Fill"),
	Leo     = HUDGui:WaitForChild("RelLeo"):WaitForChild("Fill"),
	Sam     = HUDGui:WaitForChild("RelSam"):WaitForChild("Fill"),
	MrsChen = HUDGui:WaitForChild("RelMrsChen"):WaitForChild("Fill"),
}

local TIME_NAMES = { "🌅 Morning", "☀️ Afternoon", "🌆 Evening", "🌙 Night" }

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local StateUpdated = RemoteEvents:WaitForChild("StateUpdated")

-- Smooth tween for bar fills
local function tweenBar(frame, targetScale)
	TweenService:Create(frame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = UDim2.new(targetScale, 0, 1, 0)
	}):Play()
end

-- Update all HUD elements from state package
StateUpdated.OnClientEvent:Connect(function(state)
	-- Energy bar
	local energyPct = math.clamp(state.energy / 100, 0, 1)
	tweenBar(EnergyFill, energyPct)
	EnergyLabel.Text = "⚡ " .. state.energy

	-- Time of day (1-indexed)
	local timeText = TIME_NAMES[state.timeIndex + 1] or "🌅 Morning"
	TimeLabel.Text = timeText

	-- Day counter
	if state.day then
		DayLabel.Text = "Day " .. state.day
	end

	-- Relationship bars
	if state.relationships then
		for npc, value in pairs(state.relationships) do
			if RelBars[npc] then
				tweenBar(RelBars[npc], math.clamp(value / 100, 0, 1))
			end
		end
	end
end)
