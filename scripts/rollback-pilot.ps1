<#
.SYNOPSIS
    Safely rolls back the Codex cross-conversation research & collaboration pilot deployment.
.DESCRIPTION
    Supports -WhatIf and -Confirm via ShouldProcess.
    Removes:
      - ~/.agents/skills/deep-research
      - ~/.agents/skills/grill-with-research
      - ~/.codex/agents/researcher.toml
    Restores:
      - pilot\AGENTS.md.bak -> pilot\AGENTS.md (if backup exists)
    Preserves:
      - Any user-created Method Cards in ~/.codex/research-cards/
      - ~/.codex/research-cards/_TEMPLATE.md unless -IncludeMethodCardTemplate is specified
#>

[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [switch]$IncludeMethodCardTemplate
)

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$pilotDir = Join-Path $repoRoot 'pilot'
$homeDir = $env:USERPROFILE

$dirTargets = @(
    (Join-Path $homeDir '.agents\skills\deep-research'),
    (Join-Path $homeDir '.agents\skills\grill-with-research')
)

foreach ($dirPath in $dirTargets) {
    if (Test-Path -LiteralPath $dirPath) {
        if ($PSCmdlet.ShouldProcess($dirPath, 'Remove installed skill directory')) {
            Remove-Item -LiteralPath $dirPath -Recurse -Force
            Write-Host "[REMOVED] $dirPath"
        }
    } else {
        Write-Host "[SKIP] Not present: $dirPath"
    }
}

$researcherToml = Join-Path $homeDir '.codex\agents\researcher.toml'
if (Test-Path -LiteralPath $researcherToml) {
    if ($PSCmdlet.ShouldProcess($researcherToml, 'Remove custom subagent definition')) {
        Remove-Item -LiteralPath $researcherToml -Force
        Write-Host "[REMOVED] $researcherToml"
    }
} else {
    Write-Host "[SKIP] Not present: $researcherToml"
}

$pilotAgents = Join-Path $pilotDir 'AGENTS.md'
$pilotAgentsBak = Join-Path $pilotDir 'AGENTS.md.bak'
if (Test-Path -LiteralPath $pilotAgentsBak -PathType Leaf) {
    if ($PSCmdlet.ShouldProcess($pilotAgents, "Restore from $pilotAgentsBak")) {
        Move-Item -LiteralPath $pilotAgentsBak -Destination $pilotAgents -Force
        Write-Host "[RESTORED] $pilotAgents from $pilotAgentsBak"
    }
} else {
    Write-Host "[SKIP] No backup present at $pilotAgentsBak; leaving $pilotAgents untouched."
}

$templatePath = Join-Path $homeDir '.codex\research-cards\_TEMPLATE.md'
if ($IncludeMethodCardTemplate) {
    if (Test-Path -LiteralPath $templatePath -PathType Leaf) {
        if ($PSCmdlet.ShouldProcess($templatePath, 'Remove Method Card template (preserving user cards)')) {
            Remove-Item -LiteralPath $templatePath -Force
            Write-Host "[REMOVED] $templatePath (user-created Method Cards preserved)"
        }
    } else {
        Write-Host "[SKIP] Not present: $templatePath"
    }
} else {
    Write-Host '[PRESERVED] ~/.codex/research-cards/ (all user-created Method Cards and _TEMPLATE.md kept; pass -IncludeMethodCardTemplate to remove _TEMPLATE.md).'
}
