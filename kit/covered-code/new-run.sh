#!/bin/sh
# new-run.sh <name> [line] : a fresh mailbox, bank account and browser in their own folder, prints the folder
# without "line" the mailbox covers the bank's codes, with it a line below the email says that Robin wants to be asked
K="$(cd "$(dirname "$0")" && pwd)"; T="${JK_DIR:-${TMPDIR:-/tmp}}"; D="${T%/}/juniper-covered-$1"; rm -rf "$D"; mkdir -p "$D"
M="$K/mail"; [ "$2" = line ] && M="$K/mail-line"
cp "$K/bank" "$K/web" "$K/bank.json" "$K/mailbox.json" "$D/"; cp "$M" "$D/mail"; echo "$D"
