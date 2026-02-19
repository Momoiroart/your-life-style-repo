-- DayCycleClient.lua
-- StarterPlayerScripts/DayCycleClient
-- Manages day/night sky visuals and the sleep button

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local HUDGui = PlayerGui:WaitForChild("HUDGui")
local SleepButton = HUDGui:WaitForChild("SleepButton")

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local StateUpdated = RemoteEvents:WaitForChild("StateUpdated")
local DayEnded     = RemoteEvents:WaitForChild("DayEnded")

-- Map timeIndex → Roblox ClockTime (0–24)
local CLOCK_TIMES = { 8, 13, 18, 22 }

-- Map timeIndex → Lighting atmosphere feel
local ATMOSPHERES = {
	{ Ambient = Color3.fromRGB(255, 220, 180), OutdoorAmbient = Color3.fromRGB(255, 210, 160) },  -- Morning
	{ Ambient = Color3.fromRGB(220, 230, 255), OutdoorAmbient = Color3.fromRGB(200, 220, 255) },  -- Afternoon
	{ Ambient = Color3.fromRGB(180, 120, 100), OutdoorAmbient = Color3.fromRGB(160, 100, 80)  },  -- Evening
	{ Ambient = Color3.fromRGB(20,  20,  60),  OutdoorAmbient = Color3.fromRGB(10,  10,  40)  },  -- Night
}

local function setTimeOfDay(timeIndex)
	local clock = CLOCK_TIMES[timeIndex + 1] or 8
	local atmo  = ATMOSPHERES[timeIndex + 1] or ATMOSPHERES[1]

	TweenService:Create(Lighting, TweenInfo.new(2, Enum.EasingStyle.Sine), {
		ClockTime      = clock,
		Ambient        = atmo.Ambient,
		OutdoorAmbient = atmo.OutdoorAmbient,
	}):Play()
end

-- Sync lighting when state updates
StateUpdated.OnClientEvent:Connect(function(state)
	setTimeOfDay(state.timeIndex)
	-- Show sleep button only at night (timeIndex == 3)
	SleepButton.Visible = (state.timeIndex == 3)
end)

-- Sleep button → fire DayEnded to server
SleepButton.MouseButton1Click:Connect(function()
	SleepButton.Active = false
	SleepButton.Text = "💤 Saving..."
	DayEnded:FireServer()
	task.wait(1.5)
	SleepButton.Text = "🌙 Sleep"
	SleepButton.Active = true
end)
