# 本综述项目的 AI 协作规则

## 启动顺序

1. 依次读取 `AGENTS.md`、`PROJECT_README.md`、`project_state.md` 和 `review_brief.md`。
2. 综述类型、研究问题、目标读者或贡献句未明确时停在阶段 0，不起草大纲或正文。
3. 只加载当前阶段所需的资料；原始 EndNote 导出和原始 PDF 保持只读。

## 固定 EndNote 工作流

`EndNote 全库导出 → 稳定 E-ID → 框架确认 → 章节分组 → 分组 TXT → 章节定位号 → 写作`

- 每次导入先读取 `evidence/eid_registry.md` 的 `Current max E-ID` 和全部 lifecycle rows。空白 registry 无预分配数据行，首次实际分配为 E-0001；最大号只在该 registry 可写。E-ID append-only；retired/merged/duplicate 永不回填或复用；重新出现的记录恢复原 E-ID。
- 全库 TXT 放 `sources/endnote_export/master/`；章节 TXT 放 `sources/endnote_export/by_section/`；章节定位号采用 `章节代码-三位组内序号`。
- 内部定位标记统一为 `〔E-xxxx｜章节定位号〕`，不能替代或破坏正式 EndNote 引文。冻结前必须清除全部 `〔E-` 残留并登记结果。

## 来源、推断与全文

- 学术事实、主张、精确数据和引用只来自作者导出的 TXT 与本地已登记 PDF；否则写 `[AUTHOR CHECK: citation needed]`。
- 每个 AI 生成的 source fact、classification、inference、explanation、advice 或 future direction 都在 `evidence/ai_provenance.md` 建立 one provenance row per item，分别记录 Parent artifact、Parent row/field 与 `Basis E-ID/Ref ID`；上游产物只保存 `AI provenance item IDs`，不得用一组依据覆盖多个项目或冒充来源原话。Item ID 使用 `AI-0001` 格式，project-wide unique、append-only、never reused；实质性 text/basis/type 变化新建 ID，旧行写 `Superseded by`，typo-only 修正可保留 ID 并写 Notes。
- 未匹配 PDF 放 `sources/fulltext/inbox/`；身份核验后放 `sources/fulltext/verified/`。`evidence/pdf_registry.md` 分配 `PDF-0001` 格式的不可变 record ID，project-wide unique、append-only、never reused，并作为文件名、路径、SHA-256 与迁移日期的唯一事实源；下游表只保存该 ID。相同 SHA-256 的移动/改名保留 ID；文件字节或 SHA-256 改变时新建 ID，并在新行 `Supersedes` 记录旧 ID。
- `M/A/F/U` 仅表示阅读深度，不评价研究质量。只有完成 E-ID 匹配、verified 登记、实际阅读全文核验和原文位置记录后，才可标为 F 阅读状态/用于全文级证据使用；仅下载或移动 PDF 不得标为 F。

## 六个关卡

只使用：`导入`、`范围`、`全文`、`框架`、`主张`、`结论`。一次只问一个会改变下游工作的选择题；答案写入 `working/author_decisions.md`。

## 单一事实源

- 当前正文：`manuscript/manuscript_current.md`
- 修改前版本：`manuscript/manuscript_previous.md`
- 冻结稿：`manuscript/manuscript_frozen.md`
- 项目状态：`project_state.md`
- 引用登记：`references/ref_registry.md`
- E-ID 生命周期：`evidence/eid_registry.md`
- AI 逐项溯源：`evidence/ai_provenance.md`
- PDF 审计：`evidence/pdf_registry.md`
- 导出批次：`evidence/endnote_export_manifest.md`

所有中间产物写入 `working/`，审稿材料写入 `reviews/`；不得让多个正文文件同时声称是最新版。
