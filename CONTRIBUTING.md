# Contributing to Your Life Style

Thanks for helping build this cozy world! 🌸

## How to Contribute

### Adding NPC Dialogue
1. Open the relevant file in `src/shared/dialogue/`
2. Follow the table format already established
3. Test your dialogue in Studio before submitting
4. Submit a pull request with a short description of the new tree

### Dialogue Tree Format
```lua
-- Each node is a table entry
{
  id = "unique_node_id",       -- optional, for branching targets
  speaker = "Maya",
  text = "What she says here",
  choices = {
    {
      text = "Player response",
      rel_delta = 5,           -- relationship change (+/-)
      energy_delta = -3,       -- energy change (+/-)
      next = "target_node_id"  -- nil = ends conversation
    }
  }
}
```

### Reporting Bugs
Open a GitHub Issue with:
- What you expected to happen
- What actually happened
- Steps to reproduce

### Scope Reminder
Before adding features, check the scope rules in README.md.  
When in doubt: **keep it simple, ship it sooner.** 🚀
