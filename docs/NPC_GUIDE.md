# NPC Writing Guide — Your Life Style

## Character Profiles

### Maya — Friendly, Outgoing
- Talks first, thinks second
- Uses exclamation points and filler words ("literally", "basically")
- Makes the player feel seen and welcomed
- Likes: compliments, hanging out, being included
- Voice example: "I literally just thought about you! Okay that sounds weird but it's a compliment I promise"

### Leo — Shy, Creative
- Speaks quietly, in short sentences
- Never overexplains — leaves things unsaid
- Rewards players who choose the quieter, patient options
- Likes: art, quiet company, being understood without pressure
- Voice example: "It's just a sketch. Of, um. The morning. Never mind."

### Sam — Funny, Energetic
- Always has a plan (often chaotic)
- Speaks in all-caps sometimes
- Makes the player feel like an adventure partner
- Likes: jokes, exploring, doing things impulsively
- Voice example: "Okay HEAR ME OUT. It's not illegal. Probably."

### Mrs. Chen — Wise, Warm
- Speaks carefully, with weight
- Rewards players who work hard and show up consistently
- Gives advice that feels earned, not preachy
- Likes: hard work, tea, honesty, effort over results
- Voice example: "Uncertainty means you're paying attention."

---

## Writing Good Dialogue Choices

### ✅ Do
- Give choices distinct personalities — not just agree/disagree
- Make all choices feel valid (no obvious "right" answer)
- Reflect the NPC's personality in how they respond to each choice
- Let silence or restraint be a valid option

### ❌ Don't
- Write choices that are clearly "good" vs "bad"
- Use generic filler like "Interesting." or "Okay."
- Repeat the same phrasing across multiple NPCs
- Make dialogue too long — kids will skip it

---

## Dialogue Node Format

```lua
{
  id      = "unique_id",      -- required for branch targets
  min_rel = 0,                -- root nodes only
  max_rel = 24,               -- root nodes only
  speaker = "Maya",
  text    = "What they say",
  choices = {
    {
      text         = "Player's reply",
      rel_delta    = 5,        -- relationship change
      energy_delta = -3,       -- energy change (0 if none)
      next         = "node_id" -- nil to end conversation
    }
  }
}
```

## Relationship Tiers & Tone
| Tier | Range | Tone |
|---|---|---|
| Stranger | 0–24 | Polite, curious, a little guarded |
| Acquaintance | 25–49 | Warmer, starting to share things |
| Friend | 50–74 | Comfortable, inside jokes, real talk |
| Best Friend | 75–100 | Fully open, emotional moments, loyalty |
