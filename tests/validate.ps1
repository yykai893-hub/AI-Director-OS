$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$failures = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

function Assert-True {
    param(
        [bool]$Condition,
        [string]$Message
    )

    if (-not $Condition) {
        $failures.Add($Message)
    }
}

function Read-Json {
    param([string]$RelativePath)

    $path = Join-Path $projectRoot $RelativePath
    try {
        return Get-Content -Raw -Encoding UTF8 -LiteralPath $path | ConvertFrom-Json
    }
    catch {
        $failures.Add("Invalid JSON: $RelativePath — $($_.Exception.Message)")
        return $null
    }
}

$requiredFiles = @(
    "CLAUDE.md",
    "README.md",
    "rules/pipeline.json",
    "rules/project-isolation.json",
    "projects/README.md",
    "templates/project-manifest.json",
    "templates/project-state.json",
    "templates/project-learning-index.json",
    "skills/director.md",
    "skills/aigc-director-agent.md",
    "skills/learning/SKILL.md",
    "data/learning/index.json",
    "tests/test_project_isolation.md",
    "tests/test_cinematic_grounding.md",
    "scripts/new-project.ps1"
)

foreach ($relativePath in $requiredFiles) {
    Assert-True (Test-Path -LiteralPath (Join-Path $projectRoot $relativePath)) "Missing required file: $relativePath"
}

$pipeline = Read-Json "rules/pipeline.json"
$isolation = Read-Json "rules/project-isolation.json"
$manifestTemplate = Read-Json "templates/project-manifest.json"
$stateTemplate = Read-Json "templates/project-state.json"
$learningIndex = Read-Json "data/learning/index.json"

if ($null -ne $pipeline) {
    Assert-True ($pipeline.source_of_truth -eq $true) "pipeline.json must declare source_of_truth=true"
    Assert-True ($pipeline.default_batch_size -eq 2) "Default batch size must be two narrative units"
    Assert-True ($pipeline.transitions.screenwriting_complete.continue -eq "enter_storyboard") "continue after screenwriting must enter storyboard"
    Assert-True ($pipeline.transitions.storyboard_complete.continue -eq "enter_prompt_supervision") "continue after storyboard must enter prompt supervision"
    Assert-True ($pipeline.transitions.prompt_supervision_complete.continue -eq "enter_next_batch_or_qa") "continue after prompt supervision must enter the next batch or QA"
    Assert-True ($pipeline.confirmation_policy.do_not_repeat_confirmation -eq $true) "A confirmed transition must not be confirmed twice"
}

if ($null -ne $stateTemplate -and $null -ne $pipeline) {
    foreach ($field in $pipeline.state_policy.required_fields) {
        Assert-True ($null -ne $stateTemplate.PSObject.Properties[$field]) "Project state template is missing field: $field"
    }
    Assert-True ($null -ne $stateTemplate.completed.PSObject.Properties["production_ready"]) "Project state template must track production_ready completion"
}

if ($null -ne $isolation) {
    Assert-True ($isolation.source_of_truth -eq $true) "project-isolation.json must declare source_of_truth=true"
    Assert-True ($isolation.max_active_projects -eq 1) "Only one project may be active at a time"
    Assert-True ($isolation.activation.no_active_project_means_neutral_context -eq $true) "No active project must produce neutral context"
    Assert-True ($isolation.activation.clear_previous_project_context_on_switch -eq $true) "Project switching must clear previous context"
    Assert-True ($isolation.loading.active_project_only -eq $true) "Only the active project may be loaded"
    Assert-True ($isolation.loading.forbid_sibling_project_reads -eq $true) "Sibling project reads must be forbidden"
    Assert-True ($isolation.learning.single_project_cannot_change_global_beliefs -eq $true) "A single project must not change global beliefs"
    Assert-True ($isolation.learning.global_pattern_min_distinct_projects -ge 2) "Global patterns must require at least two projects"
    Assert-True ($isolation.learning.project_style_preferences_are_never_global -eq $true) "Project style preferences must never become global"
}

if ($null -ne $manifestTemplate) {
    Assert-True ($manifestTemplate.load_by_default -eq $false) "Project manifest template must default to load_by_default=false"
    Assert-True ($manifestTemplate.isolation.mode -eq "strict") "Project manifest template must default to strict isolation"
}

if ($null -ne $learningIndex) {
    $actualBeliefs = @($learningIndex.beliefs.PSObject.Properties | Where-Object { $_.Value.status -eq "active" }).Count
    Assert-True ($learningIndex.stats.active_beliefs -eq $actualBeliefs) "Learning index reports active_beliefs=$($learningIndex.stats.active_beliefs), actual=$actualBeliefs"
    Assert-True ($learningIndex.stats.total_lessons -eq @($learningIndex.lessons.PSObject.Properties).Count) "Learning index total_lessons does not match lessons"
    Assert-True ($learningIndex.stats.total_patterns -eq @($learningIndex.patterns.PSObject.Properties).Count) "Learning index total_patterns does not match patterns"
    if ($learningIndex.stats.total_lessons -eq 0) {
        Assert-True ($learningIndex.report_schedule.status -eq "paused_no_lessons") "Global learning reports must pause while there are no lessons"
        Assert-True ($null -eq $learningIndex.next_report_due) "next_report_due must be null while learning reports are paused"
    }
}

$markdownFiles = Get-ChildItem -Path $projectRoot -Recurse -File -Filter "*.md"
$linkPattern = [regex]'\[[^\]]+\]\(([^)#]+(?:\.md|\.json|\.ps1|/))\)'

foreach ($file in $markdownFiles) {
    $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName
    foreach ($match in $linkPattern.Matches($content)) {
        $target = $match.Groups[1].Value
        if ($target -match '^(https?:|mailto:)') {
            continue
        }

        $resolved = Join-Path $file.DirectoryName $target
        Assert-True (Test-Path -LiteralPath $resolved) "Broken link: $($file.FullName) -> $target"
    }
}

$projectsRoot = Join-Path $projectRoot "projects"
$manifestFiles = @(
    Get-ChildItem -Path $projectsRoot -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { Get-Item -LiteralPath (Join-Path $_.FullName "project.json") -ErrorAction SilentlyContinue }
)
$protectedTerms = New-Object System.Collections.Generic.HashSet[string]

foreach ($manifestFile in $manifestFiles) {
    try {
        $manifest = Get-Content -Raw -Encoding UTF8 -LiteralPath $manifestFile.FullName | ConvertFrom-Json
    }
    catch {
        $failures.Add("Invalid project manifest: $($manifestFile.FullName)")
        continue
    }

    $directoryId = Split-Path -Leaf $manifestFile.DirectoryName
    Assert-True ($manifest.project_id -eq $directoryId) "Project id must match directory name: $($manifestFile.FullName)"
    Assert-True ($manifest.load_by_default -eq $false) "Project must not load by default: $($manifest.project_id)"
    Assert-True ($manifest.isolation.mode -eq "strict") "Project must use strict isolation: $($manifest.project_id)"
    Assert-True (@($manifest.isolation.protected_terms).Count -gt 0) "Project must declare protected_terms: $($manifest.project_id)"
    Assert-True (@($manifest.isolation.protected_terms) -contains $manifest.title) "protected_terms must include project title: $($manifest.project_id)"

    foreach ($term in @($manifest.isolation.protected_terms)) {
        if (-not [string]::IsNullOrWhiteSpace($term)) {
            $null = $protectedTerms.Add([string]$term)
        }
    }
}

Assert-True ($manifestFiles.Count -gt 0) "At least one isolated project manifest is required"

$sharedEntries = @("CLAUDE.md", "persona.md", "README.md", "CHANGELOG.md", "brain", "skills", "modes", "rules", "templates", "prompts", "stylebook", "shot_library", "worldbook", "character_library", "memory")
$sharedFiles = New-Object System.Collections.Generic.List[System.IO.FileInfo]

foreach ($entry in $sharedEntries) {
    $path = Join-Path $projectRoot $entry
    if (Test-Path -LiteralPath $path -PathType Leaf) {
        $sharedFiles.Add((Get-Item -LiteralPath $path))
    }
    elseif (Test-Path -LiteralPath $path -PathType Container) {
        foreach ($file in Get-ChildItem -Path $path -Recurse -File) {
            if ($file.Extension -in @(".md", ".json", ".ps1")) {
                $sharedFiles.Add($file)
            }
        }
    }
}

foreach ($term in $protectedTerms) {
    foreach ($file in $sharedFiles) {
        $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName
        Assert-True (-not $content.Contains($term)) "Project term leaked into shared file: '$term' -> $($file.FullName)"
    }
}

$agentRules = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "skills/aigc-director-agent.md")
Assert-True (-not $agentRules.Contains("references/examples/awakening-era")) "Shared agent rules must not link to a specific project example"

$sdPrompt = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "prompts/stable-diffusion.md")
Assert-True (-not $sdPrompt.Contains("cinematic shot, masterpiece, best quality, 8k, highly detailed")) "SD prompt still contains the forbidden generic quality-word prefix"

$pipelineTests = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "tests/test_project_pipeline.md")
Assert-True ($pipelineTests.Contains("pipeline-no-duplicate-storyboard-confirmation")) "Missing pipeline regression test for storyboard confirmation"
Assert-True ($pipelineTests.Contains("pipeline-no-duplicate-next-batch-confirmation")) "Missing pipeline regression test for next-batch confirmation"

$directorRules = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "skills/director.md")
Assert-True (-not $directorRules.Contains("Phase 2A-2")) "director.md contains a reference to the missing Phase 2A-2"

$isolationTests = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "tests/test_project_isolation.md")
foreach ($testId in @("isolation-no-active-project", "isolation-active-project-only", "isolation-clear-on-switch", "isolation-cross-session-recovery", "isolation-invalid-state-safe-stop", "isolation-project-learning-local", "isolation-global-learning-multi-project", "isolation-protected-term-leakage", "isolation-fast-prompt")) {
    Assert-True ($isolationTests.Contains($testId)) "Missing project isolation test: $testId"
}

$groundingTests = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "tests/test_cinematic_grounding.md")
foreach ($testId in @("grounding-story-beat", "grounding-physical-camera", "grounding-causal-environment", "grounding-motivated-light", "grounding-restraint-test", "grounding-stylized-project-exemption", "grounding-scene-specific-avoid", "grounding-non-narrative-exemption")) {
    Assert-True ($groundingTests.Contains($testId)) "Missing cinematic grounding test: $testId"
}

$promptCraft = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "skills/prompt-craft.md")
Assert-True ($promptCraft.Contains("3-5")) "Prompt Craft must select a small risk-based negative set"
Assert-True ($promptCraft.Contains("HDR")) "Prompt Craft must preserve explicit stylized-project exemptions"

$moodLight = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "skills/mood-light.md")
foreach ($sourceMapField in @("worldbook", "style profile", "Bloom")) {
    Assert-True ($moodLight.Contains($sourceMapField)) "Mood Light is missing project-aware source-map behavior: $sourceMapField"
}

try {
    $null = [ScriptBlock]::Create((Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "scripts/new-project.ps1")))
}
catch {
    $failures.Add("new-project.ps1 has a syntax error: $($_.Exception.Message)")
}

$today = Get-Date
$calendar = [System.Globalization.CultureInfo]::InvariantCulture.Calendar
$weekNumber = $calendar.GetWeekOfYear(
    $today,
    [System.Globalization.CalendarWeekRule]::FirstFourDayWeek,
    [DayOfWeek]::Monday
)
$currentWeek = "{0}-W{1:D2}" -f $today.Year, $weekNumber

if ($learningIndex.next_report_due -and $learningIndex.next_report_due -lt $currentWeek) {
    $warnings.Add("Learning report may be overdue: $($learningIndex.next_report_due)")
}

if ($failures.Count -gt 0) {
    Write-Host "Validation failed ($($failures.Count))" -ForegroundColor Red
    foreach ($failure in $failures) {
        Write-Host "  - $failure" -ForegroundColor Red
    }
    exit 1
}

Write-Host "Validation passed" -ForegroundColor Green
Write-Host "  Markdown files: $($markdownFiles.Count)"
Write-Host "  Active beliefs: $($learningIndex.stats.active_beliefs)"
Write-Host "  Isolated projects: $($manifestFiles.Count)"
Write-Host "  Protected project terms: $($protectedTerms.Count)"

foreach ($warning in $warnings) {
    Write-Host "  Warning: $warning" -ForegroundColor Yellow
}
