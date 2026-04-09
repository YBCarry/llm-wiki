param(
  [Parameter(Mandatory=$true)][string]$SkillRoot,
  [Parameter(Mandatory=$true)][string]$Entry
)
$log = Join-Path $SkillRoot 'log.md'
$ts = Get-Date -Format 'yyyy-MM-dd'
$line = "`n## [$ts] $Entry`n"
Add-Content -LiteralPath $log -Value $line -Encoding utf8
Write-Output $log
