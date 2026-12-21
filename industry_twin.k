namespace industry_twin;

import std;
import .internal.industry_twin_core;

struct TwinState {
    device_id: i64 = 1,
    last_seq:  i64 = 0,
    temp_c:    i64 = 0,
    rpm:       i64 = 0,
}

struct SnapshotResult {
    ok:     bool = false,
    rc:     i64  = 0,
    seq:    i64  = 0,
    temp_c: i64  = 0,
    rpm:    i64  = 0,
}

inline fn twin_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "stale_or_duplicate_sequence"; }
    return "bad_telemetry_quality_rejected";
}

inline fn snapshot_state(twin: TwinState&, seq: i64, temp_c: i64, rpm: i64, quality: i64) -> SnapshotResult {
    if seq <= twin.last_seq {
        return SnapshotResult { ok: false, rc: 1, seq: twin.last_seq, temp_c: twin.temp_c, rpm: twin.rpm };
    }
    if !industry_twin_core::quality_is_good(quality) {
        return SnapshotResult { ok: false, rc: 2, seq: twin.last_seq, temp_c: twin.temp_c, rpm: twin.rpm };
    }
    twin.last_seq = seq;
    twin.temp_c = temp_c;
    twin.rpm = rpm;
    return SnapshotResult { ok: true, rc: 0, seq: seq, temp_c: temp_c, rpm: rpm };
}
