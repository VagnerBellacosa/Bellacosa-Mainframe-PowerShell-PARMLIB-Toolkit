#Requires -Version 5.1
<#
.SYNOPSIS
Cria um manifesto didático mínimo em UTF-8 sem BOM na pasta pessoal. Não publica nada.
.EXAMPLE
.\scripts\30-Criar-JSON.ps1
#>
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$obj=[ordered]@{schema='bellacosa-manifest';version='2.0.0';lastUpdated=(Get-Date -Format yyyy-MM-dd);identity=@{name='Laboratorio'};author=@{name='Padawan'};technologies=@{mainframe=@('IBM Z','CICS');languages=@('COBOL')};editorial=@{series=@('Laboratorio')};metadata=@{environment='local'}}
$out=Join-Path $HOME ('manifesto-'+[guid]::NewGuid().ToString()+'.json')
[IO.File]::WriteAllText($out,($obj | ConvertTo-Json -Depth 10),[Text.UTF8Encoding]::new($false))
$out
