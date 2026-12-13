$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$PSStyle.OutputRendering = 'PlainText'

$executionPolicy = "RemoteSigned"

if ((Get-ExecutionPolicy -Scope CurrentUser) -ne $executionPolicy) {
  Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy $executionPolicy
  Write-Output "status=changed"
}
