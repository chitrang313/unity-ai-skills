# Daily development checks: unity-multiplayer

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect installed NGO version and transport; prefer universal Rpc for new compatible code, keep legacy attributes only for compatibility.
- Validate ownership and client requests server-side; design reconnect/late-join and despawn paths explicitly.

## Before reporting completion

- [ ] Test dedicated server and host separately, latency/loss, late join and malformed requests.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-api-networking](../../unity-api-networking/SKILL.md)
- [unity-debugging](../../unity-debugging/SKILL.md)
