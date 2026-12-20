import std;
import industry_twin from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let seqs:  const i64[4] = [0, 5, 6, 10];
    let quals: const i64[4] = [0, 1, 2, 0];
    for si in 0..4 {
        for qi in 0..4 {
            var t = industry_twin::TwinState { device_id: 1, last_seq: 5, temp_c: 25, rpm: 1000 };
            let exp = seqs[si] > 5 && quals[qi] == 0;
            let r = industry_twin::snapshot_state(t, seqs[si], 80, 2000, quals[qi]);
            let post = if exp {
                r.rc == 0 && t.last_seq == seqs[si] && t.temp_c == 80
            } else {
                r.rc > 0 && t.last_seq == 5 && t.temp_c == 25
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
