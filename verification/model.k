import std;
import collections_heap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 81 { var h = collections_heap::Heap { .. }; var a: i64[4] = [0; 4]; var code = i;
        for j in 4 { a[j] = code % 3; code /= 3; collections_heap::push(h, a[j]); }
        for j in 5 { var best = 0; for k in 4 { if a[k] < a[best] { best = k; } }
            let x, ok = collections_heap::pop_min(h); law(i * 5 + j, j < 4, ok, if j < 4 { x == a[best] && h.n == 3 - j } else { h.n == 0 }); a[best] = 9; } }
}
