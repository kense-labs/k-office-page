import std;
import office_page from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pl_i in 0..2 {
        for cu_i in 0..4 {
            for pr_i in 0..3 {
                let pl = pl_i * 10;
                let cu = if cu_i == 0 { 0 } else if cu_i == 1 { 5 } else if cu_i == 2 { 9 } else { 12 };
                let pr = if pr_i == 0 { 0 } else if pr_i == 1 { 3 } else { 8 };
                let exp = pl > 0 && cu >= 0 && cu <= pl && pr > 0;
                let r = office_page::paginate(pl, cu, pr, 2);
                let rem = pl - cu;
                let pushed = pr > rem && rem < 2 && cu > 0;
                let post = if exp {
                    r.rc == 0 && r.pushed_next == pushed && r.end_used_lines >= 1 && r.end_used_lines <= pl
                } else {
                    r.rc == 1 && r.end_used_lines == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
