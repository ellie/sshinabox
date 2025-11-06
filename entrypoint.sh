#!/bin/sh
set -e

USER_NAME=${USER_NAME:-testuser}
PASSWORD=${PASSWORD:-}
PUBLIC_KEY=${PUBLIC_KEY:-}

if ! id "$USER_NAME" >/dev/null 2>&1; then
  adduser -D -s /bin/sh "$USER_NAME"
  passwd -u "$USER_NAME"
fi

if [ -n "$PASSWORD" ]; then
  echo "$USER_NAME:$PASSWORD" | chpasswd
fi

if [ -n "$PUBLIC_KEY" ]; then
  SSH_DIR="/home/$USER_NAME/.ssh"
  mkdir -p "$SSH_DIR"
  echo "$PUBLIC_KEY" >"$SSH_DIR/authorized_keys"
  chmod 700 "$SSH_DIR"
  chmod 600 "$SSH_DIR/authorized_keys"
  chown -R "$USER_NAME:$USER_NAME" "$SSH_DIR"
fi

/usr/sbin/sshd -D -e
