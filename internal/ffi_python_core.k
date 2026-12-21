namespace ffi_python_core;

import std;

// Simple integer expression evaluator for "a+b" or "a*b"
inline fn eval_simple(code: const u8[:]) -> i64 {
    var a:  i64 = 0;
    var b:  i64 = 0;
    var op: i64 = 0; // 1=+, 2=*
    for i in 0..code.len {
        let ch: i64 = code[i];
        if ch >= 48 && ch <= 57 {
            if op == 0 { a = a * 10 + (ch - 48); }
            else { b = b * 10 + (ch - 48); }
        } else if ch == 43 && op == 0 {
            op = 1;
        } else if ch == 42 && op == 0 {
            op = 2;
        } else {
            return -999999;
        }
    }
    if op == 0 { return a; }
    if op == 1 { return a + b; }
    return a * b;
}
