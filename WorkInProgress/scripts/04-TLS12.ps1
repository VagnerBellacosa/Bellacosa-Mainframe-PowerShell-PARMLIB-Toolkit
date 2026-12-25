#Requires -Version 5.1
<#
.SYNOPSIS
Testa uma leitura com TLS 1.2 no Windows PowerShell e restaura a configuração anterior.
.EXAMPLE
.\scripts\04-TLS12.ps1
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json')
$ErrorActionPreference = 'Stop'
$old=[Net.ServicePointManager]::SecurityProtocol
try {
 [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12
 (Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 20).StatusCode
} finally { [Net.ServicePointManager]::SecurityProtocol=$old }
