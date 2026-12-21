namespace office_page_core;

inline fn ceil_div(a: i64, b: i64) -> i64 {
    if a <= 0 { return 0; }
    return (a + b - 1) / b;
}
