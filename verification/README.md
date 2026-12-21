# 有限域契约验证

- 实现提交 `c44b9b48084965bd1be1c1ad6bf36e8bc870a33c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K MPEG-TS 188 字节传输流分组解析器，逐包核对 0x47 同步字节、提取 13 位 PID 并拒绝截断尾包。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 2 个，为假的有 6 个。
- 输入边界为同步字节、包数量(0..3)与尾包截断共 24 组 MPEG-TS 验证。
- 契约文件 SHA-256 为 `2e6f4df9a7da618a21610feaf409a9b7f890f35c15719fa6edf2e6f2d8e1eca1`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if data.len == 0 || (data.len % 188) != 0 {` 改为 `    if data.len == 0 {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
