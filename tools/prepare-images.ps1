<#
.SYNOPSIS
    Shrinks the photos in images/ to web-friendly sizes and updates the
    width/height attributes in the HTML pages to match.

    Free photo sites give you very large files (often 4000px+ and 3-8 MB).
    This resizes them so pages load fast:
      - background photos (mechanic.jpg, byd.jpg): max 1920px wide
      - everything else: max 1000px wide
    Photos that are already small enough are left untouched.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File tools\prepare-images.ps1
#>

Add-Type -AssemblyName System.Drawing

$site = Split-Path $PSScriptRoot -Parent
$imagesDir = Join-Path $site 'images'
$backgrounds = @('mechanic.jpg', 'byd.jpg')
$quality = 82
$utf8 = New-Object System.Text.UTF8Encoding($false)

$jpegCodec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
$params = [System.Drawing.Imaging.EncoderParameters]::new(1)
$params.Param[0] = [System.Drawing.Imaging.EncoderParameter]::new([System.Drawing.Imaging.Encoder]::Quality, [long]$quality)

$sizes = @{}

foreach ($file in Get-ChildItem $imagesDir -Filter *.jpg) {
    $maxWidth = if ($backgrounds -contains $file.Name) { 1920 } else { 1000 }
    $before = $file.Length
    $tmp = "$($file.FullName).tmp"
    $img = $null; $bmp = $null

    try {
        # Load from a memory copy so the original file is never locked
        $stream = New-Object IO.MemoryStream (, [IO.File]::ReadAllBytes($file.FullName))
        $img = [System.Drawing.Image]::FromStream($stream)

        # Phone/camera photos store rotation in EXIF; apply it so nothing ends up sideways
        if ($img.PropertyIdList -contains 0x0112) {
            $flip = @{ 3 = 'Rotate180FlipNone'; 6 = 'Rotate90FlipNone'; 8 = 'Rotate270FlipNone' }[[int]$img.GetPropertyItem(0x0112).Value[0]]
            if ($flip) { $img.RotateFlip($flip) }
        }
        $w = $img.Width; $h = $img.Height

        if ($w -gt $maxWidth) {
            $newW = $maxWidth
            $newH = [int][math]::Round($h * $maxWidth / $w)
            $bmp = New-Object System.Drawing.Bitmap $newW, $newH
            $g = [System.Drawing.Graphics]::FromImage($bmp)
            $g.InterpolationMode = 'HighQualityBicubic'
            $g.SmoothingMode = 'HighQuality'
            $g.PixelOffsetMode = 'HighQuality'
            $g.DrawImage($img, 0, 0, $newW, $newH)
            $g.Dispose()

            $bmp.Save($tmp, $jpegCodec, $params)

            # Only replace the original once the new file is confirmed good
            if (-not (Test-Path $tmp) -or (Get-Item $tmp).Length -eq 0) { throw "resized file was not written" }
            Move-Item -Force $tmp $file.FullName

            $after = (Get-Item $file.FullName).Length
            Write-Host ("Resized {0}: {1}x{2} -> {3}x{4}  ({5:N0} KB -> {6:N0} KB)" -f $file.Name, $w, $h, $newW, $newH, ($before / 1KB), ($after / 1KB))
            $w = $newW; $h = $newH
        }
        elseif ($w -lt 800) {
            Write-Warning ("{0} is only {1}px wide and will look blurry; consider a larger photo." -f $file.Name, $w)
        }
        $sizes[$file.Name] = @($w, $h)
    }
    catch {
        Write-Warning ("Skipped {0} (left unchanged): {1}" -f $file.Name, $_.Exception.Message)
        if (Test-Path $tmp) { Remove-Item -Force $tmp }
    }
    finally {
        if ($img) { $img.Dispose() }
        if ($bmp) { $bmp.Dispose() }
    }
}

# Update width/height attributes on <img> tags so the browser reserves the right space
foreach ($page in Get-ChildItem (Join-Path $site '*.html')) {
    $html = [IO.File]::ReadAllText($page.FullName)
    $updated = [regex]::Replace($html, '<img[^>]*>', {
        param($m)
        $tag = $m.Value
        $src = [regex]::Match($tag, 'src="images/([^"]+)"').Groups[1].Value
        if ($src -and $sizes.ContainsKey($src)) {
            $tag = $tag -replace 'width="\d+"', ('width="' + $sizes[$src][0] + '"')
            $tag = $tag -replace 'height="\d+"', ('height="' + $sizes[$src][1] + '"')
        }
        $tag
    })
    if ($updated -ne $html) {
        [IO.File]::WriteAllText($page.FullName, $updated, $utf8)
        Write-Host "Updated image sizes in $($page.Name)"
    }
}
