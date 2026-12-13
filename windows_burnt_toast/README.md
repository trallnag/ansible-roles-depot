# Ansible role `windows_burnt_toast`

Sets up [BurntToast](https://github.com/Windos/BurntToast) on Windows.

BurntToast is installed from the PowerShell Gallery
[here](https://www.powershellgallery.com/packages/BurntToast).

BurntToast is pinned to a specific version. The version is specified in
[`./files/install-module.ps1`](./files/install-module.ps1).

A custom application is added to the registry
to improve the notification experience with BurntToast
(based on [this](https://github.com/Windos/BurntToast/issues/236) GitHub issue).

Includes tiny script that wraps creating a notification from Linux.

## Maintenance

### Update

Check the repository on GitHub for new releases of BurntToast.

New releases might contain a lot of breaking changes as indicated in some
comments by the author of BurntToast.

Bump the version in [`./files/install-module.ps1`](./files/install-module.ps1)
and run this role.

Important: Currently the pinned version is `0.8.5`. But >= `1.0.0` is already
available. For now, I chose not to update due to breaking changes and the fact
that I currently don't need the new features. For more information, see
[this](https://github.com/Windos/BurntToast/discussions/253) GitHub discussion.
