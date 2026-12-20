# k-cli-table

K0806 · 文本表格 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界文本表格排版引擎，按列宽自动对齐并渲染管道/交互一致的分隔线表格，拒绝越界列数与宽度溢出。

## 架构与安装

根门面 [`cli_table.k`](cli_table.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cli_table;`：

```sh
k add kense-labs/k-cli-table --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cli_table.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：列数 0..4、列宽 1..4、对齐模式与最大行宽约束共 48 组排版验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
