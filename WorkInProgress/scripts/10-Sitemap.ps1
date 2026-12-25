#Requires -Version 5.1
<#
.SYNOPSIS
Lê um sitemap simples ou índice de um nível. Salva URLs únicas em um TXT novo na pasta pessoal. Compara com a contagem opcional; falhas tornam o relatório parcial.
.EXAMPLE
.\scripts\10-Sitemap.ps1 -Postagens 4791
#>
[CmdletBinding()]
param([string]$Blog='https://eljefemidnightlunch.blogspot.com',[int]$Postagens=-1)
$ErrorActionPreference = 'Stop'
function Read-Map([uri]$Link) {
 if ($Link.Scheme -ne 'https' -or $Link.Authority -ne ([uri]$Blog).Authority) { throw "Origem recusada: $Link" }
 $resp=Invoke-WebRequest -UseBasicParsing -Uri $Link -MaximumRedirection 0 -TimeoutSec 30
 $doc=New-Object System.Xml.XmlDocument
 $doc.XmlResolver=$null
 $doc.LoadXml($resp.Content)
 return $doc
}
$root=Read-Map ($Blog.TrimEnd('/')+'/sitemap.xml')
$fail=0
$all=@(if ($root.DocumentElement.LocalName -eq 'urlset') {
 foreach ($n in $root.SelectNodes("//*[local-name()='url']/*[local-name()='loc']")) { $n.InnerText.Trim() }
} elseif ($root.DocumentElement.LocalName -eq 'sitemapindex') {
 foreach ($child in $root.SelectNodes("//*[local-name()='sitemap']/*[local-name()='loc']")) {
  Start-Sleep 1
  try {
   $part=Read-Map $child.InnerText.Trim()
   if ($part.DocumentElement.LocalName -ne 'urlset') { throw 'Estrutura inesperada' }
   foreach ($n in $part.SelectNodes("//*[local-name()='url']/*[local-name()='loc']")) { $n.InnerText.Trim() }
  } catch { $fail++; Write-Warning "$($child.InnerText): $_" }
 }
} else { throw 'Sitemap desconhecido' })
$uniq=@($all | Sort-Object -CaseSensitive -Unique)
$out=Join-Path $HOME ('Bellacosa-Sitemap-'+(Get-Date -Format yyyyMMdd-HHmmssfff)+'.txt')
[IO.File]::WriteAllLines($out,[string[]]$uniq,[Text.Encoding]::UTF8)
[pscustomobject]@{Total=$all.Count;Unicas=$uniq.Count;Duplicadas=$all.Count-$uniq.Count;Falhas=$fail;Arquivo=$out}
if ($Postagens -ge 0) { "Diferenca numerica: $($Postagens-$uniq.Count)" }
