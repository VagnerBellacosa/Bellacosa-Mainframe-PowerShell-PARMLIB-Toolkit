#Requires -Version 5.1
<#
.SYNOPSIS
Seleciona nomes de linguagens iniciados com J.
.EXAMPLE
.\scripts\20-Filtro-J.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
$j.technologies.languages | Where-Object { $_ -like 'J*' }
