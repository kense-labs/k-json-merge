# k-json-merge

K0227 · 合并补丁 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc7396 递归合并对象，删除补丁中取值为 null 的字段，其他根值整体替换。保留未修改的值文本。两份输入各限 0–128 层，拒绝重复键，失败保留输出并指明输入侧、路径与偏移。不处理流式补丁或数组逐项编辑。

## 架构与安装

根门面 [`json_merge.k`](json_merge.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import json_merge;`：

```sh
k add kense-labs/k-json-merge --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](json_merge.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：六类原值与六类补丁值交叉四个深度预算，核对保留字段、替换、删除、错误侧和路径。另测 Unicode 等价键、嵌套删除、空对象生成、根替换和失败后重放。模型未穷举嵌套对象。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
