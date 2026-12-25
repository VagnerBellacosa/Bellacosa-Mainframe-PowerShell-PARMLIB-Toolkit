#Requires -Version 5.1
<#
.SYNOPSIS
Mostra a primeira resposta HTTP sem seguir o redirecionamento. Destino corresponde a Location.
.EXAMPLE
.\scripts\05-Redirect.ps1 -Url http://eljefemidnightlunch.blogspot.com/
#>
[CmdletBinding()]
param([uri]$Url='https://eljefemidnightlunch.blogspot.com/')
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
Test-BellacosaRedirect -Url $Url
