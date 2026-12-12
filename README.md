# k-json-merge

K0227 · 合并补丁 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc7396 递归合并对象，删除补丁中取值为 null 的字段，其他根值整体替换。保留未修改的值文本。两份输入各限 0–128 层，拒绝重复键，失败保留输出并指明输入侧、路径与偏移。不处理流式补丁或数组逐项编辑。

## 使用与验证

在消费项目运行 `k add kense-labs/k-json-merge` 和 `k lock`，然后在源码中使用 `import json_merge;`。

[实现](json_merge.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

六类原值与六类补丁值交叉四个深度预算，核对保留字段、替换、删除、错误侧和路径。另测 Unicode 等价键、嵌套删除、空对象生成、根替换和失败后重放。模型未穷举嵌套对象。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
