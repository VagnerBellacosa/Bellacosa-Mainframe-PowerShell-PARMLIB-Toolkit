#Requires -Version 5.1
<#
.SYNOPSIS
Compara o primeiro e o último elemento de uma lista.
.EXAMPLE
.\scripts\27-Indices.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
$j.technologies.mainframe[0]
$j.technologies.mainframe[-1]
