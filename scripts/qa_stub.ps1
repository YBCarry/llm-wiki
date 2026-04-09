param(
  [Parameter(Mandatory=$true)][string]$WikiPath,
  [Parameter(Mandatory=$true)][string]$Question,
  [Parameter(Mandatory=$true)][string]$OutputPath
)
$wiki = Get-Content -LiteralPath $WikiPath -Raw -Encoding utf8
$md = @"
# $Question

## 答案
待根据 wiki 内容回答。

## 依据
- Source: $WikiPath

## 结论
- 需基于 wiki 编译内容进一步回答。

## 备注

```text
$wiki
```
"@
Set-Content -LiteralPath $OutputPath -Value $md -Encoding utf8
Write-Output $OutputPath
