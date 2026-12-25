#Requires -Version 5.1
<#
.SYNOPSIS
Salva uma cópia datada na pasta pessoal e calcula SHA-256 dos bytes gravados.
.EXAMPLE
.\scripts\32-Backup.ps1
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json')
$ErrorActionPreference = 'Stop'
$out=Join-Path $HOME ('Bellacosa-'+(Get-Date -Format yyyyMMdd-HHmmssfff)+'-'+[guid]::NewGuid().ToString()+'.json')
Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 20 -OutFile $out
Get-FileHash -LiteralPath $out -Algorithm SHA256 | Format-List *
