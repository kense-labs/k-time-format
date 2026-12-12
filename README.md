# k-time-format

K0052 · 时间格式模板 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unix 秒按固定 UTC 分钟偏移格式化。支持 %Y %m %d %H %M %S %j %u %z 和 %% ，其他字节照抄。UTC 及当地日期限公历 1–9999 年，非法格式和越界不追加。未包含地区时区、闰秒与语言名称。

## 使用与验证

在消费项目运行 `k add kense-labs/k-time-format` 和 `k lock`，然后在源码中使用 `import time_format;`。

[实现](time_format.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

8 个固定时刻、9 个分钟偏移、合法及未知指令。以 Python datetime 离线输出常量逐字节核对，检查溢出、优先级和错误隔离。端到端增加截断指令、中文模板、千年补零和跨日期范围。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
