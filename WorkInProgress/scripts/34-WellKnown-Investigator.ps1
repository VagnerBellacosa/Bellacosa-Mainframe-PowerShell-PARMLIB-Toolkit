#Requires -Version 5.1
<#
.SYNOPSIS
Resume DNS, TCP, HTTP, tipo de conteúdo, identificação do manifesto, duração e hash dos bytes baixados. Exclui o arquivo temporário.
.EXAMPLE
.\scripts\34-WellKnown-Investigator.ps1
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json')
$ErrorActionPreference = 'Stop'
function Confirm-Manifest($x) {
 if ($x.schema -cne 'bellacosa-manifest' -or $x.version -notmatch '^2\.\d+\.\d+$') { throw 'Manifesto ou versao incompativel' }
 if (!$x.identity.name -or !$x.author.name -or !($x.technologies.mainframe -is [array]) -or !$x.technologies.mainframe.Count -or !($x.editorial.series -is [array])) { throw 'Campos obrigatorios ausentes ou invalidos' }
}
$watch=[Diagnostics.Stopwatch]::StartNew()
$tmp=[IO.Path]::GetTempFileName()
try {
 Resolve-DnsName $Url.DnsSafeHost
 if (!(Test-NetConnection -ComputerName $Url.DnsSafeHost -Port $Url.Port -InformationLevel Quiet)) { throw 'TCP indisponivel' }
 $resp=Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 20 -OutFile $tmp -PassThru
 $j=Get-Content -LiteralPath $tmp -Raw -Encoding UTF8 | ConvertFrom-Json
 Confirm-Manifest $j
 [pscustomobject]@{Status=[int]$resp.StatusCode;Tipo=$resp.Headers['Content-Type'];Versao=$j.version;SHA256=(Get-FileHash $tmp).Hash;TempoMs=$watch.ElapsedMilliseconds} | Format-List *
} finally { Remove-Item -LiteralPath $tmp -ErrorAction SilentlyContinue }
