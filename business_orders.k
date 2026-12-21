namespace business_orders;

import std;
import .internal.business_orders_core;

struct OrderState {
    status:   i64 = 0, // 0=CREATED, 1=PAID, 2=SHIPPED, 3=DELIVERED, 4=CANCELLED
    last_seq: i64 = 0,
}

struct OrderTransition {
    ok:     bool = false,
    rc:     i64  = 0,
    status: i64  = 0,
}

inline fn orders_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "replayed_order_event_seq"; }
    return "illegal_order_state_transition";
}

inline fn transition(ord: OrderState&, event_seq: i64, next_status: i64) -> OrderTransition {
    if event_seq <= ord.last_seq {
        return OrderTransition { ok: false, rc: 1, status: ord.status };
    }
    if !business_orders_core::allowed_edge(ord.status, next_status) {
        return OrderTransition { ok: false, rc: 2, status: ord.status };
    }
    ord.status = next_status;
    ord.last_seq = event_seq;
    return OrderTransition { ok: true, rc: 0, status: ord.status };
}
