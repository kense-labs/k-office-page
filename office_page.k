namespace office_page;

import std;
import .internal.office_page_core;

struct PageBreak {
    ok:             bool = false,
    rc:             i64  = 0,
    pushed_next:    bool = false,
    pages_added:    i64  = 0,
    end_used_lines: i64  = 0,
}

inline fn page_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_pagination_metrics"; }
    return "unknown_error";
}

inline fn paginate(page_lines: i64, cur_used: i64, para_lines: i64, widow_min: i64) -> PageBreak {
    if page_lines <= 0 || cur_used < 0 || cur_used > page_lines || para_lines <= 0 || widow_min < 1 || widow_min > page_lines {
        return PageBreak { ok: false, rc: 1, .. };
    }
    let rem = page_lines - cur_used;
    if para_lines <= rem {
        return PageBreak { ok: true, rc: 0, pushed_next: false, pages_added: 0, end_used_lines: cur_used + para_lines };
    }
    if rem < widow_min && cur_used > 0 {
        let extra = office_page_core::ceil_div(para_lines, page_lines);
        let tail = para_lines % page_lines;
        return PageBreak { ok: true, rc: 0, pushed_next: true, pages_added: extra, end_used_lines: if tail == 0 { page_lines } else { tail } };
    }
    let spill = para_lines - rem;
    let extra = office_page_core::ceil_div(spill, page_lines);
    let tail = spill % page_lines;
    return PageBreak { ok: true, rc: 0, pushed_next: false, pages_added: extra, end_used_lines: if tail == 0 { page_lines } else { tail } };
}
