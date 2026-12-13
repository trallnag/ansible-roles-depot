$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$PSStyle.OutputRendering = 'PlainText'

Get-WinGetPackage `
    | Where-Object -Property Source -eq "winget" `
    | Select-Object -ExpandProperty Id
