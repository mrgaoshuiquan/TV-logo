
$ErrorActionPreference = "Continue"

$BaseUrl = "https://tvlogo.gaoops.top"
$Repo = $PSScriptRoot
$PngDir = Join-Path $Repo "TVlogo\png"

if (!(Test-Path $PngDir)) {
    $PngDir = Join-Path $Repo "png"
}

if (!(Test-Path $PngDir)) {
    Write-Host "PNG folder not found!"
    Read-Host "Press Enter"
    exit
}

$Files = @(Get-ChildItem $PngDir -Filter "*.png" -File -Recurse)
$Total = $Files.Count

$Success = 0
$Failed = 0
$Results = @()

Write-Host "Local PNG: $Total"
Write-Host "Starting CDN check..."

foreach ($File in $Files) {

    $Relative = $File.FullName.Substring($PngDir.Length).TrimStart('\')

    $Encoded = (($Relative -split '\\') | ForEach-Object {
        [Uri]::EscapeDataString($_)
    }) -join '/'

    $Url = "$BaseUrl/$Encoded"

    try {
        $Response = Invoke-WebRequest -Uri $Url -Method Get -UseBasicParsing -TimeoutSec 15 -ErrorAction Stop

        if ($Response.StatusCode -eq 200) {
            $Status = "OK"
            $Success++
        } else {
            $Status = "HTTP $($Response.StatusCode)"
            $Failed++
        }
    }
    catch {
        $Status = "FAILED"
        $Failed++
    }

    $Results += [PSCustomObject]@{
        Image = $Relative
        Status = $Status
        URL = $Url
    }

    $Current = $Success + $Failed

    Write-Progress -Activity "TVlogo CDN Check" `
        -Status "$Current / $Total | Success: $Success | Failed: $Failed" `
        -PercentComplete (($Current / [Math]::Max($Total,1)) * 100)
}

$Results | Export-Csv (Join-Path $Repo "TVlogo-Report.csv") -NoTypeInformation -Encoding UTF8

Write-Progress -Activity "Done" -Completed

Write-Host ""
Write-Host "========== FINAL RESULTS =========="
Write-Host "Local PNG: $Total"
Write-Host "Success: $Success"
Write-Host "Failed: $Failed"
Write-Host "Report: TVlogo-Report.csv"
Write-Host "==================================="

Read-Host "Press Enter to exit"
