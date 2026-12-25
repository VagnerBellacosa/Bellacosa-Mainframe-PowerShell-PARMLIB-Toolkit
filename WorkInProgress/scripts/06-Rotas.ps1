#Requires -Version 5.1
<#
.SYNOPSIS
Verifica 12 rotas do Blogger, com pausa de um segundo. Uma rota opcional pode retornar 404.
.EXAMPLE
.\scripts\06-Rotas.ps1 | Format-Table Status,URL,Destino -Wrap
#>
[CmdletBinding()]
param([string]$Blog='https://eljefemidnightlunch.blogspot.com')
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
$base=$Blog.TrimEnd('/')
$links=@(($base -replace '^https:', 'http:')+'/')
foreach ($path in '/','/?m=1','/?m=0','/robots.txt','/sitemap.xml','/sitemap-pages.xml','/feeds/posts/default','/feeds/posts/default?alt=rss','/feeds/posts/default?alt=json','/favicon.ico','/.well-known/bellacosa.json') { $links += $base+$path }
foreach ($link in $links) {
 try { Test-BellacosaRedirect $link } catch { Write-Warning "$link : $_" }
 Start-Sleep 1
}
