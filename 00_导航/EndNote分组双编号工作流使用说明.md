# EndNote 分组双编号工作流使用说明

## 一页速查

| 我手里的文件 | 标准命名 | 放置位置 | 下一步输出 |
|---|---|---|---|
| EndNote 全库题名摘要 TXT | `EXP-YYYYMMDD-NN__master__title-abstract.txt` | `sources/endnote_export/master/` | 导入预检、E-ID、abstract corpus |
| 章节分组 TXT | `EXP-YYYYMMDD-NN__section-章节代码__短标签.txt` | `sources/endnote_export/by_section/` | 章节定位号、ref locator map |
| 未匹配 PDF | 保留下载名 | `sources/fulltext/inbox/` | PDF 匹配任务 |
| 已匹配 PDF | `E-0001__FirstAuthor__YYYY__short-title.pdf` | `sources/fulltext/verified/` | F 阅读状态/全文级证据使用 |

## 0. 开始前

先读取项目内 `AGENTS.md`、`PROJECT_README.md`、`project_state.md` 和 `review_brief.md`。综述类型、问题、读者或范围未确认时停在阶段 0。分类框架未确认时可以建立摘要证据地图，但不得建立正式章节分组。

## 1. 导出全库母集

从 EndNote 导出当前综述导入范围内的全部题名和摘要。文件名使用 `EXP-YYYYMMDD-NN__master__title-abstract.txt`，放入 `sources/endnote_export/master/`，并在 `evidence/endnote_export_manifest.md` 登记范围、数量、编码、SHA-256、是否包含回收站或排除记录及 `Difference report path`。

## 2. 生成稳定 E-ID

每次导入必须先读取 `evidence/eid_registry.md` 中的 `Current max E-ID` 和全部 lifecycle rows，再按 DOI 匹配；DOI 缺失时按规范化题名、年份和第一作者匹配。空白 registry 不含预分配数据行，首次实际分配为 E-0001；`Current max E-ID` 只允许在该 registry 更新，`project_state.md` 不复制最大号。已有 E-ID 不重排；新增记录只追加大于当前最大号的新 E-ID；retired/merged/duplicate 永不复用；重新出现的记录恢复原 E-ID 并登记 reappearance。异常写入 `working/endnote_import_exceptions__EXP-YYYYMMDD-NN.md`。

对相邻批次生成 `working/export_diff__EXP-OLD__to__EXP-NEW.md`，逐项比较 added、removed、reordered、changed identity、retired 和 reappeared；差异记录不得改变既有 E-ID。

## 3. 确认分类框架

根据摘要证据地图提出候选分类，并通过“框架”关卡确认章节代码、核心问题和比较维度。每个 source fact、classification、inference、explanation、advice 或 future direction 都必须在 `evidence/ai_provenance.md` 单独建立一行并填写 `Basis E-ID/Ref ID`；上游表只保存 `AI provenance item IDs` 指针。一个单元格内的多个 AI 项目不得共用汇总依据。

AI `Item ID format: AI-0001`，在项目内 project-wide unique、append-only、never reused。发生 `substantive text/basis/type change` 时新建 AI ID，旧行标为 superseded 并填写 `Superseded by`；`typo-only correction` 可保留原 ID，但须在 Notes 记录。

## 4. 建立 EndNote 章节分组并导出

按已确认章节建立分组。每个分组单独导出为 `EXP-YYYYMMDD-NN__section-章节代码__短标签.txt`，放入 `sources/endnote_export/by_section/`。同一文献可进入多个分组。

## 5. 建立章节定位号

按每个分组 TXT 的记录顺序生成 `章节代码-三位组内序号`。把 Export ID、E-ID、章节定位号、组名和源文件写入 `evidence/ref_locator_map.md`。重新导出时生成差异，不覆盖旧映射。

## 6. 获取和登记 PDF

未匹配 PDF 先放 `sources/fulltext/inbox/`。在 `evidence/pdf_registry.md` 分配不可变且不复用的 `PDF record ID`；该 registry 是 Original filename、Original/inbox path、当前路径、SHA-256 和身份迁移日期的唯一事实源。匹配 E-ID 后记录 Match basis、Verified date，改名为 `E-0001__FirstAuthor__YYYY__short-title.pdf` 并放入 `sources/fulltext/verified/`。下游表只引用 `PDF record ID`，不复制路径或哈希。只有 verified 登记、实际阅读全文核验、Read/verified date 与 Source-location status 均完成后，才可标为 F 阅读状态/用于全文级证据使用；仅下载、移动或改名不得标为 F。

`PDF record ID format: PDF-0001`，在项目内 project-wide unique、append-only、never reused。`move/rename with identical SHA-256 keeps the ID`；`changed file bytes or a new SHA-256 creates a new PDF record ID`，并在新行 `Supersedes` 记录旧 ID。

## 7. 写作

正式 EndNote 引文后使用内部标记 `〔E-0001｜2.2-005〕`。多篇引用写成 `〔E-0001｜2.2-005；E-0043｜2.2-012〕`。学术内容只能来自 TXT/PDF；证据不足时写 `[AUTHOR CHECK: citation needed]`。

## 8. 写作后与冻结

先做综合和质量控制，文本稳定后制作图表，再根据稳定稿选刊。冻结前扫描全部 `〔E-` 标记，将处理结果写入 `working/citation_locator_cleanup.md`；存在残留时不得冻结或投稿。

## 命名规则

- Export ID 为 `EXP-YYYYMMDD-NN`，同日多次导出递增 NN。
- AI Item ID 为 `AI-四位顺序号`；PDF record ID 为 `PDF-四位顺序号`，两者均为项目级永久指针。
- 文件名中的 Windows 非法字符必须删除，连续空格改为单个连字符。
- 原始 TXT/PDF 不覆盖；同名时建立新 Export ID 或版本。
- 固定名 Markdown 文件保持单一事实源，历史变化写入 manifest 和 change log。
