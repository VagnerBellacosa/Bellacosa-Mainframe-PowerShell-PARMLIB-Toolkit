#Requires -Version 5.1
<#
.SYNOPSIS
Mostra a versão do PowerShell e os protocolos configurados na sessão. Não altera o Windows.
.EXAMPLE
.\scripts\01-Ambiente.ps1
#>
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$PSVersionTable
[Net.ServicePointManager]::SecurityProtocol
