-- Leo_Dialogue.lua
-- ReplicatedStorage/DialogueTrees/Leo_Dialogue
-- Dialogue tree for Leo — shy, creative, slow to open up

return {

	-- ROOT: 0–24 (stranger)
	{
		min_rel = 0,
		max_rel = 24,
		speaker = "Leo",
		text    = "Oh— hi. Sorry, I didn't hear you. I was… sketching.",
		choices = {
			{ text = "What are you drawing?",      rel_delta = 8,  energy_delta = -3, next = "leo_drawing_a" },
			{ text = "Sorry to interrupt.",        rel_delta = 3,  energy_delta = 0,  next = "leo_sorry" },
			{ text = "Don't mind me. Keep going.", rel_delta = 5,  energy_delta = 0,  next = "leo_keep" },
		},
	},

	-- ROOT: 25–49 (acquaintance)
	{
		min_rel = 25,
		max_rel = 49,
		speaker = "Leo",
		text    = "Oh, it's you. *small smile* I finished that sketch of the cafe. Want to see?",
		choices = {
			{ text = "Yes! I'd love to see it.", rel_delta = 12, energy_delta = -5, next = "leo_sketch_show" },
			{ text = "Maybe later?",             rel_delta = 2,  energy_delta = 0,  next = "leo_sketch_later" },
		},
	},

	-- ROOT: 50–74 (friend)
	{
		min_rel = 50,
		max_rel = 74,
		speaker = "Leo",
		text    = "Hey. I saved you something. *holds out a small folded drawing* It's, um. It's nothing big.",
		choices = {
			{ text = "Leo! You didn't have to do this.",         rel_delta = 12, energy_delta = 0, next = "leo_gift_a" },
			{ text = "*unfolds it carefully* Oh this is amazing.", rel_delta = 15, energy_delta = 0, next = "leo_gift_b" },
		},
	},

	-- ROOT: 75–100 (trusted friend)
	{
		min_rel = 75,
		max_rel = 100,
		speaker = "Leo",
		text    = "I've been working on something for a while. A series of drawings — of the town. And… you're in a few of them. Is that okay?",
		choices = {
			{ text = "That's the most beautiful thing anyone's ever done for me.", rel_delta = 20, energy_delta = 0, next = "leo_series_a" },
			{ text = "I'm honored. Really.",                                        rel_delta = 15, energy_delta = 0, next = "leo_series_b" },
		},
	},

	-- BRANCH NODES

	{
		id      = "leo_drawing_a",
		speaker = "Leo",
		text    = "Just… the town. I like drawing things before they change. Places feel different in the morning than the evening.",
		choices = {
			{ text = "That's a really beautiful way to see the world.", rel_delta = 10, energy_delta = 0, next = nil },
			{ text = "Does much change around here?",                   rel_delta = 5,  energy_delta = 0, next = "leo_change" },
		},
	},

	{
		id      = "leo_change",
		speaker = "Leo",
		text    = "More than you'd think. People do, mostly. I guess that's what I'm really drawing.",
		choices = {
			{ text = "*quietly* Yeah. I think I understand.", rel_delta = 8, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "leo_sorry",
		speaker = "Leo",
		text    = "Oh — no, it's fine. I… actually don't mind. It's nice to have company sometimes.",
		choices = {
			{ text = "I can hang out for a bit if you want.", rel_delta = 8, energy_delta = -5, next = nil },
		},
	},

	{
		id      = "leo_keep",
		speaker = "Leo",
		text    = "...thank you. Most people make me feel like I should explain myself. *goes back to sketching*",
		choices = {
			{ text = "*sits nearby quietly*", rel_delta = 10, energy_delta = -3, next = nil },
		},
	},

	{
		id      = "leo_sketch_show",
		speaker = "Leo",
		text    = "*hands over sketchbook carefully* The light was different that morning. I tried to catch it.",
		choices = {
			{ text = "You caught it. This is incredible.", rel_delta = 12, energy_delta = 0, next = nil },
			{ text = "I can almost feel the warmth from it.", rel_delta = 10, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "leo_sketch_later",
		speaker = "Leo",
		text    = "Oh. Sure. No rush.",
		choices = {
			{ text = "I do actually want to see it — I'm just tired right now.", rel_delta = 4, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "leo_gift_a",
		speaker = "Leo",
		text    = "It's just a sketch. Of the spot where we talked that first time. I don't know, it felt… significant.",
		choices = {
			{ text = "It was significant. To me too.", rel_delta = 12, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "leo_gift_b",
		speaker = "Leo",
		text    = "*soft smile* You can keep it. I'll make more. I always make more when I'm happy.",
		choices = {
			{ text = "You make me want to be someone worth drawing.", rel_delta = 15, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "leo_series_a",
		speaker = "Leo",
		text    = "*exhales* Yeah. I just… you've made this place feel real to me again. In a good way.",
		choices = {
			{ text = "You've done the same for me.", rel_delta = 10, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "leo_series_b",
		speaker = "Leo",
		text    = "*nods quietly* I'll show you when it's finished. It might be a while. I want it to be right.",
		choices = {
			{ text = "Take all the time you need.", rel_delta = 8, energy_delta = 0, next = nil },
		},
	},
}
