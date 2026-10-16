$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$installationPolicy = "Trusted"

if ((Get-PSRepository -Name PSGallery).InstallationPolicy -ne $installationPolicy) {
  Set-PSRepository -Name PSGallery -InstallationPolicy $installationPolicy
  Write-Output "status=changed"
}
