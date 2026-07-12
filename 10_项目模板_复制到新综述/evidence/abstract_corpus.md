# Abstract Corpus

> 从 `sources/endnote_export/` 只读解析。E-ID 分配后不得因排序改变；生命周期同步到 `evidence/eid_registry.md`。本表只表示摘要级判断。TXT/摘要记录的 Reading depth 只允许 `M/A`。F 仅在关联并阅读 `sources/fulltext/verified/` 中的 PDF 后，且 `evidence/pdf_registry.md` 的 verified 登记、实际阅读和原文位置均完成时，更新 `evidence/fulltext_triage.md` 与 `evidence/evidence_matrix.md` 时记录。

## 导入信息

- 原始文件：
- 编码与分隔：
- 导入决定 ID：
- 总条目 / 有摘要 / 无摘要 / 疑似重复 / 异常：
- 解析日期：

| E-ID | Export ID | Identity key | Title | Abstract status | Lifecycle status | AI provenance item IDs | Theme | Candidate claim | Evidence role | Conflict/consistency | Missing from abstract | Reading depth | Next action |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| E-0001 | EXP-YYYYMMDD-NN |  |  | complete/partial/missing | active/retired/merged/duplicate/unresolved |  |  |  | support/oppose/context/method/gap/unclear | consistent/conflicting/mixed/unknown |  | M/A | map/request full text/exclude/hold/verify |

> `AI provenance item IDs` 逐项指向 `evidence/ai_provenance.md`；空白项目不预填 ID。一篇记录中的 Theme、Candidate claim、Evidence role 等多个 AI 项目必须使用不同 Item ID，不得共享汇总依据。

## 异常与重复

| E-ID/原始位置 | 类型 | 处理 | 是否作者确认 |
|---|---|---|---|
|  |  |  |  |
