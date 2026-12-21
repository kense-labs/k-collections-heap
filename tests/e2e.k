import std;
import collections_heap from "..";

fn main() {
    var h = collections_heap::Heap { .. };
    assert(collections_heap::is_empty(h) && collections_heap::len(h) == 0);
    let _, pok0 = collections_heap::peek_min(h); assert(!pok0);
    let _, rok0 = collections_heap::replace_min(h, 5); assert(!rok0);
    for i in 256 { assert(collections_heap::push(h, 255 - i)); }
    assert(!collections_heap::is_empty(h) && collections_heap::len(h) == 256);
    assert(!collections_heap::push(h, -1));
    let pk, pok = collections_heap::peek_min(h); assert(pok && pk == 0);
    let old, rok = collections_heap::replace_min(h, 0); assert(rok && old == 0);
    for i in 256 { let x, ok = collections_heap::pop_min(h); assert(ok && x == i); }
    let x, ok = collections_heap::pop_min(h); assert(!ok && h.n == 0);
    collections_heap::push(h, 42);
    collections_heap::clear(h);
    assert(collections_heap::is_empty(h));
    print("E2E OK");
}
