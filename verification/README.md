# 有限域契约验证

- 实现提交 `e1de4a52edefad3514015c907415bf494dd2e009`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.rfc-editor.org/rfc/rfc7396 递归合并对象，删除补丁中取值为 null 的字段，其他根值整体替换。保留未修改的值文本。两份输入各限 0–128 层，拒绝重复键，失败保留输出并指明输入侧、路径与偏移。不处理流式补丁或数组逐项编辑。
- [独立判据及枚举](model.k) 生成 144 个观察值，期望为真的有 88 个，为假的有 56 个。
- 输入边界为六类原值与六类补丁值交叉四个深度预算，核对保留字段、替换、删除、错误侧和路径。另测 Unicode 等价键、嵌套删除、空对象生成、根替换和失败后重放。模型未穷举嵌套对象。
- 契约文件 SHA-256 为 `efce911c32315d78e80c223fef4197fdd6b6f65fc67015d582770850ebc720d8`。

## 结果

```text
states: 287 generated, 144 distinct, 0 left on queue, depth 2
actions (times enabled): Done=143 Evaluate=143
VERDICT: PASS
states: 289 generated, 145 distinct, 0 left on queue, depth 2
actions (times enabled): Done=144 Evaluate=144
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `n.kind != 110` 改为 `n.kind != 116` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
