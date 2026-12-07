# 0010. Gateway overhead histograms with explicit buckets, excluding upstream time

- Status: accepted
- Date: 2026-12-06
- Deciders: maintainer (fix the measurement in feature 003); bucket layout by agent

## Context and problem statement

SC-003 budgets passthrough gateway overhead at p99 ≤ 1 ms, and FR-009 defines overhead as time not
spent waiting for the upstream. The first `e2e-local` run of the overhead check reported p99 4.95 s
for every run, for two reasons:

- The histograms set no bucket boundaries, so the OpenTelemetry SDK used its defaults
  (0, 5, 10, 25, … intended for milliseconds). With values in seconds every sample fell in
  (0, 5], and `histogram_quantile(0.99, …)` interpolated 0.99 × 5 s.
- The request phase was recorded after `client.Forward` returned, and the non-streaming response
  phase started before the upstream body was read, so both included upstream time.

## Considered options

1. Record in milliseconds and keep the default buckets.
2. Keep seconds (Prometheus base unit) and pass explicit bucket boundaries on each histogram.
3. Configure boundaries with an SDK view in the meter provider.

## Decision outcome

Chosen option: 2, because it keeps the metric names and unit that dashboards, alerts and the
overhead check already use, and the boundaries sit next to the instrument they describe.

- `tollgate_request_duration_seconds`: 5 ms to 120 s.
- `tollgate_gateway_overhead_seconds` and `tollgate_stage_duration_seconds`: 10 µs to 100 ms, with
  boundaries at 0.5, 0.75 and 1 ms so the 1 ms budget is resolvable.
- The request phase is recorded before the upstream call; the non-streaming response phase starts
  after the upstream body is read.

### Consequences

- Good: overhead p99 reflects time inside the gateway and can be compared with SC-003.
- Bad: changing buckets later changes the series layout; dashboards that use `le` must follow.
- Follow-up or measurement: `scripts/overhead-check.sh` reads the p99 from the cumulative buckets
  after Prometheus has scraped every recorded sample.

## More information

- `specs/003-local-stack/spec.md` FR-009, SC-003.
- OpenTelemetry metrics SDK default explicit bucket boundaries:
  <https://opentelemetry.io/docs/specs/otel/metrics/sdk/#explicit-bucket-histogram-aggregation>
