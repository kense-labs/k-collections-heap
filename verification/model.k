import std;
import collections_heap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 81 {
        var h = collections_heap::Heap { .. }; var a: i64[4] = [0; 4]; var code = i;
        for j in 4 { a[j] = code % 3; code /= 3; collections_heap::push(h, a[j]); }
        for j in 5 {
            var best = 0; for k in 4 { if a[k] < a[best] { best = k; } }
            let pk, pok = collections_heap::peek_min(h);
            let x, ok = collections_heap::pop_min(h);
            var post = false;
            if j < 4 {
                post = pok && pk == a[best] && x == a[best] && collections_heap::len(h) == 3 - j;
            } else {
                let empty_ok = !pok && collections_heap::is_empty(h);
                collections_heap::push(h, 1);
                collections_heap::push(h, 3);
                let old, rok = collections_heap::replace_min(h, 5);
                let pk2, pok2 = collections_heap::peek_min(h);
                collections_heap::clear(h);
                post = empty_ok && rok && old == 1 && pok2 && pk2 == 3 && collections_heap::is_empty(h);
            }
            law(i * 5 + j, j < 4, ok, post);
            a[best] = 9;
        }
    }
}
