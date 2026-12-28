$ErrorActionPreference = "Stop"

$apps = @(
    @{ Id = "Mozilla.Firefox.ja"; Source = "winget" }
    @{ Id = "9PM860492SZD"; Source = "msstore" }
    @{ Id = "Spotify.Spotify"; Source = "winget" }
    @{ Id = "Discord.Discord"; Source = "winget" }
    @{ Id = "7zip.7zip"; Source = "winget" }
    @{ Id = "Valve.Steam"; Source = "winget" }
    @{ Id = "RiotGames.Valorant.AP"; Source = "winget" }
    @{ Id = "XP8CLZL93F5Z4P"; Source = "msstore" }
    @{ Id = "9NF8H0H7WMLT"; Source = "msstore" }
)

$failed = @()

# Update WinGet sources
winget source update

# Install applications
foreach ($app in $apps) {
    Write-Host "`nInstalling $($app.Id)..." -ForegroundColor Cyan

    try {
        winget install `
            --id $app.Id `
            --exact `
            --source $app.Source `
            --accept-package-agreements `
            --accept-source-agreements

        if ($LASTEXITCODE -ne 0) {
            throw "Exit code: $LASTEXITCODE"
        }
    }
    catch {
        Write-Warning "$($app.Id): $_"
        $failed += $app.Id
    }
}

# Install Mozkey
try {
    Write-Host "`nInstalling Mozkey..." -ForegroundColor Cyan

    $release = Invoke-RestMethod `
        "https://api.github.com/repos/koyasi777/mozkey/releases/latest"

    $asset = $release.assets |
        Where-Object { $_.name -match '_x64\.msi$' } |
        Select-Object -First 1

    if (-not $asset) {
        throw "Mozkey x64 MSI not found."
    }

    $msi = Join-Path $env:TEMP $asset.name

    Invoke-WebRequest `
        -Uri $asset.browser_download_url `
        -OutFile $msi `
        -UseBasicParsing

    $process = Start-Process msiexec.exe `
        -ArgumentList "/i `"$msi`" /norestart" `
        -Wait `
        -PassThru

    if ($process.ExitCode -notin @(0, 3010, 1641)) {
        throw "MSI exit code: $($process.ExitCode)"
    }
}
catch {
    Write-Warning "Mozkey: $_"
    $failed += "Mozkey"
}

# Show results
Write-Host "`n===== Installation Results ====="

if ($failed.Count -eq 0) {
    Write-Host "All installations completed." -ForegroundColor Green
}
else {
    Write-Host "Failed installations:" -ForegroundColor Red
    $failed | ForEach-Object { Write-Host " - $_" }
}
