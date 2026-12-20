import std;
import business_orders from "..";

fn main() {
    var o = business_orders::OrderState { status: 0, last_seq: 0 };
    assert(business_orders::transition(o, 1, 1).ok);
    assert(business_orders::transition(o, 2, 2).ok);
    assert(business_orders::transition(o, 3, 3).ok);

    let rep = business_orders::transition(o, 3, 4);
    assert(!rep.ok && rep.rc == 1 && o.status == 3);
    assert(business_orders::orders_diagnostic(rep.rc) == "replayed_order_event_seq");

    let ill = business_orders::transition(o, 4, 4);
    assert(!ill.ok && ill.rc == 2 && o.status == 3);
    assert(business_orders::orders_diagnostic(0) == "ok");
    assert(business_orders::orders_diagnostic(2) == "illegal_order_state_transition");
    print("E2E OK");
}
