namespace collections_heap;

import std;

struct Heap { a: i64[256] = [0; 256], n: i64 = 0 }
fn push(h: Heap&, x: i64) -> bool {
    if h.n == 256 { return false; }
    var i = h.n; h.n += 1;
    while i > 0 { let p = (i - 1) / 2; if h.a[p] <= x { break; } h.a[i] = h.a[p]; i = p; }
    h.a[i] = x; return true;
}
fn pop_min(h: Heap&) -> i64, bool {
    if h.n == 0 { return 0, false; }
    let result = h.a[0]; h.n -= 1; let x = h.a[h.n];
    var i = 0;
    while 2 * i + 1 < h.n {
        var c = 2 * i + 1;
        if c + 1 < h.n && h.a[c + 1] < h.a[c] { c += 1; }
        if x <= h.a[c] { break; }
        h.a[i] = h.a[c]; i = c;
    }
    h.a[i] = x; return result, true;
}
fn heap_diagnostic(h: Heap&) -> const u8[:] { if h.n == 0 { return "empty"; } if h.n == 256 { return "full"; } return ""; }
