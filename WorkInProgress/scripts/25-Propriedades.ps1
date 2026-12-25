#Requires -Version 5.1
<#
.SYNOPSIS
Filtra as propriedades de dados.
.EXAMPLE
.\scripts\25-Propriedades.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
$j | Get-Member -MemberType NoteProperty
