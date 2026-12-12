import std;
import collections_heap from "..";

fn main() {
    var h = collections_heap::Heap { .. }; for i in 256 { assert(collections_heap::push(h, 255 - i)); }
    assert(!collections_heap::push(h, -1));
    for i in 256 { let x, ok = collections_heap::pop_min(h); assert(ok && x == i); }
    let x, ok = collections_heap::pop_min(h); assert(!ok && h.n == 0);
    print("E2E OK");
}
