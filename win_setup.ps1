# Install Firefox (ja)
winget install Mozilla.Firefox.ja

# Install Microsoft PC Manager
winget install 9PM860492SZD

# Install Spotify
winget install Spotify.Spotify

# Install Discord
winget install Discord.Discord

# Install 7zip
winget install 7zip.7zip

# Install Mozkey
$release = Invoke-RestMethod `
    "https://api.github.com/repos/koyasi777/mozkey/releases/latest"

$asset = $release.assets |
    Where-Object { $_.name -like "*_windows_x64.msi" } |
    Select-Object -First 1

$msi = Join-Path $env:TEMP $asset.name

Invoke-WebRequest $asset.browser_download_url -OutFile $msi

Start-Process msiexec.exe `
    -ArgumentList "/i `"$msi`"" `
    -Wait

# For Gaming Settings
# Install Steam
winget install Valve.Steam

# Install Valorant
winget install RiotGames.Valorant.AP

# Install NVIDIA App
winget install XP8CLZL93F5Z4P
# Install NVIDIA Control Pannel
winget install 9NF8H0H7WMLT
