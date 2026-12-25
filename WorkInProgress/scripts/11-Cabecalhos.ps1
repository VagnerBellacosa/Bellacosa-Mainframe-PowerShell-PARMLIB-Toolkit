#Requires -Version 5.1
<#
.SYNOPSIS
Exibe o status e os cabeçalhos da resposta final, incluindo cache e CORS quando presentes.
.EXAMPLE
.\scripts\11-Cabecalhos.ps1
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json')
$ErrorActionPreference = 'Stop'
$r=Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 20
$r.StatusCode
$r.Headers
