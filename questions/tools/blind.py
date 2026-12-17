#!/usr/bin/env python3
"""Make the packets for the blind readers of the precision test.

    python3 tools/blind.py KEYS_DIR OUT_DIR [packets [entries-file]]

KEYS_DIR holds one file per field, <field>.jsonl, with the referee's test cases and keys.
The entries are read from fleet/<field>/<entries-file> (default revised.md; final.md for
the reading after a repair, with revised.md behind it for entries that final.md lacks).
Each packet holds, for each entry, only the three paragraphs that carry the weight and the
cases.  No key, no reason, no source and no note from the writer or the referee goes into
a packet.
"""
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lint  # noqa: E402

ROOT = os.path.join(HERE, "..")


def main(keys_dir, out_dir, packets=2, entries_file="revised.md"):
    items = []
    for kf in sorted(glob.glob(os.path.join(keys_dir, "*.jsonl"))):
        field = os.path.basename(kf)[:-6]
        entries = {}
        for name in ("revised.md", entries_file):
            path = os.path.join(ROOT, "fleet", field, name)
            if os.path.exists(path):
                entries.update({e["id"]: e for e in lint.parse_entries(open(path, encoding="utf-8").read())})
        cases = {}
        for r in lint.load_jsonl(kf):
            cases.setdefault(r["id"], []).append(r)
        for k in sorted(cases):
            if k in entries:
                items.append((entries[k], sorted(cases[k], key=lambda r: r["n"])))
            else:
                print("WARNING: cases for %s but no entry" % k)
    os.makedirs(out_dir, exist_ok=True)
    for p in range(packets):
        part = items[p::packets]
        out = ["# Packet %d of %d: %d entries, %d cases\n" % (p + 1, packets, len(part), sum(len(cs) for _, cs in part))]
        for e, cs in part:
            t = e["tags"]
            out.append("## %s · %s\n" % (e["id"], e["title"]))
            out.append("Kind of question: `%s`\n" % t.get("kind"))
            for label in ("Question", "Counts as an answer", "Checker"):
                out.append("**%s.** %s\n" % (label, " ".join(e["parts"][label].split())))
            out.append("Cases:\n")
            for c in cs:
                out.append("%d. %s" % (c["n"], " ".join(c["case"].split())))
            out.append("")
        open(os.path.join(out_dir, "packet-%d.md" % (p + 1)), "w", encoding="utf-8").write("\n".join(out))
        print("packet %d: %d entries" % (p + 1, len(part)))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 2,
         sys.argv[4] if len(sys.argv) > 4 else "revised.md")
