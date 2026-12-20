import std;
import business_orders from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let seqs: const i64[2] = [1, 2];
    let curs: const i64[2] = [0, 1];
    let nxts: const i64[4] = [1, 2, 3, 4];
    for si in 0..2 {
        for ci in 0..2 {
            for ni in 0..4 {
                var o = business_orders::OrderState { status: curs[ci], last_seq: 1 };
                let edge_ok = (curs[ci] == 0 && (nxts[ni] == 1 || nxts[ni] == 4)) || (curs[ci] == 1 && (nxts[ni] == 2 || nxts[ni] == 4));
                let exp = seqs[si] > 1 && edge_ok;
                let r = business_orders::transition(o, seqs[si], nxts[ni]);
                let post = if exp { r.rc == 0 && o.status == nxts[ni] } else { r.rc > 0 && o.status == curs[ci] };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
