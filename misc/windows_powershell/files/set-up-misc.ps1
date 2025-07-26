$Env:__SuppressAnsiEscapeSequences = "1"
$Env:NO_COLOR = "1"
$Env:TERM = "dumb"
$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$executionPolicy = "RemoteSigned"

if ((Get-ExecutionPolicy -Scope CurrentUser) -ne $executionPolicy) {
  Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy $executionPolicy
  Write-Output "status=changed"
}
