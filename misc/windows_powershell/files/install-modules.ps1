$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$PSStyle.OutputRendering = 'PlainText'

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
Install-PSResourceWrapped -Name PSScriptAnalyzer
Install-PSResourceWrapped -Name PSScriptTools
