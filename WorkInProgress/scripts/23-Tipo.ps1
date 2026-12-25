#Requires -Version 5.1
<#
.SYNOPSIS
Mostra o tipo do objeto em memória.
.EXAMPLE
.\scripts\23-Tipo.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
$j.GetType()
