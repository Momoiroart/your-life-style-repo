# DataStore Schema — Your Life Style

DataStore name: `YourLifeStyle_v1`  
Key format: `player_{UserId}`

## Saved Data Structure

```lua
{
  playerName    = "string",   -- name chosen at start
  currentDay    = 1,          -- integer, increments on sleep
  totalPlaytime = 0,          -- seconds, tracked server-side
  relationships = {
    Maya    = 30,             -- integer 0–100
    Leo     = 10,
    Sam     = 20,
    MrsChen = 40,
  },
  unlockedEvents = {          -- array of event ids triggered
    "MayaGift",
    "LeoArt",
  },
}
```

## Notes
- Energy is NOT saved — always resets to 100 on login/new day
- Time-of-day is NOT saved — always starts at Morning
- DataStore version suffix (`_v1`) should increment if schema changes
- Use `UpdateAsync` not `SetAsync` to prevent race conditions
- Always merge with DEFAULT_DATA on load to handle new fields

## Retry Policy
DataManager retries saves up to 3 times with 2s delays before giving up.
Warn the player if all attempts fail (future: show UI toast).
