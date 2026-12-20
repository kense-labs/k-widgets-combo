import std;
import widgets_combo from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dis in 0..2 {
        for it_i in 0..3 {
            for q_i in 0..4 {
                let item = if it_i == 0 { "" } else if it_i == 1 { "ab" } else { "alpha" };
                let query = if q_i == 0 { "" } else if q_i == 1 { "a" } else if q_i == 2 { "alp" } else { "z" };
                let exp = dis == 0 && item.len > 0;
                let r = widgets_combo::filter_choices(dis == 1, item, query);
                let exp_m = exp && (q_i == 0 || (it_i == 1 && q_i == 1) || (it_i == 2 && (q_i == 1 || q_i == 2)));
                let post = if exp {
                    r.rc == 0 && r.matched == exp_m && r.matched_len == (if exp_m { query.len } else { 0 })
                } else {
                    r.rc > 0 && !r.matched
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
