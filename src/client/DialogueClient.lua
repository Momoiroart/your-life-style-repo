-- DialogueClient.lua
-- StarterPlayerScripts/DialogueClient
-- Handles all dialogue UI rendering and player input

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local DialogueGui = PlayerGui:WaitForChild("DialogueGui")

local DialogueFrame  = DialogueGui:WaitForChild("DialogueFrame")
local SpeakerLabel   = DialogueFrame:WaitForChild("SpeakerLabel")
local TextLabel      = DialogueFrame:WaitForChild("TextLabel")
local ChoicesFrame   = DialogueFrame:WaitForChild("ChoicesFrame")
local ChoiceTemplate = ChoicesFrame:WaitForChild("ChoiceTemplate")

local RemoteEvents    = ReplicatedStorage:WaitForChild("RemoteEvents")
local DialogueNodeSent = RemoteEvents:WaitForChild("DialogueNodeSent")
local DialogueEnded    = RemoteEvents:WaitForChild("DialogueEnded")
local ChoiceMade       = RemoteEvents:WaitForChild("ChoiceMade")

-- Typewriter effect
local function typewrite(label, text, speed)
	speed = speed or 0.03
	label.Text = ""
	for i = 1, #text do
		label.Text = string.sub(text, 1, i)
		task.wait(speed)
	end
end

-- Build choice buttons from node
local function renderChoices(choices)
	-- Clear existing buttons (keep template)
	for _, child in ipairs(ChoicesFrame:GetChildren()) do
		if child.Name ~= "ChoiceTemplate" then
			child:Destroy()
		end
	end

	for index, choice in ipairs(choices) do
		local btn = ChoiceTemplate:Clone()
		btn.Name = "Choice_" .. index
		btn.Text = choice.text
		btn.Visible = true
		btn.Parent = ChoicesFrame

		btn.MouseButton1Click:Connect(function()
			ChoiceMade:FireServer(index)
			-- Dim choices while waiting for server response
			for _, c in ipairs(ChoicesFrame:GetChildren()) do
				if c:IsA("TextButton") then
					c.Active = false
					c.BackgroundTransparency = 0.6
				end
			end
		end)
	end
end

-- Show a dialogue node sent from the server
DialogueNodeSent.OnClientEvent:Connect(function(node)
	DialogueFrame.Visible = true

	SpeakerLabel.Text = node.speaker or "???"
	typewrite(TextLabel, node.text or "...")

	if node.choices and #node.choices > 0 then
		renderChoices(node.choices)
		ChoicesFrame.Visible = true
	else
		ChoicesFrame.Visible = false
	end
end)

-- Hide dialogue box when conversation ends
DialogueEnded.OnClientEvent:Connect(function()
	DialogueFrame.Visible = false
	ChoicesFrame.Visible = false
	TextLabel.Text = ""
	SpeakerLabel.Text = ""
end)
