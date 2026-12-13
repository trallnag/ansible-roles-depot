$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$PSStyle.OutputRendering = 'PlainText'

$moduleName = "BurntToast"
$moduleVersion = "0.8.5"

# Null if there is none, object if there is one, array if there are multiple.
$infos = Get-InstalledPSResource -Name $moduleName -ErrorAction SilentlyContinue

if ($infos -eq $null) {
    Install-PSResource -Name $moduleName -Version $moduleVersion
    Write-Output "status=changed"
}
elseif ( `
    ( `
        $infos.GetType().Name -eq "PSResourceInfo" `
        -and $infos.Version -ne $moduleVersion `
    ) -or ( `
        $infos.GetType().Name -eq "Object[]" `
        -and $infos.Length -gt 1 `
    ) `
) {
    Uninstall-PSResource -Name $moduleName -Version "[0.0.1,)"
    Install-PSResource -Name $moduleName -Version $moduleVersion
    Write-Output "status=changed"
}
