$ErrorActionPreference = "Stop"

Write-Host "Installing dependencies..."

winget install EclipseAdoptium.Temurin.21.JDK -e
winget install nssm -e
winget install Cloudflare.cloudflared -e

$dir = "$env:ProgramData\MinecraftNode"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
Set-Location $dir

Write-Host "Downloading Fabric server..."

# Fabric 26.2 + latest loader
$mcVersion = "26.2"
$loader = "latest"

$meta = Invoke-RestMethod "https://meta.fabricmc.net/v2/versions/loader/$mcVersion/$loader/json"

Invoke-WebRequest $meta.server.download.url -OutFile server.jar

"eula=true" | Out-File eula.txt

nssm install MCServer java "-Xms2G -Xmx6G -jar server.jar nogui"
nssm set MCServer AppDirectory $dir
nssm set MCServer Start SERVICE_AUTO_START
nssm start MCServer

Write-Host "DONE SERVER INSTALLED"
