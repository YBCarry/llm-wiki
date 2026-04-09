param(
  [Parameter(Mandatory=$true)][string]$RawPath,
  [Parameter(Mandatory=$true)][string]$WikiPath,
  [Parameter(Mandatory=$true)][string]$Title
)
$raw = Get-Content -LiteralPath $RawPath -Raw -Encoding utf8
$md = @"
# $Title

## 概述

## 核心概念

## 关键结论

## 适用场景

## 局限与风险

## 来源索引
- Source: $RawPath

## 相关页面
- 

## 原始素材摘录

```text
$raw
```
"@
Set-Content -LiteralPath $WikiPath -Value $md -Encoding utf8
Write-Output $WikiPath
