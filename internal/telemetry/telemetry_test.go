package telemetry

import (
	"context"
	"testing"
	"time"
)

func TestCollectorDownDoesNotBlockRecording(t *testing.T) {
	tel, err := New(context.Background(), "test", "http://127.0.0.1:1")
	if err != nil {
		t.Fatal(err)
	}
	defer func() { _ = tel.Shutdown(context.Background()) }()
	ctx, span := tel.Tracer.Start(context.Background(), "test")
	start := time.Now()
	for i := 0; i < 2000; i++ {
		tel.Requests.Add(ctx, 1)
	}
	span.End()
	if elapsed := time.Since(start); elapsed > 250*time.Millisecond {
		t.Fatalf("recording telemetry blocked for %s", elapsed)
	}
}

func TestBucketsAreIncreasingAndResolveTheOverheadBudget(t *testing.T) {
	for name, buckets := range map[string][]float64{"duration": DurationBuckets, "overhead": OverheadBuckets} {
		for i := 1; i < len(buckets); i++ {
			if buckets[i] <= buckets[i-1] {
				t.Fatalf("%s buckets are not strictly increasing at index %d: %v", name, i, buckets)
			}
		}
	}
	// SC-003: p99 overhead must be comparable with 1 ms, so 1 ms has to be a boundary with finer ones below it.
	below := 0
	found := false
	for _, b := range OverheadBuckets {
		if b < 0.001 {
			below++
		}
		if b == 0.001 {
			found = true
		}
	}
	if !found || below < 4 {
		t.Fatalf("overhead buckets must include 1 ms and at least four boundaries below it: %v", OverheadBuckets)
	}
}
