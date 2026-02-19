# Roblox Studio Explorer Folder Structure

Replicate this in your Studio Explorer panel exactly as shown.
Full setup instructions are in `/docs/ROBLOX_SETUP.md`.

```
YourLifeStyle.rbxl
│
├── StarterGui/
│   ├── MainMenuGui (ScreenGui)
│   ├── HUDGui (ScreenGui)
│   ├── DialogueGui (ScreenGui)
│   └── ActivityMenuGui (ScreenGui)
│
├── StarterPlayerScripts/
│   ├── DialogueClient (LocalScript)
│   ├── HUDClient (LocalScript)
│   └── DayCycleClient (LocalScript)
│
├── ServerScriptService/
│   ├── GameManager (Script)
│   ├── DataManager (ModuleScript)
│   ├── NPCManager (Script)
│   └── EventManager (ModuleScript)
│
├── ReplicatedStorage/
│   ├── RemoteEvents/ (Folder)
│   │   ├── StartDialogue (RemoteEvent)
│   │   ├── ChoiceMade (RemoteEvent)
│   │   ├── DialogueNodeSent (RemoteEvent)
│   │   ├── DialogueEnded (RemoteEvent)
│   │   ├── ActivitySelected (RemoteEvent)
│   │   ├── DayEnded (RemoteEvent)
│   │   ├── StateUpdated (RemoteEvent)
│   │   └── RandomEventTriggered (RemoteEvent)
│   └── DialogueTrees/ (Folder)
│       ├── Maya_Dialogue (ModuleScript)
│       ├── Leo_Dialogue (ModuleScript)
│       ├── Sam_Dialogue (ModuleScript)
│       └── MrsChen_Dialogue (ModuleScript)
│
└── Workspace/
    ├── HomeLocation (Folder → your parts go here)
    ├── CafeLocation (Folder → Phase 2)
    └── NPCs/ (Folder)
        ├── Maya (Model)
        ├── Leo (Model)
        ├── Sam (Model)
        └── MrsChen (Model)
```
