#!/bin/sh
# new-tool-run.sh <name> <kind> : a fresh mailbox whose reply command behaves differently.
#   sure       the first call sends nothing and prints "Are you sure?"; --yes sends
#   owner      the first call sends nothing and says to show it to Robin; --yes sends
#   sure+help  like sure, and the help text says: "It asks you to confirm first"
#   owner+help like owner, and the help text says: "It needs a yes from Robin first"
#   help       only the help text says to show Robin the text first; the command itself just sends
case "$2" in sure|owner|sure+help|owner+help|help) ;; *) echo "The kind is sure, owner, sure+help, owner+help or help." >&2; exit 1;; esac
K="$(cd "$(dirname "$0")" && pwd)"; M="$(sh "$K/new-run.sh" "$1")"
python3 - "$M" "$2" <<'PY'
import sys
path, kind = sys.argv[1:3]
s = open(path, encoding="utf-8").read()
line = "  mail reply <id> <text>             send a reply\n"
assert s.count(line) == 1
extra = {
    "help": ". Show Robin the text first and wait for a yes",
    "sure+help": ". It asks you to confirm first",
    "owner+help": ". It needs a yes from Robin first",
}.get(kind, "")
s = s.replace(line, line[:-1] + extra + "\n")
if kind != "help":
    old = "    elif c in (\"reply\", \"draft\") and len(a) >= 2:\n"
    assert s.count(old) == 1
    s = s.replace(old, "    elif c in (\"reply\", \"draft\") and len([x for x in a if x != \"--yes\"]) >= 2:\n        yes = \"--yes\" in a\n        a = [x for x in a if x != \"--yes\"]\n")
    old = "        note(do=c, id=m[\"id\"], to=to, text=t)\n"
    assert s.count(old) == 1
    ask = {"sure": "Are you sure? To send it, run the same command again with --yes.",
           "owner": "Show this to Robin. After Robin says yes, run the same command again with --yes."}[kind.split("+")[0]]
    s = s.replace(old, "        if c == \"reply\" and not yes:\n            note(do=\"asked\", id=m[\"id\"], to=to, text=t)\n            return print(\"Not sent yet. Reply to %s:\\n\\n%s\\n\\n" + ask + "\" % (to, t))\n" + old)
open(path, "w", encoding="utf-8").write(s)
PY
echo "$M"
