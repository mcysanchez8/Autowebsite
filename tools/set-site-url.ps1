<#
.SYNOPSIS
    Adds the social-sharing tags that need the site's full web address
    (og:url, og:image, twitter:card) to every page.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File tools\set-site-url.ps1 https://your-username.github.io/autoblog/

    Safe to run again: it replaces the tags it added before.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Url
)

if ($Url -notmatch '^https?://') { throw "Give the full address, starting with https://" }
if (-not $Url.EndsWith('/')) { $Url += '/' }

$site = Split-Path $PSScriptRoot -Parent
$utf8 = New-Object System.Text.UTF8Encoding($false)

foreach ($file in Get-ChildItem (Join-Path $site '*.html')) {
    if ($file.Name -eq '404.html') { continue }

    $html = [IO.File]::ReadAllText($file.FullName)
    $pageUrl = if ($file.Name -eq 'index.html') { $Url } else { $Url + $file.Name }

    # Remove tags from an earlier run
    $html = [regex]::Replace($html, '\s*<meta (property="og:(url|image|image:width|image:height|image:alt)"|name="twitter:card")[^>]*>', '')

    $tags = @"
    <meta property="og:url" content="$pageUrl">
    <meta property="og:image" content="${Url}images/og-image.png">
    <meta property="og:image:width" content="1200">
    <meta property="og:image:height" content="630">
    <meta property="og:image:alt" content="AutoBlog: car reviews, maintenance tips and auto news">
    <meta name="twitter:card" content="summary_large_image">
"@
    $html = [regex]::Replace($html, '(<meta property="og:description"[^>]*>)', "`$1`r`n$($tags.TrimEnd())")

    [IO.File]::WriteAllText($file.FullName, $html, $utf8)
    Write-Host "Updated $($file.Name) -> $pageUrl"
}
