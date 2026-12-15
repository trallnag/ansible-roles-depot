#!/usr/bin/sh

# ANSIBLE-bb850f47-c1b7-4603-a2c2-18b977b15732

set -eu

if [ -f "{{ windows_gpg_agent_trigger__lock_path }}" ]; then
  rm -f "{{ windows_gpg_agent_trigger__lock_path }}"
  echo "Deleted agent sentinel lock file." >&2
fi

echo "Forever triggering GnuPG agent..." >&2

while :; do
  timeout 5s "{{ windows_gpg_agent_trigger__exe_path }}" /bye
  sleep 60
done
