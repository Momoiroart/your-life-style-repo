# 🌸 Your Life Style

> *A cozy slice-of-life Roblox game where relationships matter and every conversation counts.*

[![Status](https://img.shields.io/badge/status-in%20development-blueviolet?style=flat-square)](.)
[![Engine](https://img.shields.io/badge/engine-Roblox%20Studio-red?style=flat-square)](https://www.roblox.com/create)
[![Language](https://img.shields.io/badge/language-Luau-blue?style=flat-square)](https://luau-lang.org/)
[![Phase](https://img.shields.io/badge/phase-1%20%E2%80%94%20Foundation-pink?style=flat-square)](.)

---

## 🖼️ Preview

<!-- TODO: Add game screenshots or concept art here -->
_[Game screenshots coming soon as development progresses!]_

**What to expect:**
- 🏡 Cozy town environment
- 💬 NPC dialogue system
- ❤️ Relationship tracking UI
- ⚡ Energy management HUD

---

## 📖 About

**Your Life Style** is a lightweight, kid-friendly Roblox experience built around meaningful NPC dialogue, relationship-building, and daily routine. Players wake up, choose activities, talk to characters, and watch friendships grow — all in a relaxed 10–15 minute session.

No inventory. No combat. No grinding. Just vibes, conversations, and cozy progression.

---

## 🗂️ Repository Structure

```
your-life-style/
│
├── 📁 src/                        ← All Luau source scripts
│   ├── client/                    ← LocalScripts (run on player's device)
│   │   ├── DialogueClient.lua     ← Renders dialogue UI + handles choices
│   │   ├── HUDClient.lua          ← Updates energy bar & relationship display
│   │   └── DayCycleClient.lua     ← Time-of-day UI + sleep prompt
│   │
│   ├── server/                    ← Scripts (run on server)
│   │   ├── GameManager.lua        ← Core game state management
│   │   ├── DataManager.lua        ← DataStoreService save/load
│   │   ├── NPCManager.lua         ← NPC behavior + ProximityPrompt logic
│   │   └── EventManager.lua       ← Random event triggers
│   │
│   └── shared/                    ← ModuleScripts (used by both sides)
│       ├── dialogue/              ← NPC dialogue trees
│       │   ├── Maya_Dialogue.lua
│       │   ├── Leo_Dialogue.lua
│       │   ├── Sam_Dialogue.lua
│       │   └── MrsChen_Dialogue.lua
│       └── remote-events/
│           └── RemoteConfig.lua   ← RemoteEvent name registry
│
├── 📁 site/                       ← Project website files
│   ├── index.html                 ← Interactive showcase / game demo
│   ├── planning.html              ← Dev planning dashboard (checkboxes + progress)
│   └── flowchart.html             ← Visual project flowchart
│
├── 📁 docs/                       ← Documentation
│   ├── GAME_DESIGN.md             ← Full game design document
│   ├── NPC_GUIDE.md               ← How to write NPC dialogue trees
│   ├── DATASTORE_SCHEMA.md        ← Save data format reference
│   └── ROBLOX_SETUP.md            ← Studio setup walkthrough
│
├── 📁 assets/                     ← Non-script project assets
│   ├── sounds/                    ← Audio file references / credits
│   └── ui/                        ← UI mockups and icon references
│
├── 📁 roblox-studio-setup/        ← Studio config helpers
│   └── folder-structure.md        ← How to replicate this in Studio Explorer
│
├── .gitignore
├── CHANGELOG.md
├── CONTRIBUTING.md
└── README.md                      ← You are here
```

---

## 🎮 Gameplay Loop

```
Wake Up → Pick Activity → Talk to NPC(s) → See Results → Sleep → New Day
```

Each loop takes ~10–15 minutes. Progress is saved automatically via DataStoreService.

---

## 🧩 Core Systems

| System | Description | Script |
|---|---|---|
| **Dialogue Trees** | 2–3 choices per node, relationship-aware branching | `shared/dialogue/` |
| **Relationship Meter** | 0–100 per NPC, unlocks at 25/50/75/100 | `server/NPCManager.lua` |
| **Energy System** | Starts at 100/day, activities drain/restore it | `server/GameManager.lua` |
| **Day Cycle** | Morning → Afternoon → Evening → Night → Sleep | `client/DayCycleClient.lua` |
| **Save/Load** | Per-player DataStore, auto-saves on sleep | `server/DataManager.lua` |
| **Random Events** | 30% chance on Explore, dialog-only | `server/EventManager.lua` |

---

## 👥 NPC Roster

| Character | Personality | Starting Relationship | Likes |
|---|---|---|---|
| 👧 **Maya** | Friendly, outgoing | 30 / 100 | Compliments, hanging out |
| 🎨 **Leo** | Shy, creative | 10 / 100 | Quiet moments, art |
| 😄 **Sam** | Funny, energetic | 20 / 100 | Jokes, adventures |
| 🍵 **Mrs. Chen** | Wise, helpful | 40 / 100 | Hard work, tea |

---

## 🗓️ Development Roadmap

### ✅ Phase 1 — Foundation (Week 1–2)
- [ ] Main menu + player name entry
- [ ] Home location in Studio
- [ ] Maya NPC with 3 dialogue trees
- [ ] Basic dialogue system (client ↔ server)
- [ ] Day/night cycle + sleep button
- [ ] Energy bar HUD

### 🔄 Phase 2 — Core Loop (Week 2–3)
- [ ] Activity selection menu (Study, Hang Out, Rest, Explore)
- [ ] All 4 NPCs with unique dialogue trees
- [ ] Relationship meters (visual + functional)
- [ ] Energy costs per activity
- [ ] DataStoreService save/load
- [ ] Cafe / Town Square location

### 🎀 Phase 3 — Polish (Week 3–4)
- [ ] Random events (3–5 types)
- [ ] NPC preference system
- [ ] Background music + ambient SFX
- [ ] Relationship threshold unlock dialogue
- [ ] Bug fix + balance sweep
- [ ] Playtest with 3+ testers

---

## 🚀 Getting Started

### Prerequisites
- [Roblox Studio](https://www.roblox.com/create) installed
- Basic understanding of Luau scripting

### Setup
1. Clone this repo:
   ```bash
   git clone https://github.com/YOUR_USERNAME/your-life-style.git
   cd your-life-style
   ```
2. Open Roblox Studio and create a new **Baseplate** project
3. Follow [`docs/ROBLOX_SETUP.md`](docs/ROBLOX_SETUP.md) to replicate the Explorer folder structure
4. Copy scripts from `src/` into their respective Studio locations
5. Hit **Play** and test Phase 1 features

### Project Site
Open `site/index.html` in your browser for the interactive showcase.  
Open `site/planning.html` to track dev progress with live checkboxes.  
Open `site/flowchart.html` to visualize the full project architecture.

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Game Engine | Roblox Studio |
| Language | Luau (Lua 5.1 dialect) |
| Data Persistence | DataStoreService |
| Client/Server Sync | RemoteEvents & RemoteFunctions |
| NPC Logic | ModuleScripts (dialogue tables) |
| UI Framework | ScreenGui + LocalScript |
| Audio | SoundService (royalty-free) |

---

## 📐 Scope Rules

**Must Ship:** 3–4 NPCs, dialogue with choices, relationship tracking, activity selection, day/night cycle, save/load

**Nice to Have:** Random events, achievements, background music, NPC gift system

**Cut Entirely:** Inventory, crafting, combat, multiplayer, monetization, complex animations

---

## 🏷️ GitHub Topics

**Recommended topics for this repository:**
`roblox` `roblox-studio` `luau` `game-development` `npc-ai` `dialogue-system` `relationship-sim` `slice-of-life` `cozy-game` `kid-friendly`

Add these topics via: **Settings** → **Topics** → Enter keywords

---

## 🤝 Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for guidelines on writing dialogue trees, reporting bugs, and submitting pull requests.

---

## 📄 License

This project is for educational and personal use. All assets are original or sourced from royalty-free libraries.

---

> **The Golden Rule:** A small, polished game kids love beats a bloated project that never ships.  
> One location. Four NPCs. Real choices. Replayability through relationships — not grinding. 🌸
