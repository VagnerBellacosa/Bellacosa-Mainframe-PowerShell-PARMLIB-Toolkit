#Requires -Version 5.1
<#
.SYNOPSIS
Apresenta um painel verde inspirado no ISPF. Não se conecta ao z/OS.
.EXAMPLE
.\scripts\35-Terminal-ISPF.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
Write-Host "BROWSE - $($j.identity.name) - $($j.version)" -ForegroundColor Cyan
$i=0
foreach ($item in $j.technologies.mainframe) { $i++; Write-Host ('{0:D6} {1}' -f $i,$item) -ForegroundColor Green }
Write-Host '****** BOTTOM OF DATA ******' -ForegroundColor Cyan
