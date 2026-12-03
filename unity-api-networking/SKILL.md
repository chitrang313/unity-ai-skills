---
name: unity-api-networking
description: >
  Use for UnityWebRequest, HTTP/REST, JSON APIs, authentication, API clients, uploads/downloads, cancellation, request retries and backend error handling. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity REST API and HTTP Networking

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Inspect existing networking and serializer dependencies; use UnityWebRequest or the established compatible client. Confirm WebGL CORS and platform TLS constraints.
2. Create typed request/response DTOs and map transport results, status codes, malformed payloads and domain errors separately. Use JSON serialization compatible with project and IL2CPP/AOT.
3. Set a bounded timeout; dispose request and handlers according to ownership; cancel or abort on lifecycle end and prevent late UI updates. Create a new request per attempt.
4. Retry only transient, safe operations with capped backoff/jitter and Retry-After where applicable. For writes, require a server-supported idempotency key or explicit reconciliation before retrying.
5. Keep tokens out of logs and source; use HTTPS, approved credential storage and server-side authorization. Coordinate token refresh to avoid concurrent refresh storms.
6. Expose progress/error state without coupling API code to views. Limit concurrency and payload size; validate untrusted data and provide offline fallback where designed.

## Correctness patterns

### 401 response
- **WRONG:** Retry each request forever with the expired token.
- **RIGHT:** Perform a bounded coordinated refresh and retry only when permitted; otherwise surface sign-in state.

### Timeout after purchase/write
- **WRONG:** Retry may duplicate an already committed server action.
- **RIGHT:** Use idempotency or query operation status before resubmission.

### Cancellation
- **WRONG:** Aborted request callback touches a destroyed MonoBehaviour.
- **RIGHT:** Enforce owner cancellation, generation checks and main-thread UI updates.

## Verification checklist

- [ ] Mock 200, 400, 401, 403, 429, 500, invalid JSON and timeout.
- [ ] Verify cancellation, scene unload, concurrent requests, duplicate write protection and token redaction.
- [ ] Test actual platform build and CORS if applicable.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-internet-connectivity](../unity-internet-connectivity/SKILL.md)
- [unity-async-patterns](../unity-async-patterns/SKILL.md)
- [unity-testing](../unity-testing/SKILL.md)
- [unity-mobile-lifecycle](../unity-mobile-lifecycle/SKILL.md)

## Official references

- https://docs.unity3d.com/ja/6000.0/ScriptReference/Networking.UnityWebRequest.html
- https://docs.unity3d.com/cn/6000.0/ScriptReference/Networking.UnityWebRequest.SendWebRequest.html
