#Requires -Version 5.1
<#
.SYNOPSIS
Serializa o objeto novamente em JSON, com profundidade 30.
.EXAMPLE
.\scripts\22-Reconstruir.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
$j | ConvertTo-Json -Depth 30
