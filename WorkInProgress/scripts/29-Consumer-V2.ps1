#Requires -Version 5.1
<#
.SYNOPSIS
Usa cache por URL no perfil do usuário. Execute primeiro online e depois com -Offline. Retorna 0, 4 ou 12.
.EXAMPLE
.\scripts\29-Consumer-V2.ps1
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json',[switch]$Offline)
$ErrorActionPreference = 'Stop'
function Confirm-Manifest($x) {
 if ($x.schema -cne 'bellacosa-manifest' -or $x.version -notmatch '^2\.\d+\.\d+$') { throw 'Manifesto ou versao incompativel' }
 if (!$x.identity.name -or !$x.author.name -or !($x.technologies.mainframe -is [array]) -or !$x.technologies.mainframe.Count -or !($x.editorial.series -is [array])) { throw 'Campos obrigatorios ausentes ou invalidos' }
}
$sha=[Security.Cryptography.SHA256]::Create()
$key=[BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($Url.AbsoluteUri))).Replace('-','')
$sha.Dispose()
$dir=Join-Path $HOME 'Bellacosa\PARMLIB'
$file=Join-Path $dir ($key+'.json')
$tmp=$file+'.'+[guid]::NewGuid().ToString()+'.tmp'
$rc=0
try {
 if ($Offline) { throw 'Modo offline solicitado' }
 $j=Invoke-RestMethod -Uri $Url -TimeoutSec 15
 Confirm-Manifest $j
 'Origem: remota'
 try {
  New-Item -Path $dir -ItemType Directory -Force | Out-Null
  [IO.File]::WriteAllText($tmp,($j | ConvertTo-Json -Depth 30),[Text.UTF8Encoding]::new($false))
  if ([IO.File]::Exists($file)) { [IO.File]::Replace($tmp,$file,$null) } else { [IO.File]::Move($tmp,$file) }
 } catch { Write-Warning "Cache nao atualizado: $_"; $rc=4 } finally { if (Test-Path $tmp) { Remove-Item $tmp -ErrorAction SilentlyContinue } }
} catch {
 Write-Warning "$_"
 try {
  $j=Get-Content -LiteralPath $file -Raw -Encoding UTF8 | ConvertFrom-Json
  Confirm-Manifest $j
  "Origem: cache de $((Get-Item $file).LastWriteTime)"
  $rc=4
 } catch { Write-Warning "$_"; 'RETURN-CODE = 0012'; exit 12 }
}
"$($j.identity.name) | $($j.author.name) | $($j.version) | $($j.lastUpdated) | $($j.metadata.environment)"
$j.technologies.mainframe | ForEach-Object { "[OK] $_" }
$j.editorial.series | ForEach-Object { " > $_" }
"RETURN-CODE = {0:D4}" -f $rc
exit $rc
