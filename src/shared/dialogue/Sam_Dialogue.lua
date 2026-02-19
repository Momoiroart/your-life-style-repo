-- Sam_Dialogue.lua
-- ReplicatedStorage/DialogueTrees/Sam_Dialogue
-- Dialogue tree for Sam — funny, energetic, easy to befriend

return {

	-- ROOT: 0–24
	{
		min_rel = 0,
		max_rel = 24,
		speaker = "Sam",
		text    = "HEY! New person! I've been waiting for someone new to show up. This town needed fresh energy. That's you. You're it.",
		choices = {
			{ text = "Ha, okay! I'll try my best.", rel_delta = 8,  energy_delta = -3, next = "sam_intro_a" },
			{ text = "No pressure or anything...", rel_delta = 5,  energy_delta = 0,  next = "sam_intro_b" },
			{ text = "I just moved here.",          rel_delta = 3,  energy_delta = 0,  next = "sam_intro_c" },
		},
	},

	-- ROOT: 25–49
	{
		min_rel = 25,
		max_rel = 49,
		speaker = "Sam",
		text    = "Okay okay I have a plan. It might be a little chaotic. You in?",
		choices = {
			{ text = "I'm always in for chaotic.",      rel_delta = 10, energy_delta = -8, next = "sam_plan_a" },
			{ text = "Define 'a little'.",              rel_delta = 7,  energy_delta = -3, next = "sam_plan_b" },
			{ text = "Last time I said yes it was bad.", rel_delta = 6, energy_delta = 0,  next = "sam_plan_c" },
		},
	},

	-- ROOT: 50–74
	{
		min_rel = 50,
		max_rel = 74,
		speaker = "Sam",
		text    = "You know what I realized? You're actually really fun. Like legitimately. I wasn't expecting that.",
		choices = {
			{ text = "I wasn't expecting that either tbh.", rel_delta = 10, energy_delta = 0, next = "sam_fun_a" },
			{ text = "Wow thanks?? I think??",              rel_delta = 8,  energy_delta = 0, next = "sam_fun_b" },
		},
	},

	-- ROOT: 75–100
	{
		min_rel = 75,
		max_rel = 100,
		speaker = "Sam",
		text    = "Listen. I don't say this to many people. But you're my adventure buddy. Official title. Can't take it back.",
		choices = {
			{ text = "I accept this responsibility solemnly.", rel_delta = 15, energy_delta = 0, next = "sam_buddy_a" },
			{ text = "Does it come with a badge?",             rel_delta = 12, energy_delta = 0, next = "sam_buddy_b" },
		},
	},

	-- BRANCH NODES
	{ id="sam_intro_a", speaker="Sam", text="PERFECT attitude. I knew you had good energy. We're gonna have so much fun.",
	  choices={{ text="Lead the way!", rel_delta=6, energy_delta=0, next=nil }} },

	{ id="sam_intro_b", speaker="Sam", text="Zero pressure! Well. Maybe like 10% pressure. But in a fun way.",
	  choices={{ text="I can handle 10%.", rel_delta=5, energy_delta=0, next=nil }} },

	{ id="sam_intro_c", speaker="Sam", text="Just moved here! GREAT timing. The whole town is basically your intro level.",
	  choices={{ text="Haha, I like that.", rel_delta=4, energy_delta=0, next=nil }} },

	{ id="sam_plan_a", speaker="Sam", text="YESSS. Okay so — I found a trail behind the town nobody uses. Exploring time.",
	  choices={{ text="Let's GO!", rel_delta=10, energy_delta=-10, next=nil }} },

	{ id="sam_plan_b", speaker="Sam", text="Like… medium chaotic. Not illegal chaotic. Just memorable chaotic.",
	  choices={{ text="Fine. I'm in.", rel_delta=8, energy_delta=0, next=nil }} },

	{ id="sam_plan_c", speaker="Sam", text="Okay fair. But THIS time I've thought it through. ...Mostly.",
	  choices={{ text="'Mostly' is not reassuring.", rel_delta=6, energy_delta=0, next=nil }} },

	{ id="sam_fun_a", speaker="Sam", text="Right?! We're a good team. The vibe is unmatched.",
	  choices={{ text="Completely unmatched.", rel_delta=8, energy_delta=0, next=nil }} },

	{ id="sam_fun_b", speaker="Sam", text="It's a compliment! I have high standards for fun. You cleared them easily.",
	  choices={{ text="I'll take it!", rel_delta=6, energy_delta=0, next=nil }} },

	{ id="sam_buddy_a", speaker="Sam", text="Exactly the energy. Official adventure logged. First one: wherever we go next.",
	  choices={{ text="Can't wait.", rel_delta=8, energy_delta=0, next=nil }} },

	{ id="sam_buddy_b", speaker="Sam", text="…I'm making you a badge. Give me like a week.",
	  choices={{ text="I'm holding you to that.", rel_delta=10, energy_delta=0, next=nil }} },
}
