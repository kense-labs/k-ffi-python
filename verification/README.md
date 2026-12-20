# 有限域契约验证

- 实现提交 `c7cbec25534fd34a8b9c044fb1ca85f23efe4d92`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为嵌入式 Python 解释器调用桥，校验 GIL 持有状态、调用栈深度预算与算术脚本求值。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 6 个，为假的有 34 个。
- 输入边界为GIL 状态、当前递归深度 0..5 与脚本指令预算共 48 组求值状态。
- 契约文件 SHA-256 为 `c4ef5a1526b34b404349de9780f7cb1161996236a0c882dcff910531c4d28878`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !vm.gil_held || vm.depth >= vm.max_depth {` 改为 `    if vm.depth >= vm.max_depth {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
