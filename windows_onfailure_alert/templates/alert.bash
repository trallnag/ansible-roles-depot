#!/usr/bin/bash

# ANSIBLE-01a27056-a723-7bb6-8ae5-3ccf22a56358

set -euo pipefail

unit_name="${1:?Usage: $0 <unit_name>}"
rate_limit_seconds=$((60 * 5))

# Prefer runtime dir with fallback.
state_dir="${XDG_RUNTIME_DIR:-/tmp/windows-onfailure-alert-$UID}/windows-onfailure-alert"
mkdir -p "$state_dir"

# Sanitize unit name.
safe_unit="${unit_name//\//_}"

lock_file="$state_dir/toast-${safe_unit}.lock"
stamp_file="$state_dir/toast-${safe_unit}.stamp"

# Acquire an exclusive lock.
exec 9>"$lock_file"
flock 9

last_sent=0
if [[ -s "$stamp_file" ]]; then
  last_sent="$(< "$stamp_file")"
fi

if (( EPOCHSECONDS - last_sent >= rate_limit_seconds )); then
  echo "Sending notification... unit=\"$unit_name\"" >&2

  "{{ windows_burnt_toast__send_exe_path }}" \
    --id "${EPOCHSECONDS}-$$" \
    --message "Systemd unit \"$unit_name\" is failing."

  printf '%s\n' "$EPOCHSECONDS" > "$stamp_file"

  echo "Finished sending notification. unit=\"$unit_name\"" >&2
else
  echo "Skipped sending notification due to rate limit. unit=\"$unit_name\"" >&2
fi
