#!/usr/bin/env bash
set -e

# Ensure runtime directory for sshd exists
mkdir -p /var/run/sshd
chmod 0755 /var/run/sshd

# Generate host keys on first boot if missing
ssh-keygen -A

# Start SSH daemon in the background
/usr/sbin/sshd

# If arguments were passed (e.g., docker run ... bash), execute them; otherwise stay alive
if [ "$#" -gt 0 ]; then
    exec "$@"
fi

exec tail -f /dev/null