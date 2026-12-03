# Daily development checks: unity-lifecycle

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Check Enter Play Mode reload settings and static initialization; avoid relying on same-order Awake across unrelated objects.
- Pair subscriptions and cancellation with actual owner lifetime, including disabled and pooled objects.

## Before reporting completion

- [ ] Test two play sessions, disable/enable, scene unload, duplicate bootstrap and mobile process restart.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-mobile-lifecycle](../../unity-mobile-lifecycle/SKILL.md)
- [unity-object-pooling](../../unity-object-pooling/SKILL.md)
