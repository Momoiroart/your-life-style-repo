-- Maya_Dialogue.lua
-- ReplicatedStorage/DialogueTrees/Maya_Dialogue
-- Full dialogue tree for Maya — friendly, outgoing character

-- Root nodes use min_rel/max_rel to pick the right opening based on relationship level.
-- Branch nodes use an `id` field as the branch target.
-- Choices use `next` to reference branch node ids. nil = end conversation.

return {

	-- =============================================
	-- ROOT: Relationship 0–24 (just met)
	-- =============================================
	{
		min_rel = 0,
		max_rel = 24,
		speaker = "Maya",
		text    = "Oh hey! I haven't seen you around before. I'm Maya — I basically know everyone in town!",
		choices = {
			{ text = "Nice to meet you, Maya!", rel_delta = 8, energy_delta = -3, next = "maya_new_a" },
			{ text = "Cool. I'm new here.",      rel_delta = 4, energy_delta = 0,  next = "maya_new_b" },
			{ text = "I'm kind of in a hurry.",  rel_delta = 0, energy_delta = 0,  next = nil },
		},
	},

	-- =============================================
	-- ROOT: Relationship 25–49 (acquaintance)
	-- =============================================
	{
		min_rel = 25,
		max_rel = 49,
		speaker = "Maya",
		text    = "Hey you! I was just about to head to the cafe. Wanna come?",
		choices = {
			{ text = "Sure, sounds fun!",          rel_delta = 8,  energy_delta = -10, next = "maya_cafe_a" },
			{ text = "Maybe later, I'm a bit low on energy.", rel_delta = 2, energy_delta = 0, next = "maya_cafe_b" },
			{ text = "Tell me what's new with you.",          rel_delta = 5, energy_delta = -3, next = "maya_news" },
		},
	},

	-- =============================================
	-- ROOT: Relationship 50–74 (good friend)
	-- =============================================
	{
		min_rel = 50,
		max_rel = 74,
		speaker = "Maya",
		text    = "Ahhh you're here! I literally just thought about you. Do you do that — think about people and then they appear?",
		choices = {
			{ text = "All the time! It's weird.",        rel_delta = 10, energy_delta = -5, next = "maya_friend_a" },
			{ text = "Haha, probably a coincidence.",    rel_delta = 5,  energy_delta = 0,  next = "maya_friend_b" },
			{ text = "What were you thinking about me?", rel_delta = 8,  energy_delta = -3, next = "maya_friend_c" },
		},
	},

	-- =============================================
	-- ROOT: Relationship 75–100 (best friend)
	-- =============================================
	{
		min_rel = 75,
		max_rel = 100,
		speaker = "Maya",
		text    = "MY BESTIE! 🌸 Okay I literally saved you a piece of cake from the cafe. Don't ask how long I was holding it.",
		choices = {
			{ text = "You're the sweetest ever! 💛", rel_delta = 12, energy_delta = 5,  next = "maya_best_a" },
			{ text = "Is the cake okay??",            rel_delta = 8,  energy_delta = 5,  next = "maya_best_b" },
		},
	},

	-- =============================================
	-- BRANCH NODES
	-- =============================================

	{
		id      = "maya_new_a",
		speaker = "Maya",
		text    = "Aww you're so sweet! You're gonna love it here. Oh — if you ever want to explore the town, just find me!",
		choices = {
			{ text = "I will, for sure!", rel_delta = 5, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_new_b",
		speaker = "Maya",
		text    = "That's okay! Everyone starts somewhere. If you need a tour guide — I'm your girl 🌸",
		choices = {
			{ text = "Good to know, thanks.", rel_delta = 3, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_cafe_a",
		speaker = "Maya",
		text    = "Yay!! Okay I'm getting the chocolate croissant. What about you?",
		choices = {
			{ text = "Croissant too!",      rel_delta = 6, energy_delta = 0, next = "maya_cafe_end" },
			{ text = "Just tea for me.",    rel_delta = 4, energy_delta = 0, next = "maya_cafe_end" },
			{ text = "Surprise me!",        rel_delta = 8, energy_delta = 0, next = "maya_cafe_end" },
		},
	},

	{
		id      = "maya_cafe_end",
		speaker = "Maya",
		text    = "Perfect! This is gonna be so fun. You always make the best choices. 💛",
		choices = {
			{ text = "You're too kind!", rel_delta = 4, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_cafe_b",
		speaker = "Maya",
		text    = "No worries! Go rest up. I'll be at the cafe if you change your mind. I'll save your usual spot!",
		choices = {
			{ text = "Thanks, Maya!", rel_delta = 4, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_news",
		speaker = "Maya",
		text    = "Oh SO much! Leo's been painting again — have you seen? And Sam almost started a food fight at the cafe. Classic Sam.",
		choices = {
			{ text = "Leo's painting sounds cool!",   rel_delta = 5, energy_delta = 0, next = nil },
			{ text = "Of COURSE it was Sam. 😄",       rel_delta = 7, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_friend_a",
		speaker = "Maya",
		text    = "Right?! I think it means we're on the same wavelength. Honestly, I'm just glad you're here. 🌸",
		choices = {
			{ text = "Me too, always.", rel_delta = 8, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_friend_b",
		speaker = "Maya",
		text    = "Maybe! Or maybe we're just really in sync. I like to think it's the second one. 😄",
		choices = {
			{ text = "I like that version better too.", rel_delta = 6, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_friend_c",
		speaker = "Maya",
		text    = "Honestly? I was just thinking about how much fun we had last time we hung out. You're good company.",
		choices = {
			{ text = "That really means a lot. 💛", rel_delta = 10, energy_delta = 0, next = nil },
			{ text = "We should do it again soon!", rel_delta = 8,  energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_best_a",
		speaker = "Maya",
		text    = "Okay okay you're the sweetest too!! Now eat the cake before it gets weird 😂🌸",
		choices = {
			{ text = "*takes cake* Best day ever.", rel_delta = 6, energy_delta = 0, next = nil },
		},
	},

	{
		id      = "maya_best_b",
		speaker = "Maya",
		text    = "It's FINE. I kept it in my bag the whole time. Bags are basically refrigerators. Eat it.",
		choices = {
			{ text = "This is the best cake I've ever had.", rel_delta = 8, energy_delta = 0, next = nil },
			{ text = "I trust you. Eating it now.",           rel_delta = 6, energy_delta = 0, next = nil },
		},
	},
}
