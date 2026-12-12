# 有限域契约验证

- 实现提交 `15da724706db4db9d82df5dfba1923f3d8f0375e`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Unix 秒按固定 UTC 分钟偏移格式化。支持 %Y %m %d %H %M %S %j %u %z 和 %% ，其他字节照抄。UTC 及当地日期限公历 1–9999 年，非法格式和越界不追加。未包含地区时区、闰秒与语言名称。
- [独立判据及枚举](model.k) 生成 144 个观察值，期望为真的有 56 个，为假的有 88 个。
- 输入边界为8 个固定时刻、9 个分钟偏移、合法及未知指令。以 Python datetime 离线输出常量逐字节核对，检查溢出、优先级和错误隔离。端到端增加截断指令、中文模板、千年补零和跨日期范围。
- 契约文件 SHA-256 为 `18966ea1c20bf30e4b6e3ebabfb865d6452cb151a3c451c91290a027b9a85ba4`。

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

在临时副本把 `offset_min > 1439` 改为 `offset_min >= 1439` 后，第 14 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
