# Game Design Document — Your Life Style

## Overview
**Your Life Style** is a cozy slice-of-life Roblox game for kids. Players spend time in a small neighborhood, building friendships with NPCs through daily choices and conversations.

## Core Loop
```
Wake Up → Pick Activity → Talk to NPC(s) → See Results → Sleep → New Day
```
Each full loop: ~10–15 minutes.

## Player Experience Goals
- Kids feel like their choices matter
- NPCs feel like real friends, not quest dispensers
- Replaying feels rewarding (new dialogue unlocks)
- No failure state — just different paths

## Mechanics

### Energy System
- Start each day at 100 energy
- Activities drain or restore energy
- At 0 energy, only Rest is available
- Resets to 100 each morning

| Activity | Energy | Primary Effect |
|---|---|---|
| Study / Work | -20 | Boosts Mrs. Chen dialogue options |
| Hang Out | -15 | +relationship with nearby NPC |
| Rest | +30 | Restore energy |
| Explore | -10 | 30% random event chance |

### Relationship System
- 0–100 score per NPC
- Saved via DataStoreService per player UserId
- Dialogue root node chosen by relationship tier
- Unlock thresholds: 25, 50, 75, 100

### Dialogue Trees
- 2–3 choices per node
- Stored as Luau tables in ModuleScripts
- Each choice has: rel_delta, energy_delta, next node id
- Root nodes use min_rel/max_rel for tier selection

### Random Events (Phase 3)
- Triggered 30% of the time on Explore
- Types: NPC gift, shared moment, mystery note, surprise weather
- All dialogue-only — no item logic needed

## Locations
| Location | Phase | Activities |
|---|---|---|
| Home | 1 | Wake up, Rest, Study |
| Cafe / Town Square | 2 | Hang Out, Explore |

## NPCs
See NPC_GUIDE.md for full personality details and dialogue writing tips.

## What Success Looks Like
- ✅ Players complete one full day under 15 minutes
- ✅ NPCs respond differently to choices
- ✅ Players feel progression day-over-day
- ✅ Three testers play 20+ mins without prompting and want to return
