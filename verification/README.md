# 有限域契约验证

- 实现提交 `5cc4dc83760e03edf64ba295aeb3421c8a147701`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为终端 SGR 样式合并与色彩能力降级器，根据终端色深（单色/16色/256色）将前背景色与粗体斜体属性归一化。
- [独立判据及枚举](model.k) 生成 48 个观察值，期望为真的有 12 个，为假的有 36 个。
- 输入边界为色彩模式、前景色索引与属性位掩码组合共 48 组终端样式解析验证。
- 契约文件 SHA-256 为 `b3e82e743b9878aaa4ba20a14e170cfa338c133d6bc385f4e6e70f41f306bc36`。

## 结果

```text
states: 95 generated, 48 distinct, 0 left on queue, depth 2
actions (times enabled): Done=47 Evaluate=47
VERDICT: PASS
states: 97 generated, 49 distinct, 0 left on queue, depth 2
actions (times enabled): Done=48 Evaluate=48
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let out_fg = terminal_style_core::degrade_color(fg_idx, color_cap);` 改为 `    let out_fg = fg_idx;` 后，第 27 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
