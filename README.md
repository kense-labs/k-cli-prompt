# k-cli-prompt

K0804 · 交互问答 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从标准输入读取一行，保留空格，空行可使用默认值，EOF 和超长输入失败。

## 架构与安装

公开接口与实现位于 [`cli_prompt.k`](cli_prompt.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cli_prompt;`：

```sh
k add kense-labs/k-cli-prompt --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cli_prompt.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0 至 15 字节回复和 8 种预算。端到端另起 K 进程并通过标准输入传值。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
