---
name: unity-internet-connectivity
description: >
  Use for internet checks, offline popups, reconnect, airplane mode, Wi-Fi/mobile switching, connectivity state, health probes and online-only features on Android, iOS, desktop or WebGL. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Internet Connectivity and Offline State

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Treat Application.internetReachability as a coarse network hint, not evidence of internet or backend reachability. Define what service each online feature actually requires.
2. Use one shared connectivity coordinator with Unknown, Checking, Online, Offline and ServiceUnavailable states or equivalent; distinguish authentication/service errors from loss of network.
3. Probe an HTTPS endpoint owned by the service with timeout and a known expected response; detect unexpected redirect/content where supported. Never bypass certificate validation.
4. Use one in-flight probe, cancel or ignore stale generations, debounce changes, use bounded exponential backoff with jitter and avoid request storms. Trigger a fresh probe on resume and meaningful demand.
5. Keep cached/offline gameplay available if product permits. Publish state transitions only when state changes; popup presentation subscribes to state and does not own the network loop.
6. Do not equate Wi-Fi availability, DNS success, captive-portal response or a third-party website with authenticated game API health. Avoid battery-heavy polling and log only non-sensitive diagnostics.

## Correctness patterns

### Connected Wi-Fi without internet
- **WRONG:** Reachability reports a network route yet the API is unreachable.
- **RIGHT:** Use service-specific probes and clear state semantics.

### Server outage
- **WRONG:** Every 5xx opens a no-internet popup.
- **RIGHT:** Display service unavailable separately when a valid HTTP response indicates a server problem.

### Fast reconnect
- **WRONG:** Old timeout overrides a more recent successful check.
- **RIGHT:** Use cancellation/generation IDs and only publish the newest result.

## Verification checklist

- [ ] Airplane mode, Wi-Fi without internet, captive portal, DNS failure, timeout, 503 and recovery.
- [ ] Rapid Wi-Fi/mobile transitions, resume after background, scene reload, multiple subscribers.
- [ ] Verify no repeated popup or overlapping probes; test real devices and WebGL CORS if targeted.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-api-networking](../unity-api-networking/SKILL.md)
- [unity-mobile-lifecycle](../unity-mobile-lifecycle/SKILL.md)
- [unity-ugui](../unity-ugui/SKILL.md)
- [unity-async-patterns](../unity-async-patterns/SKILL.md)

## Official references

- https://docs.unity3d.com/6000.3/Documentation/ScriptReference/Application-internetReachability.html
- https://docs.unity3d.com/ja/6000.0/ScriptReference/Networking.UnityWebRequest.html
