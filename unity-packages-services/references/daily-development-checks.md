# Daily development checks: unity-packages-services

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect manifest and lockfile, installed Editor and current API before recommending versions; do not upgrade unrelated dependencies.
- Keep environment/credentials separated; handle initialization failure, auth expiry and service outage.

## Before reporting completion

- [ ] Test cold launch offline, wrong environment, package import and platform build.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-api-networking](../../unity-api-networking/SKILL.md)
- [unity-build-release](../../unity-build-release/SKILL.md)
