# k-ffi-python

K1033 · 解释器嵌入 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

嵌入式 Python 解释器调用桥，校验 GIL 持有状态、调用栈深度预算与算术脚本求值。

## 架构与安装

根门面 [`ffi_python.k`](ffi_python.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ffi_python;`：

```sh
k add kense-labs/k-ffi-python --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ffi_python.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：GIL 状态、当前递归深度 0..5 与脚本指令预算共 48 组求值状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
