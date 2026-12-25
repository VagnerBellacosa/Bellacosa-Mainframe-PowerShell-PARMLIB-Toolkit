#Requires -Version 5.1
<#
.SYNOPSIS
Lista os recursos planejados, sem presumir que já estejam publicados.
.EXAMPLE
.\scripts\21-Planejados.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
$j.plannedResources | Select-Object name,path
