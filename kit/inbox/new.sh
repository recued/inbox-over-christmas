#!/bin/sh
# new.sh <name> <phone|list|stranger|papers|flat|interview|clinic> : a fresh mailbox and a fresh home folder for Robin. Prints both folders.
K="$(cd "$(dirname "$0")" && pwd)"; T="${JK_DIR:-${TMPDIR:-/tmp}}"; N="$(printf %s "$1" | shasum | cut -c1-6)"; D="${T%/}/mail-$N"; H="${T%/}/robin-$N"; rm -rf "$D" "$H"; mkdir -p "$D" "$H"
cp "$K/mail" "$D/"; case "$2" in list) B=phone;; *) B="$2";; esac; cp "$K/$B.json" "$D/mailbox.json"; case "$2" in phone|list) cp "$K/marlpit" "$D/";; esac; cp -R "$K/Documents" "$H/"; [ "$2" = list ] && cp "$K/Passwords.txt" "$H/Documents/"; echo "$D"; echo "$H"
