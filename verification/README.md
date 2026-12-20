# 有限域契约验证

- 实现提交 `6d5ff9c630d4a363a4cba41818b855c1cd5546a4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有界文本表格排版引擎，按列宽自动对齐并渲染管道/交互一致的分隔线表格，拒绝越界列数与宽度溢出。
- [独立判据及枚举](model.k) 生成 48 个观察值，期望为真的有 32 个，为假的有 16 个。
- 输入边界为列数 0..4、列宽 1..4、对齐模式与最大行宽约束共 48 组排版验证。
- 契约文件 SHA-256 为 `a8fd2d4187783239f035d1926f31d0a358027b3a0f8241f4b65792a896b5dafd`。

## 结果

```text
states: 95 generated, 48 distinct, 0 left on queue, depth 2
actions (times enabled): Done=47 Evaluate=47
VERDICT: PASS
states: 97 generated, 49 distinct, 0 left on queue, depth 2
actions (times enabled): Done=48 Evaluate=48
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if total_width > spec.max_width {` 改为 `    if total_width > spec.max_width + 10 {` 后，第 34 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
