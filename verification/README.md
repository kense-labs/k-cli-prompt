# 有限域契约验证

- 实现提交 `2ba4d8bd5e76fcba17063d44fbcb4af7cb00086a`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为从标准输入读取一行，保留空格，空行可使用默认值，EOF 和超长输入失败。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 35 个，为假的有 93 个。
- 输入边界为0 至 15 字节回复和 8 种预算。端到端另起 K 进程并通过标准输入传值。
- 契约文件 SHA-256 为 `d2948f7449eb9d5d16eced9bded51bd46a23778ff5834613962d972c45a65242`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if value.len > limit || contains(value, 0) || contains(value, 10) || contains(value, 13) { return false; }` 改为 `    if value.len >= limit || contains(value, 0) || contains(value, 10) || contains(value, 13) { return false; }` 后，第 16 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
