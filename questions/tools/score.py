#!/usr/bin/env python3
"""Score the precision test: compare the blind readers' verdicts with the referees' keys.

    python3 tools/score.py KEYS_DIR READERS_DIR OUT.json

A case is "agreed" when every reader who judged it gave the key.  An entry passes at first
reading when all five of its cases are agreed.
"""
import collections
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lint  # noqa: E402


def main(keys_dir, readers_dir, out):
    key = {}
    for kf in sorted(glob.glob(os.path.join(keys_dir, "*.jsonl"))):
        for r in lint.load_jsonl(kf):
            key[(r["id"], r["n"])] = r
    votes = collections.defaultdict(dict)
    for rf in sorted(glob.glob(os.path.join(readers_dir, "*.jsonl"))):
        name = os.path.basename(rf)[:-6]
        for r in lint.load_jsonl(rf):
            if (r["id"], r["n"]) in key:
                votes[(r["id"], r["n"])][name] = r
    entries = collections.defaultdict(lambda: {"cases": [], "disputed": 0, "read": 0})
    conf = collections.Counter()
    per_reader = collections.defaultdict(lambda: [0, 0])
    for (i, n), k in sorted(key.items()):
        v = votes.get((i, n), {})
        agreed = bool(v) and all(x["verdict"] == k["key"] for x in v.values())
        for name, x in v.items():
            conf[(k["key"], x["verdict"])] += 1
            per_reader[name][0] += x["verdict"] == k["key"]
            per_reader[name][1] += 1
        e = entries[i]
        e["cases"].append({"n": n, "key": k["key"], "borderline": k.get("borderline"),
                           "readers": {name: x["verdict"] for name, x in v.items()},
                           "notes": {name: x.get("note", "") for name, x in v.items() if x.get("note")},
                           "agreed": agreed})
        e["read"] += bool(v)
        e["disputed"] += (not agreed) and bool(v)
    res = {"entries": entries,
           "summary": {"entries": len(entries),
                       "all_five_agreed": sum(1 for e in entries.values() if e["read"] == 5 and e["disputed"] == 0),
                       "one_disputed": sum(1 for e in entries.values() if e["disputed"] == 1),
                       "two_or_more_disputed": sum(1 for e in entries.values() if e["disputed"] >= 2),
                       "not_fully_read": sum(1 for e in entries.values() if e["read"] < 5),
                       "cases": len(key),
                       "cases_agreed": sum(c["agreed"] for e in entries.values() for c in e["cases"])},
           "readers": {k: {"agree": a, "of": b} for k, (a, b) in per_reader.items()},
           "confusion": {"%s->%s" % k: v for k, v in sorted(conf.items())}}
    json.dump(res, open(out, "w"), indent=1)
    print(json.dumps(res["summary"]))
    print(json.dumps(res["readers"]))
    print(json.dumps(res["confusion"]))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], sys.argv[3])
