# 有限域契约验证

- 实现提交 `2b010d374cba0529e6bbc1fa3a19e0a061302123`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为整数二叉最小堆，容量 256，保留重复元素。
- [独立判据及枚举](model.k) 生成 405 个观察值，期望为真的有 324 个，为假的有 81 个。
- 输入边界为枚举所有长度四的三值序列并逐次和线性最小值对照，含第五次空弹出。
- 契约文件 SHA-256 为 `b3fbb65490ae7d1679110e02fd81937bb7d9ebe41b55283ecdb6e8f19632d322`。

## 结果

```text
states: 809 generated, 405 distinct, 0 left on queue, depth 2
actions (times enabled): Done=404 Evaluate=404
VERDICT: PASS
states: 811 generated, 406 distinct, 0 left on queue, depth 2
actions (times enabled): Done=405 Evaluate=405
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    while i > 0 { let p = (i - 1) / 2; if h.a[p] <= x { break; } h.a[i] = h.a[p]; i = p; }` 改为 `    while i > 0 { let p = (i - 1) / 2; if h.a[p] >= x { break; } h.a[i] = h.a[p]; i = p; }` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
