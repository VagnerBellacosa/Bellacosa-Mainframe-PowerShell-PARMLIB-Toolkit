#Requires -Version 5.1
<#
.SYNOPSIS
Compara seis identificações HTTP na postagem. Use -Url para outra página. Não executa navegadores reais.
.EXAMPLE
.\scripts\08-Agentes-Artigo.ps1
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/2026/12/o-grinch-digital-ataca-portugal-o-mega.html')
$ErrorActionPreference = 'Stop'
function Test-BellacosaRedirect {
 param([uri]$Url,[string]$UserAgent='Bellacosa-Investigator/1.0')
 $req=[Net.HttpWebRequest]::Create($Url)
 $req.AllowAutoRedirect=$false
 $req.UserAgent=$UserAgent
 $req.Timeout=15000
 $res=$null
 try {
  try { $res=$req.GetResponse() } catch [Net.WebException] {
   $res=$_.Exception.Response
   if (!$res) { throw }
  }
  [pscustomobject]@{Data=Get-Date;URL=$Url.AbsoluteUri;Status=[int]$res.StatusCode;Descricao=$res.StatusDescription;Destino=$res.Headers['Location'];ContentType=$res.ContentType;Servidor=$res.Headers['Server']}
 } finally { if ($res) { $res.Close() } }
}
$agents=[ordered]@{
 Windows='Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0.0.0 Safari/537.36'
 Macintosh='Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 Chrome/131.0.0.0 Safari/537.36'
 Android='Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 Chrome/131.0.0.0 Mobile Safari/537.36'
 iPhone='Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 Version/17.0 Mobile/15E148 Safari/604.1'
 Linux='Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131.0.0.0 Safari/537.36'
 Bellacosa='Bellacosa-Investigator/1.0'
}
foreach ($nome in $agents.Keys) {
 try { Test-BellacosaRedirect $Url $agents[$nome] | Select-Object @{n='Ambiente';e={$nome}},Status,Destino,Servidor,ContentType } catch { Write-Warning "$nome : $_" }
 Start-Sleep 1
}
