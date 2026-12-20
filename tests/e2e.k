import std;
import office_page from "..";

fn main() {
    // 10 lines/page, 9 used (rem=1 < widow_min=2) -> push 4-line paragraph to next page
    let r = office_page::paginate(10, 9, 4, 2);
    assert(r.ok && r.pushed_next && r.pages_added == 1 && r.end_used_lines == 4);

    let bad = office_page::paginate(0, 0, 4, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(office_page::page_diagnostic(bad.rc) == "invalid_pagination_metrics");

    let split = office_page::paginate(10, 7, 5, 2);
    assert(split.ok && !split.pushed_next && split.pages_added == 1 && split.end_used_lines == 2);
    assert(office_page::page_diagnostic(0) == "ok");
    assert(office_page::page_diagnostic(1) == "invalid_pagination_metrics");
    assert(office_page::page_diagnostic(99) == "unknown_error");
    let cov_fit = office_page::paginate(10, 2, 4, 2);
    assert(cov_fit.ok && !cov_fit.pushed_next && cov_fit.pages_added == 0 && cov_fit.end_used_lines == 6);
    print("E2E OK");
}
