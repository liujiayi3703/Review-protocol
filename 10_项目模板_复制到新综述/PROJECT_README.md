# 新综述项目

## 启动顺序

1. 先读取项目内 `AGENTS.md`、`PROJECT_README.md`、`project_state.md` 和 `review_brief.md`；再填写状态与 brief，确认问题、读者、类型、范围和贡献句。
2. 按固定的 EndNote 双编号流程推进：

   `EndNote 全库导出 → 稳定 E-ID → 寻找并确认分类框架 → 按章节建立 EndNote 分组 → 分组 TXT 导出 → 章节定位号 → 写作`

   全库 TXT 放 `sources/endnote_export/master/`，章节 TXT 放 `sources/endnote_export/by_section/`，未匹配 PDF 放 `sources/fulltext/inbox/`，已匹配并可核验 PDF 放 `sources/fulltext/verified/`。详细操作见知识库的 `00_导航/EndNote分组双编号工作流使用说明.md`。
3. 做导入预检并回答一个“导入”选择题；确认后生成 `evidence/abstract_corpus.md`。
4. 建摘要证据地图和 `evidence/fulltext_triage.md`，回答一个“全文”选择题；只获取批准的高优先级全文。
5. 回答一个“框架”选择题；确认后建立 EndNote 章节分组和 `working/argument_map.md`，确认前不写大纲或正文。
6. 用 evidence matrix、paragraph workbench 和 claim/ref registry 写作；中心判断变化时走“主张”，最终强度走“结论”。
7. 用 `working/reverse_outline.md` 做反向大纲和压力测试，再投稿/返修/冻结。

每次只问一个会改变下游工作的选择题；普通解析、登记、格式化和已批准动作连续执行。

## 单一事实源

- 当前正文：`manuscript/manuscript_current.md`
- 修改前版本：`manuscript/manuscript_previous.md`
- 提交冻结版：`manuscript/manuscript_frozen.md`
- 项目状态：`project_state.md`
- 引用登记：`references/ref_registry.md`
- 原始 EndNote 导出：`sources/endnote_export/`
- 摘要语料/全文队列：`evidence/abstract_corpus.md`、`evidence/fulltext_triage.md`

不得让多个文件同时声称自己是最新版正文。

## 六个选择题关卡

仅使用：导入、范围、全文、框架、主张、结论。每题包含背景、2–4 个可执行选项、每项后果、推荐与理由；结果写入 `working/author_decisions.md`。

## 来源与阅读纪律

- `U-xxx` 是作者提供、原稿已有或作者确认的文献；`W-xxx` 是网络发现且默认待作者核验。
- `M/A/F/U` 分别表示元数据、标题摘要、全文、不可得；它不是研究质量等级。
- 学术事实、主张、数据和引用只来自作者导出的 TXT 与本地已登记 PDF；否则写 `[AUTHOR CHECK: citation needed]`。
- 每个 AI source fact、classification、inference、explanation、advice 或 future direction 必须在 `evidence/ai_provenance.md` 单独登记 one provenance row per item；上游只保存 `AI provenance item IDs` 指针。AI ID 使用 `AI-0001` 格式，project-wide unique、append-only、never reused；实质性变化新建 ID 并关联 supersession，typo-only 修正留 Notes。
- E-ID 生命周期以 `evidence/eid_registry.md` 为单一事实源，空白表无预占行且首次实际分配 E-0001；`Current max E-ID` 只在该文件可写。E-ID append-only；retired/merged/duplicate 永不复用，重新出现时恢复原 E-ID。
- PDF 身份与迁移以 `evidence/pdf_registry.md` 为单一审计源，使用 `PDF-0001` 格式、project-wide unique、append-only、never reused 的不可变 `PDF record ID`；相同 SHA-256 的移动/改名保留 ID，字节或 SHA-256 改变时新建 ID并填写 `Supersedes`。下游只引用 ID，不复制路径或 SHA-256。只有 E-ID 匹配、verified 登记、实际阅读全文核验和原文位置齐全后，才可标为 F 阅读状态/用于全文级证据使用。
- 摘要用于建图；中心主张、精确数据、冲突、方法评价、机制/因果和实践建议按规则阅读全文。
- 新来源先登记，再写正文；引用存在不等于支持完整句子。
- 内部 `〔E-xxxx｜章节定位号〕` 不得替代正式 EndNote 引文；冻结前必须清除全部 `〔E-` 残留。

## 文件职责

- `evidence/`：标准化摘要、全文队列和证据矩阵。
- `working/`：论证地图、段落工作台、反向大纲、决定、任务和差异。
- `reviews/`：审稿意见、结构化表和回复信。
- `manuscript/`：唯一正文版本链。

## 保密与变更

- 未公开稿件、审稿意见和全文默认不上传外部 AI；先核对期刊政策与授权。
- 修改同步写 `working/change_log.md`；返修意见必须有 Comment ID 和 Task ID。
- 标题、范围、框架、中心主张、新引用/图表、HARD 意见和结论强度按项目规则先经作者决定。
