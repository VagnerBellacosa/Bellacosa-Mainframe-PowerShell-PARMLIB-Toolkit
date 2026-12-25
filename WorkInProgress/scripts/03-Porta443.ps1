#Requires -Version 5.1
<#
.SYNOPSIS
Testa a conexão TCP na porta 443. Não valida o certificado.
.EXAMPLE
.\scripts\03-Porta443.ps1
#>
[CmdletBinding()]
param([string]$Blog='https://eljefemidnightlunch.blogspot.com')
$ErrorActionPreference = 'Stop'
Test-NetConnection -ComputerName ([uri]$Blog).DnsSafeHost -Port 443
