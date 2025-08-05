# PowerShell script to fix paths for GitHub Pages
Write-Host "Fixing asset paths for GitHub Pages..." -ForegroundColor Green

# Get all HTML files
$htmlFiles = Get-ChildItem -Path "." -Filter "*.html" -Recurse

foreach ($file in $htmlFiles) {
    Write-Host "Processing $($file.FullName)..." -ForegroundColor Yellow
    
    $content = Get-Content $file.FullName -Raw
    
    if ($file.Directory.Name -eq "pages") {
        # For files in pages directory, assets should be ../assets/
        $content = $content -replace 'href="assets/', 'href="../assets/'
        $content = $content -replace 'src="assets/', 'src="../assets/'
        $content = $content -replace 'href="favicon\.svg"', 'href="../favicon.svg"'
    } else {
        # For root directory files, ensure ./ prefix
        $content = $content -replace 'href="assets/', 'href="./assets/'
        $content = $content -replace 'src="assets/', 'src="./assets/'
        $content = $content -replace 'href="favicon\.svg"', 'href="./favicon.svg"'
    }
    
    Set-Content -Path $file.FullName -Value $content -NoNewline
}

Write-Host "Path fixing completed!" -ForegroundColor Green
Write-Host "Make sure to:" -ForegroundColor Cyan
Write-Host "1. Check that all image files exist in assets/images/" -ForegroundColor White
Write-Host "2. Verify Firebase configuration is correct for your domain" -ForegroundColor White
Write-Host "3. Test the site locally before deploying" -ForegroundColor White
Write-Host "4. Ensure repository name matches exactly in GitHub" -ForegroundColor White
