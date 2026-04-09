param(
  [Parameter(Mandatory=$true)][string]$SkillRoot,
  [Parameter(Mandatory=$true)][string]$Title,
  [Parameter(Mandatory=$true)][string]$Summary,
  [string]$Section = 'Pages'
)
$index = Join-Path $SkillRoot 'index.md'
$entry = "- `$Title` — $Summary"
$content = Get-Content -LiteralPath $index -Raw -Encoding utf8
if ($content -notmatch [regex]::Escape($entry)) {
  Add-Content -LiteralPath $index -Value "`n$entry" -Encoding utf8
}
Write-Output $index
