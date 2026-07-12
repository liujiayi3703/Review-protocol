# Claim Registry

| Claim ID | 主张 | 强度 | 使用位置 | 支持 Ref ID | 反对/限制 Ref ID | Minimum reading depth | Full-text verified | 原文定位 | 对齐结论 | 核验状态 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| C-001 |  | descriptive/associative/conditional/mechanistic/causal/recommendation |  |  |  | M/A/F | yes/no/partial | page/figure/table/abstract | aligned/partial/not aligned | candidate/mapped/drafted/calibrated/verified/frozen |  |

## 规则

- `Minimum reading depth` 由主张风险决定，不由当前已有材料决定。精确数值、质量判断、机制/因果和实践建议通常至少为 F。
- `Full-text verified` 只在支撑与反对/限制证据均按需要核对后填 yes；只拿到 PDF 但未核对原文仍为 no。
- 引用存在性通过，不等于 claim-reference 对齐通过；必须核对原文是否真的支持当前完整句子及措辞强度。
- 任何 `Minimum reading depth = F` 且 `Full-text verified != yes` 的主张，在正文中必须保留待核验标记或降低强度。
