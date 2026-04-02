Set-Location "$PSScriptRoot\images"

# 1. Hero image
Copy-Item 'HERO.png' 'hero.jpg' -Force
Write-Host 'Copied: HERO.png -> hero.jpg'

# 2. Conference image
Copy-Item 'KASIM ASLAM CONFERENCE.jfif' 'KASIM ASLAM CONFERENCE.jpg' -Force
Write-Host 'Copied: KASIM ASLAM CONFERENCE.jfif -> KASIM ASLAM CONFERENCE.jpg'

# 3. Testimonials: remove double extension (.jpg.png -> .jpg)
for ($i = 1; $i -le 8; $i++) {
    $src = "testimonial_$i.jpg.png"
    $dst = "testimonial_$i.jpg"
    if (Test-Path $src) {
        Copy-Item $src $dst -Force
        Write-Host "Copied: $src -> $dst"
    } else {
        Write-Warning "NOT FOUND: $src"
    }
}

Write-Host ''
Write-Host '=== All .jpg files now in images/ ==='
Get-ChildItem '*.jpg' | ForEach-Object { Write-Host $_.Name }
