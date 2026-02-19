# Roblox Studio Setup Guide — Your Life Style

## Step 1: Create New Project
1. Open Roblox Studio
2. New → **Baseplate** template
3. File → Save As → `YourLifeStyle.rbxl`

## Step 2: Replicate Explorer Structure

Create these folders in the Studio **Explorer** panel:

```
StarterGui/
├── MainMenuGui          ← ScreenGui
├── HUDGui               ← ScreenGui
├── DialogueGui          ← ScreenGui
└── ActivityMenuGui      ← ScreenGui

StarterPlayerScripts/
├── DialogueClient       ← LocalScript
├── HUDClient            ← LocalScript
└── DayCycleClient       ← LocalScript

ServerScriptService/
├── GameManager          ← Script
├── DataManager          ← ModuleScript
├── NPCManager           ← Script
└── EventManager         ← ModuleScript

ReplicatedStorage/
├── RemoteEvents/        ← Folder
│   ├── StartDialogue          ← RemoteEvent
│   ├── ChoiceMade             ← RemoteEvent
│   ├── DialogueNodeSent       ← RemoteEvent
│   ├── DialogueEnded          ← RemoteEvent
│   ├── ActivitySelected       ← RemoteEvent
│   ├── DayEnded               ← RemoteEvent
│   ├── StateUpdated           ← RemoteEvent
│   └── RandomEventTriggered   ← RemoteEvent
└── DialogueTrees/       ← Folder
    ├── Maya_Dialogue          ← ModuleScript
    ├── Leo_Dialogue           ← ModuleScript
    ├── Sam_Dialogue           ← ModuleScript
    └── MrsChen_Dialogue       ← ModuleScript
```

## Step 3: Copy Scripts
Paste the content of each `.lua` file from `src/` into the matching Studio script.

## Step 4: Enable Studio API Access
Go to **File → Game Settings → Security**  
Enable: `Allow Studio Access to API Services` (needed for DataStoreService in Studio testing)

## Step 5: Build Phase 1 Location
1. In **Workspace**, create a folder called `HomeLocation`
2. Add basic building parts (keep it simple — a floor, walls, door)
3. Add an NPC model named `Maya` with a `HumanoidRootPart`
4. Add a `ProximityPrompt` inside Maya's model (ActionText: "Talk")
5. Wire ProximityPrompt.Triggered → fires `StartDialogue` RemoteEvent

## Step 6: Test
Hit **Play** in Studio.  
Verify: Maya's ProximityPrompt appears → dialogue box renders → choices work → energy bar updates.
