<#
.SYNOPSIS
  Mechanical validator for obsidian-agent-harness vault and optional target code repo.
.EXAMPLE
  .\scripts\validate_harness.ps1
  .\scripts\validate_harness.ps1 -CodeRepo ..\my-service-server
#>
param(
    [string]$VaultRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path,
    [string]$CodeRepo = ""
)

$ErrorActionPreference = "Stop"
$failures = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

function Add-Failure([string]$msg) { $failures.Add($msg) }
function Add-Warning([string]$msg) { $warnings.Add($msg) }

$VaultRoot = (Resolve-Path $VaultRoot).Path
$mdFiles = Get-ChildItem -Path $VaultRoot -Recurse -Filter "*.md" |
    Where-Object { $_.FullName -notmatch '\\\.git(\\|$)' -and $_.FullName -notmatch '\\\.trash(\\|$)' }

# 1. Legacy activeContext.md check & 50-line cap for active_context.md
foreach ($f in $mdFiles) {
    $rel = $f.FullName.Substring($VaultRoot.Length + 1) -replace '\\', '/'
    if ($f.Name -ceq "activeContext.md") {
        Add-Failure "[NAMING] Legacy camelCase file found: $rel (rename to active_context.md)"
    }
    if ($f.Name -ceq "active_context.md") {
        $lineCount = ([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8) -split "`r?`n").Count
        if ($lineCount -gt 50) {
            Add-Failure "[HANDOFF] $rel exceeds 50-line cap ($lineCount lines)"
        }
    }
}

# 2. Filename snake_case.md, YAML Frontmatter, Broken Links, and Secret Scan
$allowedNames = @("AGENTS.md", "README.md", "README.en.md")
$secretPatterns = @(
    @{ Name = "AWS Access Key"; Regex = 'AKIA[0-9A-Z]{16}' },
    @{ Name = "GitHub PAT";     Regex = 'ghp_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}' },
    @{ Name = "API Secret Key"; Regex = 'sk-[A-Za-z0-9_-]{20,}' },
    @{ Name = "Private Key";    Regex = '-----BEGIN (RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----' },
    @{ Name = "JWT Token";      Regex = 'eyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}' }
)

foreach ($f in $mdFiles) {
    $rel = $f.FullName.Substring($VaultRoot.Length + 1) -replace '\\', '/'
    $text = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)

    # 2a. Filename convention
    if (($allowedNames -notcontains $f.Name) -and ($f.Name -cnotmatch '^[a-z0-9_]+\.md$')) {
        Add-Failure "[NAMING] Non-snake_case filename: $rel"
    }

    # 2b. YAML Frontmatter check (skip README*)
    if ($f.Name -notmatch '^README(\.[a-z]{2})?\.md$') {
        if ($text -match '(?s)^---\r?\n(.*?)\r?\n---') {
            $fm = $matches[1]
            if ($fm -notmatch '(?m)^description:\s*\S+') { Add-Failure "[FRONTMATTER] Missing 'description' in $rel" }
            if ($fm -notmatch '(?m)^layer:\s*\S+')       { Add-Failure "[FRONTMATTER] Missing 'layer' in $rel" }
        } else {
            Add-Failure "[FRONTMATTER] Missing YAML frontmatter block in $rel"
        }
    }

    # 2c. Secret scan
    foreach ($pat in $secretPatterns) {
        if ($text -match $pat.Regex) {
            Add-Failure "[SECRET] Potential $($pat.Name) leaked in $rel (mask with <REDACTED>)"
        }
    }

    # 2d. Broken relative Markdown links
    $bodyNoCode = [regex]::Replace($text, '(?s)```.*?```', '')
    $bodyNoCode = [regex]::Replace($bodyNoCode, '`[^`]+`', '')
    foreach ($m in [regex]::Matches($bodyNoCode, '\[([^\]]*)\]\(([^)]+)\)')) {
        $target = $m.Groups[2].Value.Trim()
        if ($target -match '^(https?://|mailto:|#)') { continue }
        $tpath = ($target -split '#')[0]
        if ([string]::IsNullOrWhiteSpace($tpath)) { continue }
        $resolved = [IO.Path]::GetFullPath((Join-Path $f.DirectoryName $tpath))
        if (-not (Test-Path $resolved)) {
            Add-Failure "[LINK] Broken relative link in $rel -> $target"
        }
    }
}

# 3. Optional target code repository diff validation
if (-not [string]::IsNullOrWhiteSpace($CodeRepo)) {
    if (-not (Test-Path $CodeRepo)) {
        Add-Failure "[CODEREPO] Path not found: $CodeRepo"
    } else {
        $codePath = (Resolve-Path $CodeRepo).Path
        $diffText = (& git -C $codePath diff --unified=0 HEAD 2>$null) -join "`n"
        $addedLines = ($diffText -split "`n") | Where-Object { $_ -match '^\+[^+]' }
        foreach ($line in $addedLines) {
            if ($line -match '(\.skip\s*\(|\bxit\s*\(|\bxdescribe\s*\(|@Disabled|@Ignore)') {
                Add-Failure "[CHEATING] Test skip/disable pattern added in code diff: $($line.Trim())"
            }
            if ($line -match 'catch\s*\([^)]*\)\s*\{\s*\}') {
                Add-Failure "[HYGIENE] Empty catch block added in code diff: $($line.Trim())"
            }
        }
        $changedFiles = (& git -C $codePath diff --name-only --diff-filter=AM HEAD 2>$null)
        foreach ($cf in $changedFiles) {
            if ([string]::IsNullOrWhiteSpace($cf)) { continue }
            if ($cf -match '(test|spec|__tests__|migrations|\.md$|\.json$|\.lock$|\.sql$|\.d\.ts$)') { continue }
            $fullCf = Join-Path $codePath $cf
            if (Test-Path $fullCf) {
                $cfLines = ([IO.File]::ReadAllText($fullCf) -split "`r?`n").Count
                if ($cfLines -gt 300) {
                    Add-Failure "[HYGIENE] Modified source file exceeds 300-line cap: $cf ($cfLines lines)"
                }
            }
        }
    }
}

Write-Output "=== obsidian-agent-harness validation ==="
Write-Output "Checked $($mdFiles.Count) markdown files in $VaultRoot"
if ($warnings.Count -gt 0) {
    Write-Output "`nWARNINGS ($($warnings.Count)):"
    $warnings | ForEach-Object { Write-Output "  - $_" }
}
if ($failures.Count -gt 0) {
    Write-Output "`nFAILURES ($($failures.Count)):"
    $failures | ForEach-Object { Write-Output "  - $_" }
    exit 1
}

Write-Output "RESULT: PASS (0 failures)"
exit 0
