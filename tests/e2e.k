import std;
import industry_twin from "..";

fn main() {
    var t = industry_twin::TwinState { device_id: 7, last_seq: 1, temp_c: 40, rpm: 1500 };
    let r = industry_twin::snapshot_state(t, 2, 42, 1600, 0);
    assert(r.ok && r.seq == 2 && r.temp_c == 42 && t.rpm == 1600);

    let dup = industry_twin::snapshot_state(t, 2, 99, 9999, 0);
    assert(!dup.ok && dup.rc == 1 && t.temp_c == 42);
    assert(industry_twin::twin_diagnostic(dup.rc) == "stale_or_duplicate_sequence");
    print("E2E OK");
}
