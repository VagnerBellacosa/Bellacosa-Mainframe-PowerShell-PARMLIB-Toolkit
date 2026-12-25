#Requires -Version 5.1
<#
.SYNOPSIS
Consulta os registros DNS do domínio pelo resolvedor do Windows.
.EXAMPLE
.\scripts\02-DNS.ps1
#>
[CmdletBinding()]
param([string]$Blog='https://eljefemidnightlunch.blogspot.com')
$ErrorActionPreference = 'Stop'
Resolve-DnsName -Name ([uri]$Blog).DnsSafeHost
