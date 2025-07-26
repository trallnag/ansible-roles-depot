$Env:__SuppressAnsiEscapeSequences = "1"
$Env:NO_COLOR = "1"
$Env:TERM = "dumb"
$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$installationPolicy = "Trusted"

if ((Get-PSRepository -Name PSGallery).InstallationPolicy -ne $installationPolicy) {
  Set-PSRepository -Name PSGallery -InstallationPolicy $installationPolicy
  Write-Output "status=changed"
}
