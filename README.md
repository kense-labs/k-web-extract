# k-web-extract

K0443 · 参数提取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

HTTP 路由/查询参数提取与类型校验（字符串/整数/布尔），支持必填检查、长度与数值范围约束。

## 架构与安装

根门面 [`web_extract.k`](web_extract.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import web_extract;`：

```sh
k add kense-labs/k-web-extract --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](web_extract.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：存在/缺失参数、整数范围边界、非法数字格式及必填开关组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
