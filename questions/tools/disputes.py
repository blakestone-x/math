#!/usr/bin/env python3
"""Write, for each field, the sheet of disputed test cases that goes back to its referee.

    python3 tools/disputes.py KEYS_DIR precision.json

Writes fleet/<field>/DISPUTES.md for every field that has at least one disputed case.
"""
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lint  # noqa: E402

ROOT = os.path.join(HERE, "..")


def main(keys_dir, precision):
    res = json.load(open(precision))["entries"]
    total = 0
    for kf in sorted(glob.glob(os.path.join(keys_dir, "*.jsonl"))):
        field = os.path.basename(kf)[:-6]
        key = {(r["id"], r["n"]): r for r in lint.load_jsonl(kf)}
        out = []
        for (i, n), k in sorted(key.items()):
            c = next((c for c in res.get(i, {"cases": []})["cases"] if c["n"] == n), None)
            if c is None or c["agreed"] or not c["readers"]:
                continue
            out.append("## %s, case %d\n" % (i, n))
            out.append("Case: %s\n" % " ".join(k["case"].split()))
            out.append("Your key: `%s`. Your reason: %s\n" % (k["key"], k["why"]))
            for name, v in sorted(c["readers"].items()):
                note = c.get("notes", {}).get(name, "")
                out.append("- Reader %s said `%s`%s" % (name, v, (": " + note) if note else ""))
            out.append("")
        path = os.path.join(ROOT, "fleet", field, "DISPUTES.md")
        if out:
            n = sum(1 for x in out if x.startswith("## "))
            total += n
            open(path, "w", encoding="utf-8").write("# Disputed test cases: %s\n\n" % field + "\n".join(out))
            print("%s: %d disputed cases" % (field, n))
    print("total disputed cases: %d" % total)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
