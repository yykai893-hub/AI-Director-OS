param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(?:-[a-z0-9]+)*$')]
    [string]$ProjectId,

    [Parameter(Mandatory = $true)]
    [string]$Title
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$projectsRoot = Join-Path $projectRoot "projects"
$target = Join-Path $projectsRoot $ProjectId
$resolvedProjectsRoot = [System.IO.Path]::GetFullPath($projectsRoot).TrimEnd('\') + '\'
$resolvedTarget = [System.IO.Path]::GetFullPath($target)

if (-not $resolvedTarget.StartsWith($resolvedProjectsRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Resolved project path escapes projects/: $resolvedTarget"
}

if (Test-Path -LiteralPath $resolvedTarget) {
    throw "Project already exists: $resolvedTarget"
}

New-Item -ItemType Directory -Path $resolvedTarget | Out-Null
New-Item -ItemType Directory -Path (Join-Path $resolvedTarget "memory\success") -Force | Out-Null
New-Item -ItemType Directory -Path (Join-Path $resolvedTarget "memory\failure") -Force | Out-Null
New-Item -ItemType Directory -Path (Join-Path $resolvedTarget "learning\lessons") -Force | Out-Null

$manifest = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "templates\project-manifest.json") | ConvertFrom-Json
$manifest.project_id = $ProjectId
$manifest.title = $Title
$manifest.isolation.protected_terms = @($Title)
$manifest | ConvertTo-Json -Depth 10 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $resolvedTarget "project.json")

$state = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "templates\project-state.json") | ConvertFrom-Json
$state.project_id = $ProjectId
$state.project_manifest = "projects/$ProjectId/project.json"
$state.title = $Title
$state.updated_at = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
$state | ConvertTo-Json -Depth 10 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $resolvedTarget "state.json")

$learning = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $projectRoot "templates\project-learning-index.json") | ConvertFrom-Json
$learning.project_id = $ProjectId
$learning.updated = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
$learning | ConvertTo-Json -Depth 10 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $resolvedTarget "learning\index.json")

$projectFiles = @{
    "style-profile.md" = "# $Title · 项目风格`r`n`r`n> 只属于 $ProjectId，不得写入全局规则。`r`n"
    "worldbook.md" = "# $Title · 世界观`r`n`r`n> 只在 $ProjectId 激活时加载。`r`n"
    "characters.md" = "# $Title · 角色`r`n`r`n> 所有具名角色只属于 $ProjectId。`r`n"
    "assets.md" = "# $Title · 资产`r`n`r`n> 所有资产引用只属于 $ProjectId。`r`n"
}

foreach ($entry in $projectFiles.GetEnumerator()) {
    Set-Content -Encoding UTF8 -LiteralPath (Join-Path $resolvedTarget $entry.Key) -Value $entry.Value
}

Write-Host "Created isolated project: $resolvedTarget"
Write-Host "Add all character names and distinctive visual terms to project.json isolation.protected_terms before use."
