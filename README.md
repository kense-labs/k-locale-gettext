# k-locale-gettext

K1304 · 译文目录 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

GNU gettext 风格消息目录与复数形式检索器，按消息键与复数计数选取单复数译文并在缺失时回退原键。

## 架构与安装

根门面 [`locale_gettext.k`](locale_gettext.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import locale_gettext;`：

```sh
k add kense-labs/k-locale-gettext --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](locale_gettext.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：区域代码、消息键与复数计数值共 36 组译文检索验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
