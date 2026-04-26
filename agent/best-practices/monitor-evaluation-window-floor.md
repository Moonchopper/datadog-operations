# Monitor evaluation window must be ≥ 5 minutes unless justified

## Principle
A monitor's evaluation window (the duration over which the metric is
aggregated) should be at least 5 minutes.

## Rationale
Sub-5-minute windows produce noisy alerts on transient spikes that
self-heal before a human can act. The 5-minute floor is the smallest
window that consistently produces actionable signal for most workloads.

## When an exception is justified
- Latency or availability SLOs with sub-minute objectives.
- Security or fraud-detection monitors where minutes of delay are unacceptable.

## How to check a draft
Inspect the proposed evaluation window in the monitor's `query`. If it
is less than `5m`, ask the user whether either of the carve-outs above
applies. If not, suggest `5m`.
