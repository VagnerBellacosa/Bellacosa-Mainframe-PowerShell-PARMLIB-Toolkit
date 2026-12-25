#Requires -Version 5.1
<#
.SYNOPSIS
Mostra os primeiros bytes de um arquivo local. EF BB BF indica BOM UTF-8.
.EXAMPLE
.\scripts\31-Hex.ps1
#>
[CmdletBinding()]
param([string]$Arquivo='.\exemplos\bellacosa.json')
$ErrorActionPreference = 'Stop'
Format-Hex -Path $Arquivo | Select-Object -First 4
