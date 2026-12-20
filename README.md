# k-office-page

K1395 · 分页规则 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

办公文档分页排版规则器，支持段落孤行/寡行（widow/orphan）保护：当本页剩余行不足最小保留行时整段推至下一页。

## 架构与安装

根门面 [`office_page.k`](office_page.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_page;`：

```sh
k add kense-labs/k-office-page --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_page.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：页容量行数、当前已用行、段落行数与寡行阈值共 48 组分页验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
