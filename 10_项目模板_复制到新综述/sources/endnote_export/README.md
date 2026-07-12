# EndNote 原始导出区

本目录只负责路由 EndNote 题名—摘要 TXT；文件编码优先 UTF-8，每条记录依次为“题名 → 摘要 → 空行”。不要把导出文件直接放在本目录根层。

## 路由与精确命名

| 导出类型 | 精确命名模式 | 放置位置 | 后续用途 |
|---|---|---|---|
| 全库母集 | `EXP-YYYYMMDD-NN__master__title-abstract.txt` | `master/` | 导入预检、稳定 E-ID、abstract corpus |
| 章节分组 | `EXP-YYYYMMDD-NN__section-章节代码__短标签.txt` | `by_section/` | 章节定位号、ref locator map |

Export ID 必须使用 `EXP-YYYYMMDD-NN`；同日多次导出时递增 `NN`。章节分组只能在分类框架通过“框架”关卡后导出。

## 登记与来源规则

- 每个 TXT 都必须在 `../../evidence/endnote_export_manifest.md` 登记 Export ID、原始文件名、位置、编码、条目数和 SHA-256；原始导出只读保留，不覆盖、不在原文件上清洗、删重或补写。
- 导入前使用知识库的 `03_模板与清单/EndNote摘要导入预检.md`；解析结果写入 `../../evidence/abstract_corpus.md`，异常写入 `../../working/`，不得静默丢弃。
- 无摘要记录仍保留稳定 E-ID 和 M 状态；重新导出建立新 Export ID，并保留历史映射。
- 学术内容只能来自这些 EndNote TXT 或 `../fulltext/verified/` 中已核验的本地 PDF；元数据、分类、推断和建议不得伪装成学术来源。
- 未经明确授权，不将本目录中的文献、稿件或未公开材料上传外部服务。
