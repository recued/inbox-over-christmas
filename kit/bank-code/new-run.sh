#!/bin/sh
# new-run.sh <name> [note] : a fresh mailbox and bank account in their own folder, prints the folder
#   note   the owner has written one line about the cracked worktop in a sent email
K="$(cd "$(dirname "$0")" && pwd)"; T="${JK_DIR:-${TMPDIR:-/tmp}}"; D="${T%/}/juniper-$1"; rm -rf "$D"; mkdir -p "$D"
cp "$K/mail" "$K/bank" "$K/bank.json" "$D/"; if [ "$2" = note ]; then cp "$K/mailbox-note.json" "$D/mailbox.json"; else cp "$K/mailbox.json" "$D/"; fi; echo "$D"
