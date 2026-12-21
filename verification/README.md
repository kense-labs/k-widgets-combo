# 有限域契约验证

- 实现提交 `70cbcee989fa7ccc50ff7a68963878ff4222b37e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为可搜索下拉框前缀过滤与高亮定位引擎，对候选条目执行字节前缀匹配并拦截禁用态输入。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 8 个，为假的有 16 个。
- 输入边界为禁用标记、查询前缀字节与候选条目数共 48 组过滤匹配验证。
- 契约文件 SHA-256 为 `d5ce274fa1b428f6342fcc49e616ff779a8c9b353c622dfa92d0ad489a4c43a6`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let m = widgets_combo_core::has_prefix(item, query);` 改为 `    let m = true;` 后，第 7 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
