# Ansible role `windows_onfailure_alert`

Sets up a systemd unit that can be used for `OnFailure` actions. The unit
executes a script that creates a Windows notification.

It can be used like this:

```txt
OnFailure={{ windows_onfailure_alert__systemd_unit_name | replace('@', '@%n') }}
```

Also comes with an example systemd unit that can be used to test the alert:

```sh
sudo systemctl start windows-onfailure-alert-example.service
```

With this example, logs can be checked with:

```sh
sudo journalctl -u windows-onfailure-alert@windows-onfailure-alert-example.service.service
```

Clean up once testing is done:

```sh
sudo systemctl stop windows-onfailure-alert-example.service
sudo systemctl reset-failed windows-onfailure-alert-example.service
```

## Maintenance

### Update

Nothing to do.
