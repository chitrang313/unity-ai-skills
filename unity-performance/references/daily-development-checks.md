# Daily development checks: unity-performance

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Measure baseline on target hardware with representative workload; distinguish CPU, GPU, memory and I/O bottlenecks.
- Optimize measured hot paths; bound pools/caches and avoid sacrificing correctness for speculative micro-optimization.

## Before reporting completion

- [ ] Compare frame time percentiles, allocation and memory after repeated sessions under same conditions.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-object-pooling](../../unity-object-pooling/SKILL.md)
- [unity-debugging](../../unity-debugging/SKILL.md)
