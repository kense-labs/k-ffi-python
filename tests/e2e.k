import std;
import ffi_python from "..";

fn main() {
    var vm = ffi_python::PyRuntime { gil_held: true, depth: 0, max_depth: 4, .. };
    let r1 = ffi_python::evaluate_script(vm, "12+30");
    assert(r1.ok && r1.value == 42 && vm.evals == 1);
    let r2 = ffi_python::evaluate_script(vm, "6*7");
    assert(r2.ok && r2.value == 42);

    vm.gil_held = false;
    let nogil = ffi_python::evaluate_script(vm, "1+1");
    assert(!nogil.ok && nogil.rc == 1);
    assert(ffi_python::python_diagnostic(nogil.rc) == "GIL not held or recursion limit reached");
    print("E2E OK");
}
