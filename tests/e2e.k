import std;
import widgets_combo from "..";

fn main() {
    let r = widgets_combo::filter_choices(false, "kense-ui", "kense");
    assert(r.ok && r.matched && r.matched_len == 5);

    let e = widgets_combo::filter_choices(true, "kense-ui", "k");
    assert(!e.ok && e.rc == 1);
    assert(widgets_combo::combo_diagnostic(e.rc) == "combo_disabled");

    let miss = widgets_combo::filter_choices(false, "abc", "abcd");
    assert(miss.ok && !miss.matched && miss.matched_len == 0);
    assert(widgets_combo::combo_diagnostic(0) == "ok");
    assert(widgets_combo::combo_diagnostic(1) == "combo_disabled");
    assert(widgets_combo::combo_diagnostic(2) == "empty_choice_item");
    assert(widgets_combo::combo_diagnostic(99) == "unknown_error");
    let cov_r_1 = widgets_combo::filter_choices(false, "", "kense");
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
