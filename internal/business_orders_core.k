namespace business_orders_core;

import std;

inline fn allowed_edge(cur: i64, next_s: i64) -> bool {
    if cur == 0 && (next_s == 1 || next_s == 4) { return true; }
    if cur == 1 && (next_s == 2 || next_s == 4) { return true; }
    if cur == 2 && next_s == 3 { return true; }
    return false;
}
