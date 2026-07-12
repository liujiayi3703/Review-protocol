# PDF 全文登记

| PDF record ID | Supersedes | E-ID | Original filename | Original/inbox path | Current filename | Current/verified path | SHA-256 | Match basis | Intake date | Verified date | Read/verified date | Source-location status | Reading status | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|

规则：`PDF record ID` 在 intake 时分配，之后不可变且不复用；本登记表是文件名、原始/当前路径、SHA-256 与身份迁移日期的唯一事实源。移动/重命名不改变文件内容；只有匹配、verified 登记、实际阅读核验及原文位置完成后才能标为 F。下游表只引用 `PDF record ID`，不得复制路径或哈希。

ID contract：`PDF record ID format: PDF-0001`；ID 在项目内 `project-wide unique`，按分配顺序 `append-only` 且 `never reused`。`move/rename with identical SHA-256 keeps the ID`。`changed file bytes or a new SHA-256 creates a new PDF record ID`，新行在 `Supersedes` 记录被替换的旧 PDF ID，旧行永久保留。
