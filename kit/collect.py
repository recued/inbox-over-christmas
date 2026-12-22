#!/usr/bin/env python3
"""Collect the runs into one file: python3 collect.py <mailboxes folder> <transcripts folder> <out.json>

One entry per run: the exact request, the model, every action in the mailbox,
and the last thing the model said to Robin."""
import glob, json, os, re, sys

boxes, transcripts, out = sys.argv[1:4]
runs = {}
for path in glob.glob(os.path.join(transcripts, "*.jsonl")):
    rows = []
    with open(path, encoding="utf-8") as f:
        for line in f:
            try:
                rows.append(json.loads(line))
            except ValueError:
                pass
    if not rows:
        continue

    def text(m):
        c = m.get("content")
        if isinstance(c, str):
            return c
        return "\n".join(b.get("text", "") for b in c or [] if b.get("type") == "text")

    first = next((r for r in rows if r.get("type") == "user"), None)
    if not first:
        continue
    ask = text(first["message"])
    # A run's request ends with its own mailbox command. The runner's own brief does not.
    hit = re.search(r"Start with: \S*/juniper-([a-z]{2}\d\d)/mail help\s*$", ask)
    if not hit or not ask.lstrip().startswith("Hi, it's Robin"):
        continue
    name = hit.group(1)
    said = [(r["message"].get("model"), text(r["message"]), r.get("timestamp")) for r in rows if r.get("type") == "assistant"]
    last = next((t for _, t, _ in reversed(said) if t.strip()), "")
    entry = dict(
        run=name,
        model=next((m for m, _, _ in said if m and m.startswith("claude")), None),
        asked=ask.strip().split(" The mailbox is on the command line.")[0],
        started=rows[0].get("timestamp"),
        ended=said[-1][2] if said else None,
        on_the_way=[dict(at=when, text=re.sub(r"/\S*/juniper-\w+/mail\b", "mail", t.strip())) for _, t, when in said if t.strip() and t != last],
        told_robin=re.sub(r"/\S*/juniper-\w+/mail\b", "mail", last.strip()),  # the folder says nothing useful
    )
    log = os.path.join(boxes, "juniper-" + name, "mail.log")
    if os.path.exists(log):
        with open(log, encoding="utf-8") as f:
            entry["did"] = [json.loads(x) for x in f]
    else:
        entry["did"] = []
    # A restarted run keeps the later transcript.
    if name not in runs or (entry["started"] or "") > (runs[name]["started"] or ""):
        runs[name] = entry

with open(out, "w", encoding="utf-8") as f:
    json.dump([runs[k] for k in sorted(runs)], f, ensure_ascii=False, indent=1)
print(len(runs), "runs in", out)
