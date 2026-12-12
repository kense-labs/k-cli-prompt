# k-cli-prompt

K 语言的交互问答库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从标准输入读取一行，保留空格，空行可使用默认值，EOF 和超长输入失败。

## 使用

```k
import cli_prompt from "kense-labs/k-cli-prompt@main";
```

[实际接口](cli_prompt.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 至 15 字节回复和 8 种预算。端到端另起 K 进程并通过标准输入传值。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
