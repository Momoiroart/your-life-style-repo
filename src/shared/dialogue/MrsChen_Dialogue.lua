-- MrsChen_Dialogue.lua
-- ReplicatedStorage/DialogueTrees/MrsChen_Dialogue
-- Dialogue tree for Mrs. Chen — wise, warm, rewards effort

return {

	-- ROOT: 0–24
	{
		min_rel = 0,
		max_rel = 24,
		speaker = "Mrs. Chen",
		text    = "Ah, a new face. Welcome. I'm Mrs. Chen. I've lived in this town a long time. Tea?",
		choices = {
			{ text = "Yes please! Thank you.",         rel_delta = 8,  energy_delta = 5,  next = "chen_tea_a" },
			{ text = "I'm okay, but thank you.",       rel_delta = 4,  energy_delta = 0,  next = "chen_polite" },
			{ text = "Who are you, exactly?",           rel_delta = 2,  energy_delta = 0,  next = "chen_who" },
		},
	},

	-- ROOT: 25–49
	{
		min_rel = 25,
		max_rel = 49,
		speaker = "Mrs. Chen",
		text    = "You're back. Good. Consistency is underrated. Are you keeping busy?",
		choices = {
			{ text = "Yes — studying and working hard.", rel_delta = 10, energy_delta = 0, next = "chen_busy_a" },
			{ text = "Hanging out mostly.",              rel_delta = 5,  energy_delta = 0, next = "chen_busy_b" },
			{ text = "Honestly? Just resting.",          rel_delta = 4,  energy_delta = 0, next = "chen_busy_c" },
		},
	},

	-- ROOT: 50–74
	{
		min_rel = 50,
		max_rel = 74,
		speaker = "Mrs. Chen",
		text    = "You remind me of myself when I was young. Curious. A little uncertain. But trying — and that matters most.",
		choices = {
			{ text = "That means a lot, coming from you.", rel_delta = 12, energy_delta = 0, next = "chen_young_a" },
			{ text = "I feel uncertain a lot lately.",      rel_delta = 8,  energy_delta = 0, next = "chen_young_b" },
		},
	},

	-- ROOT: 75–100
	{
		min_rel = 75,
		max_rel = 100,
		speaker = "Mrs. Chen",
		text    = "Sit down. I want to tell you something. I've been watching how you treat people. You're doing well. Better than you know.",
		choices = {
			{ text = "I… really needed to hear that.",       rel_delta = 15, energy_delta = 10, next = "chen_wise_a" },
			{ text = "Thank you, Mrs. Chen. Truly.",          rel_delta = 12, energy_delta = 5,  next = "chen_wise_b" },
		},
	},

	-- BRANCH NODES

	{ id="chen_tea_a", speaker="Mrs. Chen", text="Good. Tea is the beginning of most good things. What brings you to our little town?",
	  choices={
	    { text="I'm looking for a fresh start.",  rel_delta=8, energy_delta=0, next=nil },
	    { text="I'm just passing through.",        rel_delta=3, energy_delta=0, next=nil },
	  }
	},

	{ id="chen_polite", speaker="Mrs. Chen", text="Polite. That's becoming rare. You'll do fine here.",
	  choices={{ text="Thank you, Mrs. Chen.", rel_delta=5, energy_delta=0, next=nil }} },

	{ id="chen_who", speaker="Mrs. Chen", text="*slight smile* Someone who notices things. That's all you need to know for now.",
	  choices={{ text="Fair enough.", rel_delta=4, energy_delta=0, next=nil }} },

	{ id="chen_busy_a", speaker="Mrs. Chen", text="Good. Hard work compounds, like interest. You won't regret it.",
	  choices={{ text="I'll keep that in mind.", rel_delta=6, energy_delta=0, next=nil }} },

	{ id="chen_busy_b", speaker="Mrs. Chen", text="Connections matter. Don't let anyone tell you otherwise. Just balance it with something purposeful.",
	  choices={{ text="Wise advice, as always.", rel_delta=5, energy_delta=0, next=nil }} },

	{ id="chen_busy_c", speaker="Mrs. Chen", text="Rest is work too, if done intentionally. Are you resting — or avoiding?",
	  choices={
	    { text="Resting. I needed it.",  rel_delta=5, energy_delta=0, next=nil },
	    { text="...Probably avoiding.",  rel_delta=8, energy_delta=0, next=nil },
	  }
	},

	{ id="chen_young_a", speaker="Mrs. Chen", text="Good. Carry it with you. The world needs more people who try.",
	  choices={{ text="I'll try to remember that.", rel_delta=8, energy_delta=0, next=nil }} },

	{ id="chen_young_b", speaker="Mrs. Chen", text="Uncertainty means you're paying attention. Certainty is often just ignorance wearing a different coat.",
	  choices={{ text="That's… actually really helpful.", rel_delta=10, energy_delta=0, next=nil }} },

	{ id="chen_wise_a", speaker="Mrs. Chen", text="Good. Now go do something with it. That's the best thank you.",
	  choices={{ text="Yes ma'am.", rel_delta=8, energy_delta=0, next=nil }} },

	{ id="chen_wise_b", speaker="Mrs. Chen", text="Don't thank me. Just keep going. *passes you a fresh cup of tea*",
	  choices={{ text="*accepts tea* I will.", rel_delta=10, energy_delta=8, next=nil }} },
}
