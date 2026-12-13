$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

. (Join-Path $PSScriptRoot "layout-template.ps1")
. (Join-Path $PSScriptRoot "data-hubs.ps1")
. (Join-Path $PSScriptRoot "data-reviews.ps1")
. (Join-Path $PSScriptRoot "data-comparisons.ps1")
. (Join-Path $PSScriptRoot "data-foundations.ps1")
. (Join-Path $PSScriptRoot "data-guides-a-d.ps1")
. (Join-Path $PSScriptRoot "data-guides-e-h.ps1")
. (Join-Path $PSScriptRoot "data-tools.ps1")

$allNewPages = @()
$allNewPages += $script:HubPages
$allNewPages += $script:ReviewPages
$allNewPages += $script:ComparisonPages
$allNewPages += $script:FoundationPages
$allNewPages += $script:GuidesADPages
$allNewPages += $script:GuidesEHPages
$allNewPages += $script:ToolPages

Write-Output "Total planned new pages collected: $($allNewPages.Count)"

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$seenFiles = @{}

foreach ($p in $allNewPages) {
  if ($seenFiles.ContainsKey($p.FileName)) {
    throw "Duplicate FileName detected: $($p.FileName)"
  }
  $seenFiles[$p.FileName] = $true

  $schemaType = if ($p.ContainsKey("SchemaType") -and $p.SchemaType) { $p.SchemaType } else { "Article" }
  $incTools = if ($p.ContainsKey("IncludeSoftwareTools")) { [bool]$p.IncludeSoftwareTools } else { $false }
  $heroActions = if ($p.ContainsKey("HeroActionsHtml")) { $p.HeroActionsHtml } else { "" }

  $html = Build-SoftwarePageHtml `
    -FileName $p.FileName `
    -Title $p.Title `
    -MetaDescription $p.MetaDescription `
    -H1 $p.H1 `
    -Lead $p.Lead `
    -Breadcrumbs $p.Breadcrumbs `
    -BodyHtml $p.BodyHtml `
    -SchemaType $schemaType `
    -IncludeSoftwareTools $incTools `
    -IncludeDisclosure $true `
    -HeroActionsHtml $heroActions

  $outPath = Join-Path $repoRoot $p.FileName
  [System.IO.File]::WriteAllText($outPath, $html, $utf8NoBom)
}

Write-Output "Generated $($seenFiles.Count) Business Software HTML pages in $repoRoot"
