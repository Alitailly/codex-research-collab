<#
.SYNOPSIS
    Verifies the Codex cross-conversation research & collaboration pilot deployment.
.DESCRIPTION
    Checks:
    1. Host strict startup config check (`codex.exe app-server --print-startup-config --strict-config`) inside `pilot\`.
    2. Existence and byte-for-byte SHA-256 parity for all 9 installed files vs. `drafts\`.
    3. Explicit-invocation policy (`allow_implicit_invocation: false`) on `grill-with-research`.
    4. Non-intrusion boundaries (absence of `~/.codex/AGENTS.md` and `~/.codex/agents/reviewer.toml`).
    5. Clean `pilot\GLOSSARY.md` (no external search lexicon contamination).
#>

[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$pilotDir = Join-Path $repoRoot 'pilot'
$homeDir = $env:USERPROFILE
$failures = 0

function Write-CheckResult {
    param(
        [bool]$Passed,
        [string]$Label,
        [string]$Detail = ''
    )
    if ($Passed) {
        if ($Detail) {
            Write-Host "[PASS] $Label ($Detail)"
        } else {
            Write-Host "[PASS] $Label"
        }
    } else {
        $script:failures++
        if ($Detail) {
            Write-Host "[FAIL] $Label ($Detail)" -ForegroundColor Red
        } else {
            Write-Host "[FAIL] $Label" -ForegroundColor Red
        }
    }
}

# 1. Host strict startup config check inside pilot\
if (-not (Test-Path -LiteralPath $pilotDir -PathType Container)) {
    Write-CheckResult -Passed $false -Label 'Pilot directory exists' -Detail $pilotDir
} else {
    Push-Location $pilotDir
    try {
        $codexPath = $null
        $codexExeCmd = Get-Command 'codex.exe' -ErrorAction SilentlyContinue
        if ($codexExeCmd) {
            $codexPath = $codexExeCmd.Source
        } else {
            $appx = Get-AppxPackage 'OpenAI.Codex' -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($appx -and $appx.InstallLocation) {
                $desktopCodex = Join-Path $appx.InstallLocation 'app\resources\codex.exe'
                if (Test-Path -LiteralPath $desktopCodex -PathType Leaf) {
                    $codexPath = $desktopCodex
                }
            }
        }
        if (-not $codexPath) {
            $codexCmdShim = Get-Command 'codex.cmd' -ErrorAction SilentlyContinue
            if ($codexCmdShim) {
                $codexPath = $codexCmdShim.Source
            }
        }

        if (-not $codexPath) {
            Write-CheckResult -Passed $false -Label 'codex.exe / codex.cmd available'
        } else {
            $startupOutput = & $codexPath app-server --print-startup-config --strict-config 2>&1
            $exitCode = $LASTEXITCODE
            $outText = ($startupOutput | Out-String).Trim()
            Write-CheckResult -Passed ($exitCode -eq 0) -Label 'Host strict startup config check' -Detail "exit=$exitCode; bin=$codexPath; $outText"
        }
    } finally {
        Pop-Location
    }
}

# 2. All 9 installed files exist and match drafts\* SHA-256 hashes
$filePairs = @(
    @{
        Draft     = Join-Path $repoRoot 'drafts\skills\deep-research\SKILL.md'
        Installed = Join-Path $homeDir '.agents\skills\deep-research\SKILL.md'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\skills\deep-research\agents\openai.yaml'
        Installed = Join-Path $homeDir '.agents\skills\deep-research\agents\openai.yaml'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\skills\deep-research\references\tools.md'
        Installed = Join-Path $homeDir '.agents\skills\deep-research\references\tools.md'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\skills\deep-research\references\report-template.md'
        Installed = Join-Path $homeDir '.agents\skills\deep-research\references\report-template.md'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\agents\researcher.toml'
        Installed = Join-Path $homeDir '.codex\agents\researcher.toml'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\research-cards\_TEMPLATE.md'
        Installed = Join-Path $homeDir '.codex\research-cards\_TEMPLATE.md'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\skills\grill-with-research\SKILL.md'
        Installed = Join-Path $homeDir '.agents\skills\grill-with-research\SKILL.md'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\skills\grill-with-research\agents\openai.yaml'
        Installed = Join-Path $homeDir '.agents\skills\grill-with-research\agents\openai.yaml'
    },
    @{
        Draft     = Join-Path $repoRoot 'drafts\AGENTS.pilot.md'
        Installed = Join-Path $pilotDir 'AGENTS.md'
    }
)

foreach ($pair in $filePairs) {
    $draftExists = Test-Path -LiteralPath $pair.Draft -PathType Leaf
    $instExists = Test-Path -LiteralPath $pair.Installed -PathType Leaf
    if (-not $draftExists -or -not $instExists) {
        Write-CheckResult -Passed $false -Label "SHA-256 parity: $($pair.Installed)" -Detail "draftExists=$draftExists, installedExists=$instExists"
        continue
    }
    $draftHash = (Get-FileHash -LiteralPath $pair.Draft -Algorithm SHA256).Hash
    $instHash = (Get-FileHash -LiteralPath $pair.Installed -Algorithm SHA256).Hash
    $match = ($draftHash -eq $instHash)
    Write-CheckResult -Passed $match -Label "SHA-256 parity: $($pair.Installed)" -Detail $instHash
}

# 3. Verify allow_implicit_invocation: false in grill-with-research\agents\openai.yaml
$grillYamlPath = Join-Path $homeDir '.agents\skills\grill-with-research\agents\openai.yaml'
if (-not (Test-Path -LiteralPath $grillYamlPath -PathType Leaf)) {
    Write-CheckResult -Passed $false -Label 'grill-with-research openai.yaml exists' -Detail $grillYamlPath
} else {
    $yamlContent = Get-Content -LiteralPath $grillYamlPath -Raw -Encoding UTF8
    $policyDisabled = $yamlContent -match '(?m)^\s*allow_implicit_invocation:\s*false\s*$'
    Write-CheckResult -Passed $policyDisabled -Label 'grill-with-research allow_implicit_invocation: false'
}

# 4. Verify absence of ~/.codex/AGENTS.md and ~/.codex/agents/reviewer.toml
$globalAgentsPath = Join-Path $homeDir '.codex\AGENTS.md'
$reviewerTomlPath = Join-Path $homeDir '.codex\agents\reviewer.toml'
Write-CheckResult -Passed (-not (Test-Path -LiteralPath $globalAgentsPath)) -Label 'Absence of ~/.codex/AGENTS.md' -Detail $globalAgentsPath
Write-CheckResult -Passed (-not (Test-Path -LiteralPath $reviewerTomlPath)) -Label 'Absence of ~/.codex/agents/reviewer.toml' -Detail $reviewerTomlPath

# 5. Verify clean pilot\GLOSSARY.md
$pilotGlossaryPath = Join-Path $pilotDir 'GLOSSARY.md'
if (-not (Test-Path -LiteralPath $pilotGlossaryPath -PathType Leaf)) {
    Write-CheckResult -Passed $false -Label 'Clean pilot\GLOSSARY.md' -Detail 'File missing'
} else {
    $glossaryContent = Get-Content -LiteralPath $pilotGlossaryPath -Raw -Encoding UTF8
    $hasHeader = $glossaryContent -match '# 项目术语表'
    $hasExternalLeak = ($glossaryContent -match '领域检索词表|领域质量尺子|外行说法|踩坑词') -or ($glossaryContent -match '(?m)^\|')
    $isClean = $hasHeader -and (-not $hasExternalLeak)
    Write-CheckResult -Passed $isClean -Label 'Clean pilot\GLOSSARY.md' -Detail "hasHeader=$hasHeader, externalLeak=$hasExternalLeak"
}

# 6. Static cross-file contract assertions (map.md handoff, 1-2 sample cap, 4-item gate, Method Card paused)
$deepSkillText = Get-Content -LiteralPath (Join-Path $homeDir '.agents\skills\deep-research\SKILL.md') -Raw -Encoding UTF8
$grillSkillText = Get-Content -LiteralPath (Join-Path $homeDir '.agents\skills\grill-with-research\SKILL.md') -Raw -Encoding UTF8
$templateText = Get-Content -LiteralPath (Join-Path $homeDir '.agents\skills\deep-research\references\report-template.md') -Raw -Encoding UTF8
$researcherText = Get-Content -LiteralPath (Join-Path $homeDir '.codex\agents\researcher.toml') -Raw -Encoding UTF8
$pilotAgentsText = Get-Content -LiteralPath (Join-Path $pilotDir 'AGENTS.md') -Raw -Encoding UTF8

$noLegacy23Samples = -not (
    ($deepSkillText -match '2[–-]3\s*(real|verified)?\s*samples') -or
    ($templateText -match '2[–-]3\s*(verified|opened)?\s*sample') -or
    ($researcherText -match '2[–-]3\s*real\s*samples')
)
$has12Samples = ($deepSkillText -match '1[–-]2\s*(real|verified)') -and ($templateText -match '1[–-]2') -and ($researcherText -match '1[–-]2\s*real\s*samples')
Write-CheckResult -Passed ($noLegacy23Samples -and $has12Samples) -Label 'Scout sample cap unified at 1-2 across skills/template/researcher'

$hasMapHandoff = ($grillSkillText -match 'docs/map\.md') -and ($deepSkillText -match 'docs/map\.md') -and ($researcherText -match 'docs/map\.md') -and ($pilotAgentsText -match 'docs/map\.md')
Write-CheckResult -Passed $hasMapHandoff -Label 'docs/map.md read-only handoff present across all entrypoints'

$hasRound1OverrideAndFreeze = ($grillSkillText -match 'Round 1 overrides') -and ($grillSkillText -match 'send_message') -and ($deepSkillText -match 'send_message')
Write-CheckResult -Passed $hasRound1OverrideAndFreeze -Label 'Round 1 no-recommendation override & mid-flight send_message ban present'

$has4ItemGate = ($grillSkillText -match '4-Item') -and ($deepSkillText -match '4-Item') -and ($templateText -match '4-Item')
Write-CheckResult -Passed $has4ItemGate -Label '4-Item transparent yardstick confirmation gate present'

$hasMethodCardPaused = ($deepSkillText -match 'PAUSED during pilot tuning') -and ($grillSkillText -match 'paused during pilot tuning') -and ($researcherText -match 'paused during pilot tuning') -and ($pilotAgentsText -match 'paused during pilot tuning')
Write-CheckResult -Passed $hasMethodCardPaused -Label 'Global Method Card read/write marked paused during pilot tuning'

$toolsText = Get-Content -LiteralPath (Join-Path $homeDir '.agents\skills\deep-research\references\tools.md') -Raw -Encoding UTF8
$hasDualHostPortability = (
    ($grillSkillText -match 'TypeName:\s*"self"') -and
    ($deepSkillText -match 'TypeName:\s*"self"') -and
    ($pilotAgentsText -match 'TypeName:\s*"self"') -and
    ($toolsText -match 'search_web') -and
    ($toolsText -match 'web_search')
)
Write-CheckResult -Passed $hasDualHostPortability -Label 'Cross-host Codex & Antigravity portability (TypeName: self + dual web search slots)'

Write-Host ''
if ($failures -eq 0) {
    Write-Host 'ALL CHECKS PASSED (0 failures).' -ForegroundColor Green
    exit 0
} else {
    Write-Host "VERIFICATION FAILED ($failures failure(s))." -ForegroundColor Red
    exit 1
}
