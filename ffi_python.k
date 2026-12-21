namespace ffi_python;

import std;
import .internal.ffi_python_core;

struct PyRuntime {
    gil_held:  bool = false,
    depth:     i64  = 0,
    max_depth: i64  = 4,
    evals:     i64  = 0,
}

struct EvalResult {
    ok:    bool = false,
    rc:    i64  = 0,
    value: i64  = 0,
}

inline fn python_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "GIL not held or recursion limit reached"; }
    return "empty or syntactically invalid script";
}

inline fn evaluate_script(vm: PyRuntime&, code: const u8[:]) -> EvalResult {
    if !vm.gil_held || vm.depth >= vm.max_depth {
        return EvalResult { ok: false, rc: 1, value: 0 };
    }
    if code.len == 0 {
        return EvalResult { ok: false, rc: 2, value: 0 };
    }
    let v = ffi_python_core::eval_simple(code);
    if v == -999999 {
        return EvalResult { ok: false, rc: 2, value: 0 };
    }
    vm.evals += 1;
    return EvalResult { ok: true, rc: 0, value: v };
}
