#!/usr/bin/bash

# ANSIBLE-01a26f57-c6c9-7f16-94b4-1dd33b068a07

set -euo pipefail

usage() {
  cat <<EOF
Usage: $0 [OPTIONS]

Options:
  --id ID            Unique identifier for the notification (default: Unix timestamp).
  --subject SUBJECT  Subject of the notification (default: "Notification").
  --message MSG      Message body of the notification (default: "No message provided.").
  -h, --help         Show this help message and exit.
EOF
}

# Parse command line options.
opts=$(getopt --options h --longoptions help,id:,subject:,message: --name "$0" -- "$@")
eval set -- "$opts"

id=""
subject=""
message=""

# Map options to variables.
while true; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --id)
      id="$2"
      shift 2
      ;;
    --subject)
      subject="$2"
      shift 2
      ;;
    --message)
      message="$2"
      shift 2
      ;;
    --)
      shift
      break
      ;;
    *)
      echo "Unexpected option: $1" >&2
      exit 1
      ;;
  esac
done

# Reject unexpected positional arguments.
if [[ $# -gt 0 ]]; then
  echo "Unexpected positional argument(s): $*" >&2
  usage >&2
  exit 1
fi

# Apply defaults if not provided.
id="${id:-$(date +%s)}"
subject="${subject:-No Subject}"
message="${message:-No message.}"

# Construct PowerShell command.
command='New-BurntToastNotification '
command+='-AppId Trallnag.Toast '
command+='-AppLogo "{{ windows_burnt_toast__icon_win_path }}" '
command+='-UniqueIdentifier "Trallnag.Toast.$Env:ID" '
command+='-Text $Env:SUBJECT, $Env:MESSAGE'

echo "Creating BurntToast notification... id='$id'" >&2

# Pass env vars to Windows and execute PowerShell command.
WSLENV="${WSLENV:+${WSLENV}:}ID/w:SUBJECT/w:MESSAGE/w" \
  ID="$id" \
  SUBJECT="$subject" \
  MESSAGE="$message" \
  "{{ windows_powershell__exe_path }}" \
  -NoLogo -NoProfile -NonInteractive -Command "$command"

echo "Created BurntToast notification. id='$id'" >&2
