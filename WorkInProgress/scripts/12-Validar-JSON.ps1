#Requires -Version 5.1
<#
.SYNOPSIS
Mostra o texto recebido e tenta convertê-lo em objeto. Não valida JSON Schema.
.EXAMPLE
.\scripts\12-Validar-JSON.ps1
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json')
$ErrorActionPreference = 'Stop'
$r=Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 20
$r.Content
$r.Content | ConvertFrom-Json -ErrorAction Stop | Format-List *
