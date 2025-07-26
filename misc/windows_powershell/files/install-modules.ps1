$Env:__SuppressAnsiEscapeSequences = "1"
$Env:NO_COLOR = "1"
$Env:TERM = "dumb"
$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

function Install-PSResourceWrapped {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory = $true)]
    [string]$Name
  )

  $module = Get-InstalledPSResource -Name $Name -ErrorAction SilentlyContinue

  if ($module -eq $null) {
    Install-PSResource `
      -Name $Name `
      -Repository PSGallery `
      -Scope CurrentUser

    Write-Output "status=changed"
  }
}

Install-PSResourceWrapped -Name CompletionPredictor
Install-PSResourceWrapped -Name PSScriptTools
