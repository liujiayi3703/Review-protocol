[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [string]$Destination
)

$ErrorActionPreference = 'Stop'
$repositoryRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$templateCandidates = @(
    Get-ChildItem -Directory -LiteralPath $repositoryRoot |
        Where-Object { $_.Name -like '10_*' -and (Test-Path -LiteralPath (Join-Path $_.FullName 'PROJECT_README.md')) }
)
if ($templateCandidates.Count -ne 1) {
    throw "Expected exactly one 10_* template directory with PROJECT_README.md; found $($templateCandidates.Count)."
}
$templateRoot = $templateCandidates[0].FullName
$destinationFull = [System.IO.Path]::GetFullPath($Destination)

if (-not (Test-Path -LiteralPath $templateRoot)) {
    throw "Template not found: $templateRoot"
}

if (Test-Path -LiteralPath $destinationFull) {
    $existing = @(Get-ChildItem -Force -LiteralPath $destinationFull)
    if ($existing.Count -gt 0) {
        throw "Destination exists and is not empty: $destinationFull"
    }
} elseif ($PSCmdlet.ShouldProcess($destinationFull, 'Create review project directory')) {
    New-Item -ItemType Directory -Path $destinationFull | Out-Null
}

if ($PSCmdlet.ShouldProcess($destinationFull, "Copy review project template from $templateRoot")) {
    Get-ChildItem -Force -LiteralPath $templateRoot | Copy-Item -Destination $destinationFull -Recurse
    Write-Output "Created review project: $destinationFull"
}
