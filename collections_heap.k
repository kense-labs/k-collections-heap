namespace collections_heap;

import std;

struct Heap { a: i64[256] = [0; 256], n: i64 = 0 }
inline fn push(h: Heap&, x: i64) -> bool {
    if h.n == 256 { return false; }
    var i = h.n; h.n += 1;
    while i > 0 { let p = (i - 1) >> 1; let pv = h.a[p & 255]; if pv <= x { break; } h.a[i & 255] = pv; i = p; }
    h.a[i & 255] = x; return true;
}
inline fn peek_min(h: Heap&) -> i64, bool {
    if h.n == 0 { return 0, false; }
    return h.a[0], true;
}
inline fn pop_min(h: Heap&) -> i64, bool {
    if h.n == 0 { return 0, false; }
    let result = h.a[0];
    let n = (h.n - 1) & 255; h.n = n; let x = h.a[n];
    var i = 0;
    while (i << 1) + 1 < n {
        var c = (i << 1) + 1;
        if c + 1 < n && h.a[(c + 1) & 255] < h.a[c & 255] { c += 1; }
        let cv = h.a[c & 255];
        if x <= cv { break; }
        h.a[i & 255] = cv; i = c;
    }
    h.a[i & 255] = x; return result, true;
}
inline fn replace_min(h: Heap&, x: i64) -> i64, bool {
    if h.n == 0 { return 0, false; }
    let result = h.a[0];
    let n = h.n;
    var i = 0;
    while (i << 1) + 1 < n {
        var c = (i << 1) + 1;
        if c + 1 < n && h.a[(c + 1) & 255] < h.a[c & 255] { c += 1; }
        let cv = h.a[c & 255];
        if x <= cv { break; }
        h.a[i & 255] = cv; i = c;
    }
    h.a[i & 255] = x; return result, true;
}
inline fn len(h: Heap&) -> i64 { return h.n; }
inline fn is_empty(h: Heap&) -> bool { return h.n == 0; }
inline fn clear(h: Heap&) { h.n = 0; }
inline fn heap_diagnostic(h: Heap&) -> const u8[:] { if h.n == 0 { return "empty"; } if h.n == 256 { return "full"; } return ""; }
