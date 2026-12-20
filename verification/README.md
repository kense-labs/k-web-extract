# 有限域契约验证

- 实现提交 `e820b2537fd9f25d9118b24fafa5253a436a6eee`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为HTTP 路由/查询参数提取与类型校验（字符串/整数/布尔），支持必填检查、长度与数值范围约束。
- [独立判据及枚举](model.k) 生成 14 个观察值，期望为真的有 7 个，为假的有 7 个。
- 输入边界为存在/缺失参数、整数范围边界、非法数字格式及必填开关组合。
- 契约文件 SHA-256 为 `33b90330433700896b25a2453a18e6965928aa653c15428f3b7feca374bf34c0`。

## 结果

```text
states: 27 generated, 14 distinct, 0 left on queue, depth 2
actions (times enabled): Done=13 Evaluate=13
VERDICT: PASS
states: 29 generated, 15 distinct, 0 left on queue, depth 2
actions (times enabled): Done=14 Evaluate=14
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `val < min_v || val > max_v` 改为 `val < min_v || val >= max_v` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
