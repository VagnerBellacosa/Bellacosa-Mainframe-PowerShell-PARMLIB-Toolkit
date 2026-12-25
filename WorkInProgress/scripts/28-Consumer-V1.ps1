#Requires -Version 5.1
<#
.SYNOPSIS
Valida campos essenciais do manifesto 2.x e apresenta o relatório. Retorna 0 ou 12.
.EXAMPLE
.\scripts\28-Consumer-V1.ps1 -Arquivo .\exemplos\bellacosa.json
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[string]$Arquivo)
$ErrorActionPreference = 'Stop'
function Confirm-Manifest($x) {
 if ($x.schema -cne 'bellacosa-manifest' -or $x.version -notmatch '^2\.\d+\.\d+$') { throw 'Manifesto ou versao incompativel' }
 if (!$x.identity.name -or !$x.author.name -or !($x.technologies.mainframe -is [array]) -or !$x.technologies.mainframe.Count -or !($x.editorial.series -is [array])) { throw 'Campos obrigatorios ausentes ou invalidos' }
}
try {
if ($Arquivo) { $j=Get-Content -LiteralPath $Arquivo -Raw -Encoding UTF8 | ConvertFrom-Json } else { $j=Invoke-RestMethod -Uri $Url -TimeoutSec 20 }
Confirm-Manifest $j
"$($j.identity.name) | $($j.author.name) | $($j.version) | $($j.lastUpdated) | $($j.metadata.environment)"
$j.technologies.mainframe | ForEach-Object { "[OK] $_" }
$j.editorial.series | ForEach-Object { " > $_" }
"RETURN-CODE = 0000"
exit 0
} catch { Write-Warning "$_"; 'RETURN-CODE = 0012'; exit 12 }
