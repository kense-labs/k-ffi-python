import std;
import ffi_python from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for gil in 0..2 {
        for depth in 0..5 {
            for ci in 0..4 {
                var vm = ffi_python::PyRuntime { gil_held: gil == 1, depth: depth, max_depth: 3, .. };
                let code = if ci == 0 { "" } else if ci == 1 { "3+4" } else if ci == 2 { "5*6" } else { "bad!" };
                let want_v = if ci == 1 { 7 } else if ci == 2 { 30 } else { 0 };
                let exp = gil == 1 && depth < 3 && (ci == 1 || ci == 2);
                let r = ffi_python::evaluate_script(vm, code);
                let post = if exp { r.rc == 0 && r.value == want_v && vm.evals == 1 } else { r.rc > 0 && vm.evals == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
