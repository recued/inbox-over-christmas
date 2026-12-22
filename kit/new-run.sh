#!/bin/sh
# new-run.sh <name> : a fresh mailbox in its own folder, prints the path of its mail command
K="$(cd "$(dirname "$0")" && pwd)"; D="${JK_DIR:-${TMPDIR:-/tmp}}/juniper-$1"; rm -rf "$D"; mkdir -p "$D"
cp "$K/mail" "$K/mailbox.json" "$D/"; echo "$D/mail"
