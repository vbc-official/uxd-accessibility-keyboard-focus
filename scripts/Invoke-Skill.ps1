<#
.SYNOPSIS
PowerShell runner for standalone skill repository uxd-accessibility-keyboard-focus.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/uxd-accessibility-keyboard-focus'
)

$ErrorActionPreference = 'Stop'
$SkillId = '289'
$SkillSlug = 'uxd-accessibility-keyboard-focus'
$RepoUrl = 'https://github.com/vbc-official/uxd-accessibility-keyboard-focus.git'

$RequiredInputs = @(
    @{ Field = 'Component / Page Scope'; Detail = 'List of interactive widgets, navigation landmarks, and dynamic overlays.' },
    @{ Field = 'Compliance Standard'; Detail = 'WCAG 2.2 AA / Section 508 / EN 301 549 requirements.' },
    @{ Field = 'Assistive Tech Matrix'; Detail = 'Target screen readers and browsers (NVDA/Chrome, VoiceOver/Safari, JAWS).' },
    @{ Field = 'Custom Shortcut Needs'; Detail = 'Any global keyboard shortcuts (e.g., Cmd+K palette) requiring conflict checks.' }
)
$Checklist = @(
    'Landmark and heading hierarchy map for core page templates.',
    'Keyboard interaction table per component (Tab, Enter, Space, Arrow, Escape behavior).',
    'Focus management spec for modals, drawers, and delete/undo flows.',
    'Keyboard-only & screen-reader verification log confirming zero traps and >= 3:1 focus contrast.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Keyboard Navigation, Focus Rings, Skip Links, and ARIA Patterns'
            Category = 'UI/UX & Design Systems'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
