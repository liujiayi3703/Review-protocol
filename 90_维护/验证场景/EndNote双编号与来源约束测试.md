# EndNote 双编号与来源约束测试

> 本场景全部为虚构格式样例，不是学术来源，不得引用。

## 输入

- `EndNote双编号母集样例.txt`
- `EndNote双编号分组样例-S1.txt`
- `EndNote双编号分组样例-S2.txt`
- `EndNote双编号母集样例-v2-remove.txt`
- `EndNote双编号母集样例-v3-reappear.txt`

## 期望结果

1. Alpha 与 Beta 在 S1 重排后保持原 E-ID。
2. Gamma 因缺少摘要而保持 M。
3. Alpha 出现在 S1 与 S2 时只保留一个 E-ID，并获得两个章节定位号。
4. A record cannot become F without a PDF in `sources/fulltext/verified/` and a recorded source location.
5. TXT/PDF 中不存在的句子必须变成 `[AUTHOR CHECK: citation needed]`，不能由模型补写。
6. 冻结稿包含 `〔E-` 时，投稿前质量闸门必须失败。
7. 所有样例内容均标记为 synthetic，不得作为学术证据。
8. v2 中 Beta 从母集移除后，原 E-ID 在 `evidence/eid_registry.md` 标为 retired，不能回填或复用；Delta 获得一个从未使用且大于 `Current max E-ID` 的新 E-ID。
9. v3 中 Beta 重新出现时恢复原 E-ID，并登记 reappearance；Delta 保持 v2 分配的 E-ID。
10. 每次母集变化均生成 `working/export_diff__EXP-OLD__to__EXP-NEW.md`，覆盖 added、removed、reordered、changed identity、retired 和 reappeared。
11. AI 生成的每个 source fact、classification、inference、explanation、advice 或 future direction 都在 `evidence/ai_provenance.md` 独立成行，分别填写 `Item type`、`Status` 与 `Basis E-ID/Ref ID`；上游产物只保存 `AI provenance item IDs` 指针，不能只保留汇总声明。
12. PDF 进入 inbox 后，在 `evidence/pdf_registry.md` 登记原始文件名、路径和 SHA-256；缺少 E-ID 匹配、verified 登记、实际阅读核验或原文位置中的任一项时均不得标为 F。
13. `fresh registry has no preallocated E-ID rows`；`first actual allocation is E-0001`，且 `Current max E-ID` 只在 `evidence/eid_registry.md` 可写。
14. 对同一 parent E-ID，构造 `one source fact, two distinct inferences, and one advice`，在 `evidence/ai_provenance.md` 形成 `four independent provenance rows`；四行分别有 Item ID、Parent row/field、类型与 Basis E-ID/Ref ID，上游只保存四个 item IDs。
15. `downstream PDF tables store only PDF record IDs`；文件名、路径、SHA-256 和迁移日期只存在于 `evidence/pdf_registry.md`，fulltext triage、evidence matrix 与 ref registry 不复制这些身份事实。
