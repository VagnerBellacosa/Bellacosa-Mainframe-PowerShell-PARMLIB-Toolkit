#Requires -Version 5.1
<#
.SYNOPSIS
Calcula o SHA-256 de um arquivo local. Compare versões pelo conteúdo em bytes.
.EXAMPLE
.\scripts\33-Hash.ps1
#>
[CmdletBinding()]
param([string]$Arquivo='.\exemplos\bellacosa.json')
$ErrorActionPreference = 'Stop'
Get-FileHash -LiteralPath $Arquivo -Algorithm SHA256 | Format-List *
