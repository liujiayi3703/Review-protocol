[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$root = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$required = @(
    'README.md',
    'AGENTS.md',
    'CHANGELOG.md'
)

$errors = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()

$workflowRequired = @(
    '00_导航\EndNote分组双编号工作流使用说明.md',
    '01_知识库\EndNote分组双编号与来源约束.md',
    '03_模板与清单\E-ID生命周期登记.md',
    '03_模板与清单\EndNote导出差异.md',
    '03_模板与清单\PDF全文登记.md',
    '03_模板与清单\AI推断逐项溯源.md'
)
foreach ($relative in $workflowRequired) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $relative) -PathType Leaf)) {
        $errors.Add("Missing EndNote workflow file: $relative")
    }
}

$validationRequired = @(
    '90_维护\验证场景\EndNote双编号母集样例.txt',
    '90_维护\验证场景\EndNote双编号分组样例-S1.txt',
    '90_维护\验证场景\EndNote双编号分组样例-S2.txt',
    '90_维护\验证场景\EndNote双编号母集样例-v2-remove.txt',
    '90_维护\验证场景\EndNote双编号母集样例-v3-reappear.txt',
    '90_维护\验证场景\EndNote双编号与来源约束测试.md'
)
foreach ($relative in $validationRequired) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $relative) -PathType Leaf)) {
        $errors.Add("Missing validation file: $relative")
    }
}

foreach ($relative in $validationRequired[0..4]) {
    $fixturePath = Join-Path $root $relative
    if (-not (Test-Path -LiteralPath $fixturePath -PathType Leaf)) {
        continue
    }
    $fixture = Get-Content -Raw -Encoding UTF8 -LiteralPath $fixturePath
    if (-not $fixture.Contains('SYNTHETIC VALIDATION FIXTURE — NOT A REAL ACADEMIC SOURCE')) {
        $errors.Add("Validation fixture missing synthetic marker: $relative")
    }
    $fixtureForbiddenPatterns = [ordered]@{
        'DOI-like string' = '(?i)\b10\.\d{4,9}/[-._;()/:A-Z0-9]+'
        'real-author field label' = '(?im)^\s*(authors?|作者)\s*[:：]'
        'real-journal field label' = '(?im)^\s*(journal|期刊)\s*[:：]'
        'real-result field label' = '(?im)^\s*(results?|结[果論])\s*[:：]'
    }
    foreach ($label in $fixtureForbiddenPatterns.Keys) {
        if ([regex]::IsMatch($fixture, $fixtureForbiddenPatterns[$label])) {
            $errors.Add("Validation fixture contains forbidden $label`: $relative")
        }
    }
}

$validationScenarioPath = Join-Path $root $validationRequired[5]
if (Test-Path -LiteralPath $validationScenarioPath -PathType Leaf) {
    $validationScenario = Get-Content -Raw -Encoding UTF8 -LiteralPath $validationScenarioPath
    foreach ($token in @(
        'without a PDF',
        '〔E-',
        'fresh registry has no preallocated E-ID rows',
        'first actual allocation is E-0001',
        'one source fact, two distinct inferences, and one advice',
        'four independent provenance rows',
        'downstream PDF tables store only PDF record IDs'
    )) {
        if (-not $validationScenario.Contains($token)) {
            $errors.Add("Validation scenario missing token '$token': $($validationRequired[5])")
        }
    }
    if ($validationScenario.Contains('Item type/source status')) {
        $errors.Add("Validation scenario contains obsolete provenance token 'Item type/source status': $($validationRequired[5])")
    }
}

$reusableEidRegistryPath = Join-Path $root '03_模板与清单\E-ID生命周期登记.md'
if (Test-Path -LiteralPath $reusableEidRegistryPath -PathType Leaf) {
    $reusableEidRegistry = Get-Content -Raw -Encoding UTF8 -LiteralPath $reusableEidRegistryPath
    if ([regex]::IsMatch($reusableEidRegistry, '(?m)^\|\s*E-\d{4}\s*\|')) {
        $errors.Add('Reusable blank E-ID registry contains a preallocated E-ID data row.')
    }
    if (-not $reusableEidRegistry.Contains('first actual allocation is E-0001')) {
        $errors.Add('Reusable blank E-ID registry missing first-allocation rule.')
    }
    $reusableMaxLines = @([regex]::Matches($reusableEidRegistry, '(?m)^\s*-\s*Current max E-ID\s*[：:]\s*E-\d{4}\s*$'))
    if ($reusableMaxLines.Count -ne 1 -or $reusableMaxLines[0].Value.Trim() -ne '- Current max E-ID：E-0000') {
        $errors.Add('Reusable blank E-ID registry must contain exactly one writable line: - Current max E-ID：E-0000')
    }
}

foreach ($relative in @('03_模板与清单\PDF全文登记.md')) {
    $pdfTemplatePath = Join-Path $root $relative
    if (-not (Test-Path -LiteralPath $pdfTemplatePath -PathType Leaf)) { continue }
    $pdfTemplate = Get-Content -Raw -Encoding UTF8 -LiteralPath $pdfTemplatePath
    if (-not [regex]::IsMatch($pdfTemplate, '(?m)^\|\s*PDF record ID\s*\|')) {
        $errors.Add("PDF registry must use immutable PDF record ID as its first column: $relative")
    }
    foreach ($token in @(
        'Supersedes', 'PDF record ID format: PDF-0001', 'project-wide unique', 'append-only', 'never reused',
        'move/rename with identical SHA-256 keeps the ID',
        'changed file bytes or a new SHA-256 creates a new PDF record ID'
    )) {
        if (-not $pdfTemplate.Contains($token)) {
            $errors.Add("Reusable PDF registry missing ID-contract token '$token': $relative")
        }
    }
}

$aiTemplatePath = Join-Path $root '03_模板与清单\AI推断逐项溯源.md'
if (Test-Path -LiteralPath $aiTemplatePath -PathType Leaf) {
    $aiTemplate = Get-Content -Raw -Encoding UTF8 -LiteralPath $aiTemplatePath
    foreach ($token in @(
        'Item ID', 'Parent artifact', 'Parent row/field', 'Item type', 'Text/value', 'Basis E-ID/Ref ID', 'Basis reading depth', 'one provenance row per item',
        'Superseded by', 'Item ID format: AI-0001', 'project-wide unique', 'append-only', 'never reused',
        'substantive text/basis/type change', 'typo-only correction'
    )) {
        if (-not $aiTemplate.Contains($token)) {
            $errors.Add("Reusable AI provenance template missing token '$token'.")
        }
    }
}

foreach ($relative in $required) {
    $path = Join-Path $root $relative
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        $errors.Add("Missing required file: $relative")
    }
}

$stageDirs = @(Get-ChildItem -Directory -LiteralPath $root | Where-Object { $_.Name -like '02_*' })
$knowledgeDirs = @(Get-ChildItem -Directory -LiteralPath $root | Where-Object { $_.Name -like '01_*' })
$templateDirs = @(Get-ChildItem -Directory -LiteralPath $root | Where-Object { $_.Name -like '03_*' })
$projectDirs = @(Get-ChildItem -Directory -LiteralPath $root | Where-Object { $_.Name -like '10_*' -and (Test-Path -LiteralPath (Join-Path $_.FullName 'PROJECT_README.md')) })
if ($knowledgeDirs.Count -ne 1 -or @(Get-ChildItem -File -Filter '*.md' -LiteralPath $knowledgeDirs[0].FullName).Count -lt 9) {
    $errors.Add('Expected one 01_* knowledge directory with at least 9 Markdown files.')
}
if ($stageDirs.Count -ne 1 -or @(Get-ChildItem -File -Filter '*.md' -LiteralPath $stageDirs[0].FullName).Count -ne 10) {
    $errors.Add('Expected exactly 10 Markdown SOP files in one 02_* stage directory.')
}
if ($templateDirs.Count -ne 1 -or @(Get-ChildItem -File -Filter '*.md' -LiteralPath $templateDirs[0].FullName).Count -lt 29) {
    $errors.Add('Expected one 03_* template directory with at least 29 Markdown templates.')
}
if ($projectDirs.Count -ne 1) {
    $errors.Add('Expected exactly one 10_* project template containing PROJECT_README.md.')
}

if ($projectDirs.Count -eq 1) {
    $projectRequired = @(
        'AGENTS.md',
        'sources\endnote_export\README.md',
        'sources\endnote_export\master\README.md',
        'sources\endnote_export\by_section\README.md',
        'sources\fulltext\inbox\README.md',
        'sources\fulltext\verified\README.md',
        'evidence\abstract_corpus.md',
        'evidence\ai_provenance.md',
        'evidence\eid_registry.md',
        'evidence\endnote_export_manifest.md',
        'evidence\ref_locator_map.md',
        'evidence\fulltext_triage.md',
        'evidence\pdf_registry.md',
        'evidence\evidence_matrix.md',
        'references\ref_registry.md',
        'working\argument_map.md',
        'working\citation_locator_cleanup.md',
        'working\export_diff_template.md',
        'working\paragraph_workbench.md',
        'working\reverse_outline.md'
    )
    foreach ($relative in $projectRequired) {
        if (-not (Test-Path -LiteralPath (Join-Path $projectDirs[0].FullName $relative) -PathType Leaf)) {
            $errors.Add("Project template missing: $relative")
        }
    }

    $projectContentChecks = @{
        'AGENTS.md' = @('EndNote 全库导出', 'TXT', 'PDF', 'AUTHOR CHECK: citation needed', 'verified', '〔E-', '六个关卡', 'AI-0001', 'PDF-0001', 'Superseded by', 'Supersedes')
        'PROJECT_README.md' = @('EndNote 全库导出', '章节定位号', 'sources/endnote_export/master', 'sources/fulltext/verified', 'AI-0001', 'PDF-0001', 'append-only', 'never reused')
        'evidence\abstract_corpus.md' = @(
            'Export ID',
            'Identity key',
            'TXT/摘要记录的 Reading depth 只允许 `M/A`',
            'F 仅在关联并阅读 `sources/fulltext/verified/` 中的 PDF 后',
            'AI provenance item IDs',
            'Lifecycle status'
        )
        'evidence\ai_provenance.md' = @('Item ID', 'Parent artifact', 'Parent row/field', 'Item type', 'Text/value', 'Basis E-ID/Ref ID', 'Basis reading depth', 'one provenance row per item', 'Superseded by', 'Item ID format: AI-0001', 'project-wide unique', 'append-only', 'never reused', 'substantive text/basis/type change', 'typo-only correction')
        'evidence\eid_registry.md' = @('Current max E-ID', 'retired', 'never reuse')
        'evidence\endnote_export_manifest.md' = @('Difference report path')
        'evidence\fulltext_triage.md' = @('PDF record ID')
        'evidence\pdf_registry.md' = @('PDF record ID', 'Supersedes', 'Original filename', 'SHA-256', 'Match basis', 'Verified date', 'Read/verified date', 'Source-location status', 'PDF record ID format: PDF-0001', 'project-wide unique', 'append-only', 'never reused', 'move/rename with identical SHA-256 keeps the ID', 'changed file bytes or a new SHA-256 creates a new PDF record ID')
        'evidence\evidence_matrix.md' = @('Section locator', 'PDF record ID', 'AI provenance item IDs')
        'references\ref_registry.md' = @('E-ID', 'Section locator', 'Export ID', 'Source TXT / PDF record ID')
        'working\paragraph_workbench.md' = @('Section locators', 'Source basis', 'AI provenance item IDs')
    }
    foreach ($relative in $projectContentChecks.Keys) {
        $contentPath = Join-Path $projectDirs[0].FullName $relative
        if (-not (Test-Path -LiteralPath $contentPath -PathType Leaf)) {
            continue
        }
        $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $contentPath
        foreach ($token in $projectContentChecks[$relative]) {
            if (-not $content.Contains($token)) {
                $errors.Add("Project template missing token '$token' in $relative")
            }
        }
    }

    $abstractCorpusPath = Join-Path $projectDirs[0].FullName 'evidence\abstract_corpus.md'
    if (Test-Path -LiteralPath $abstractCorpusPath -PathType Leaf) {
        $abstractCorpus = Get-Content -Raw -Encoding UTF8 -LiteralPath $abstractCorpusPath
        if ($abstractCorpus.Contains('| M/A/F/U |')) {
            $errors.Add('Project template abstract corpus must not offer F for TXT/abstract-only records.')
        }
    }

    foreach ($relative in @('evidence\eid_registry.md')) {
        $registryPath = Join-Path $projectDirs[0].FullName $relative
        if (Test-Path -LiteralPath $registryPath -PathType Leaf) {
            $registry = Get-Content -Raw -Encoding UTF8 -LiteralPath $registryPath
            if ([regex]::IsMatch($registry, '(?m)^\|\s*E-\d{4}\s*\|')) {
                $errors.Add("Blank E-ID registry contains a preallocated E-ID data row: $relative")
            }
            if (-not $registry.Contains('first actual allocation is E-0001')) {
                $errors.Add("Blank E-ID registry missing first-allocation rule: $relative")
            }
        }
    }

    $projectPdfRegistryPath = Join-Path $projectDirs[0].FullName 'evidence\pdf_registry.md'
    if (Test-Path -LiteralPath $projectPdfRegistryPath -PathType Leaf) {
        $projectPdfRegistry = Get-Content -Raw -Encoding UTF8 -LiteralPath $projectPdfRegistryPath
        if (-not [regex]::IsMatch($projectPdfRegistry, '(?m)^\|\s*PDF record ID\s*\|')) {
            $errors.Add('Project PDF registry must use immutable PDF record ID as its first column.')
        }
        foreach ($token in @('不可变', '唯一事实源')) {
            if (-not $projectPdfRegistry.Contains($token)) {
                $errors.Add("Project PDF registry missing identity rule '$token'.")
            }
        }
    }

    $projectStatePath = Join-Path $projectDirs[0].FullName 'project_state.md'
    if (Test-Path -LiteralPath $projectStatePath -PathType Leaf) {
        $projectState = Get-Content -Raw -Encoding UTF8 -LiteralPath $projectStatePath
        if ($projectState.Contains('eid_current_max')) {
            $errors.Add('project_state.md must not duplicate the writable Current max E-ID.')
        }
    }

    $currentMaxWriters = @(
        Get-ChildItem -Recurse -File -Filter '*.md' -LiteralPath $projectDirs[0].FullName |
            Select-String -Pattern '^\s*-\s*Current max E-ID\s*[：:]' -Encoding UTF8
    )
    if ($currentMaxWriters.Count -ne 1) {
        $errors.Add("Copied project must contain exactly one writable Current max E-ID line; found $($currentMaxWriters.Count).")
    } else {
        $writerRelative = $currentMaxWriters[0].Path.Substring($projectDirs[0].FullName.Length).TrimStart('\')
        if ($writerRelative -ne 'evidence\eid_registry.md') {
            $errors.Add("Writable Current max E-ID must be in evidence\eid_registry.md; found $writerRelative")
        }
        if ($currentMaxWriters[0].Line.Trim() -ne '- Current max E-ID：E-0000') {
            $errors.Add('Blank project E-ID registry must initialize exactly to: - Current max E-ID：E-0000')
        }
    }

    $blankAllocationFiles = @(
        'evidence\pdf_registry.md',
        'evidence\ai_provenance.md',
        'evidence\abstract_corpus.md',
        'evidence\evidence_matrix.md',
        'evidence\fulltext_triage.md',
        'working\paragraph_workbench.md'
    )
    foreach ($relative in $blankAllocationFiles) {
        $contentPath = Join-Path $projectDirs[0].FullName $relative
        if (-not (Test-Path -LiteralPath $contentPath -PathType Leaf)) { continue }
        $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $contentPath
        $dangling = [regex]::Matches($content, '(?m)^\|(?!\s*(?:Item ID|PDF record ID|E-ID|Ref ID|Field|---)\s*\|)[^\r\n]*(?<![A-Za-z0-9-])(?:PDF|AI)-\d{4}(?![A-Za-z0-9-])[^\r\n]*$')
        if ($dangling.Count -gt 0) {
            $errors.Add("Blank project table contains apparent allocated PDF/AI ID in $relative`: $($dangling[0].Value)")
        }
    }

    $projectForbiddenFields = [ordered]@{
        'evidence\abstract_corpus.md' = @('Item type/source status', 'Basis E-ID/Ref ID')
        'evidence\fulltext_triage.md' = @('PDF path', 'PDF SHA-256')
        'evidence\evidence_matrix.md' = @('PDF path', 'Item type/source status', 'Basis E-ID/Ref ID')
        'references\ref_registry.md' = @('Source TXT/PDF')
        'working\paragraph_workbench.md' = @('Inference/advice basis E-ID/Ref ID')
    }
    foreach ($relative in $projectForbiddenFields.Keys) {
        $contentPath = Join-Path $projectDirs[0].FullName $relative
        if (-not (Test-Path -LiteralPath $contentPath -PathType Leaf)) { continue }
        $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $contentPath
        foreach ($token in $projectForbiddenFields[$relative]) {
            if ($content.Contains($token)) {
                $errors.Add("Project template contains duplicated/obsolete field '$token' in $relative")
            }
        }
    }
}

$agentsPath = Join-Path $root 'AGENTS.md'
if (Test-Path -LiteralPath $agentsPath -PathType Leaf) {
    $agents = Get-Content -Raw -Encoding UTF8 -LiteralPath $agentsPath
    $agentTokenPatterns = @(
        '\u5BFC\u5165',
        '\u8303\u56F4',
        '\u5168\u6587',
        '\u6846\u67B6',
        '\u4E3B\u5F20',
        '\u7ED3\u8BBA',
        'M/A/F/U',
        'A\s+\u5FC5\u987B\u83B7\u53D6',
        'B\s+\u5EFA\u8BAE\u83B7\u53D6',
        'C\s+\u6682\u4E0D\u9700\u8981',
        '\u539F\u59CB\u5BFC\u51FA\u53EA\u8BFB',
        'EndNote\s+全库导出',
        '稳定\s*E-ID',
        '章节定位号',
        'sources/endnote_export/master',
        'sources/fulltext/verified',
        'TXT.*PDF',
        'AUTHOR CHECK:\s*citation needed',
        '〔E-'
    )
    foreach ($pattern in $agentTokenPatterns) {
        if (-not [regex]::IsMatch($agents, $pattern)) {
            $errors.Add("AGENTS.md missing required workflow pattern: $pattern")
        }
    }
}

$workflowContentChecks = [ordered]@{
    '00_导航\EndNote分组双编号工作流使用说明.md' = @(
        'Item ID format: AI-0001',
        'PDF record ID format: PDF-0001',
        'substantive text/basis/type change',
        'typo-only correction',
        'move/rename with identical SHA-256 keeps the ID',
        'changed file bytes or a new SHA-256 creates a new PDF record ID'
    )
    '02_阶段SOP\02_筛选与证据矩阵.md' = @(
        '仅在 PDF 已匹配 E-ID、登记于 `sources/fulltext/verified/`、实际阅读全文并完成核验，且抽取原文位置后，才将阅读状态更新为 F',
        '仅获得或下载 PDF 不得标为 F'
    )
    '03_模板与清单\EndNote摘要导入预检.md' = @(
        '原始导出文件只读保存；结构化 manifest 与 evidence 产物写入 `evidence/`，异常和中间产物写入 `working/`',
        '## 6. 导入',
        '作者已通过 Q-IMPORT 决定确认导入策略。'
    )
    '03_模板与清单\投稿前质量闸门.md' = @(
        'AI 生成的分类、解释和建议均已标为推断/建议，逐项列出依据 E-ID/Ref ID，且未冒充来源原话。'
    )
}
foreach ($relative in $workflowContentChecks.Keys) {
    $contentPath = Join-Path $root $relative
    if (-not (Test-Path -LiteralPath $contentPath -PathType Leaf)) {
        $errors.Add("Missing workflow enforcement file: $relative")
        continue
    }
    $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $contentPath
    foreach ($token in $workflowContentChecks[$relative]) {
        if (-not $content.Contains($token)) {
            $errors.Add("Workflow enforcement missing token '$token' in $relative")
        }
    }
}

$workflowForbiddenContent = [ordered]@{
    '02_阶段SOP\02_筛选与证据矩阵.md' = @('获得全文后更新 F 状态')
    '03_模板与清单\EndNote摘要导入预检.md' = @(
        '所有解析结果写入 `working/`',
        '材料导入关卡',
        '作者已通过 Q1 确认导入策略。'
    )
}
foreach ($relative in $workflowForbiddenContent.Keys) {
    $contentPath = Join-Path $root $relative
    if (-not (Test-Path -LiteralPath $contentPath -PathType Leaf)) {
        continue
    }
    $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $contentPath
    foreach ($token in $workflowForbiddenContent[$relative]) {
        if ($content.Contains($token)) {
            $errors.Add("Workflow enforcement contains forbidden token '$token' in $relative")
        }
    }
}

$executionRecordRelative = '90_维护\设计记录\2026-07-13-EndNote分组双编号工作流执行记录.md'
$executionRecordPath = Join-Path $root $executionRecordRelative
if (-not (Test-Path -LiteralPath $executionRecordPath -PathType Leaf)) {
    $errors.Add("Missing execution record: $executionRecordRelative")
} else {
    $executionRecord = Get-Content -Raw -Encoding UTF8 -LiteralPath $executionRecordPath
    foreach ($token in @(
        'Task 3：historical',
        '历史证据限制',
        'Task 5：resolved',
        '当前审计已拒绝 DOI-like、作者、期刊和结果字段污染'
    )) {
        if (-not $executionRecord.Contains($token)) {
            $errors.Add("Execution record missing resolved/historical token '$token'.")
        }
    }
    if ($executionRecord.Contains('尚未主动拒绝未来夹带的 DOI、真实作者/期刊或结果模式')) {
        $errors.Add('Execution record retains obsolete unresolved Task 5 synthetic-audit note.')
    }
}

$markdownFiles = @(Get-ChildItem -Recurse -File -Filter '*.md' -LiteralPath $root)
$linkPattern = [regex]'\[[^\]]+\]\(([^)]+)\)'
foreach ($file in $markdownFiles) {
    $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName
    foreach ($match in $linkPattern.Matches($content)) {
        $target = $match.Groups[1].Value.Trim()
        if ($target -match '^(https?://|mailto:|#)') { continue }
        $target = $target.Split('#')[0]
        if ([string]::IsNullOrWhiteSpace($target)) { continue }
        $candidate = [System.IO.Path]::GetFullPath((Join-Path $file.DirectoryName $target))
        if (-not $candidate.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase)) {
            $errors.Add("Link escapes repository: $($file.FullName) -> $target")
        } elseif (-not (Test-Path -LiteralPath $candidate)) {
            $errors.Add("Broken local link: $($file.FullName) -> $target")
        }
    }
}

$emptyFiles = @(Get-ChildItem -Recurse -File -LiteralPath $root | Where-Object { $_.Length -eq 0 })
foreach ($file in $emptyFiles) {
    $relative = $file.FullName.Substring($root.Length).TrimStart('\')
    if ($relative -like '99_*') {
        $warnings.Add("Quarantined empty file: $relative")
    } else {
        $errors.Add("Unexpected empty file: $relative")
    }
}

Write-Output "Markdown files: $($markdownFiles.Count)"
Write-Output "Required root files: $($required.Count)"
foreach ($warning in $warnings) { Write-Warning $warning }
if ($errors.Count -gt 0) {
    foreach ($item in $errors) { Write-Error $item -ErrorAction Continue }
    exit 1
}

Write-Output 'AUDIT PASS'
