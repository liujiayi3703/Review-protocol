# AI 推断逐项溯源

| Item ID | Parent artifact | Parent row/field | Item type | Text/value | Basis E-ID/Ref ID | Basis reading depth | Status | Superseded by | Author confirmed | Notes |
|---|---|---|---|---|---|---|---|---|---|---|

规则：每个 source fact、classification、inference、explanation、advice 或 future direction 单独一行；一个单元格内的多个 AI 项目不得共用汇总依据；AI 项目必须列 Basis E-ID/Ref ID。

Cardinality: one provenance row per item.

ID contract：`Item ID format: AI-0001`；ID 在项目内 `project-wide unique`，按分配顺序 `append-only` 且 `never reused`。发生 `substantive text/basis/type change` 时分配新的 AI ID，将旧行 Status 标为 superseded，并在旧行 `Superseded by` 填写新 ID。`typo-only correction` 可保留原 ID，但必须在 Notes 记录修正。
