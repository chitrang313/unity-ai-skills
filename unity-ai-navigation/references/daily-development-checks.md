# Daily development checks: unity-ai-navigation

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Check agent type, baked surfaces and area masks; validate sampled spawn/destination before setting it.
- Treat pathPending, pathStatus and remainingDistance as separate states; handle partial/invalid paths and stopped agents.

## Before reporting completion

- [ ] Test disconnected areas, dynamic obstacles, spawn off mesh and scene reload.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-npc-behavior](../../unity-npc-behavior/SKILL.md)
- [unity-debugging](../../unity-debugging/SKILL.md)
