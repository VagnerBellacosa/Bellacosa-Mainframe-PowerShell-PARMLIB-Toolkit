#Requires -Version 5.1
<#
.SYNOPSIS
Exibe as regras de rastreamento do blog. Não mede indexação.
.EXAMPLE
.\scripts\09-Robots.ps1
#>
[CmdletBinding()]
param([string]$Blog='https://eljefemidnightlunch.blogspot.com')
$ErrorActionPreference = 'Stop'
(Invoke-WebRequest -UseBasicParsing -Uri ($Blog.TrimEnd('/')+'/robots.txt') -TimeoutSec 20).Content
