param(
    [Parameter(Mandatory=$true)]
    [string]$IconPath
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$PSStyle.OutputRendering = 'PlainText'

if (-not (Test-Path -Path $IconPath -PathType Leaf)) {
    Write-Error "Given IconPath does not point to a file: '$IconPath'."
    exit 1
}

function Register-NotificationApp {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        $AppID,

        [Parameter(Mandatory = $true)]
        $AppDisplayName,

        [Parameter(Mandatory = $false)]
        [int]$ShowInSettings = 0,

        [Parameter(Mandatory = $false)]
        $IconPath
    )

    $currentUserRegPath = "HKCU:\Software\Classes\AppUserModelId"

    if (!(Test-Path $currentUserRegPath)) {
        New-Item -Path $currentUserRegPath
    }

    $regPath = Join-Path -Path $currentUserRegPath -ChildPath $AppID

    if (!(Test-Path $regPath)) {
        New-Item -Path $currentUserRegPath -Name $AppID
    }
    else {
        return
    }

    New-ItemProperty `
        -Path $regPath `
        -Name DisplayName `
        -Value $AppDisplayName `
        -PropertyType String

    New-ItemProperty `
        -Path $regPath `
        -Name ShowInSettings `
        -Value $ShowInSettings `
        -PropertyType DWORD

    if ($IconPath -and (Test-Path $IconPath -PathType Leaf)) {
        New-ItemProperty `
            -Path $regPath `
            -Name IconUri `
            -Value $IconPath `
            -PropertyType String
    }

    Write-Output "status=changed"
}

Register-NotificationApp `
    -AppID Trallnag.Toast `
    -AppDisplayName "Trallnag Toast" `
    -ShowInSettings 1 `
    -IconPath $IconPath
