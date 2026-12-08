#!/usr/bin/env python3
"""Independent q271 packet arithmetic audit. No terminal arithmetic."""
import hashlib
import json
import resource
import sys
import time

OLD_SHA = "68c919080e0f1394eb6cb2ef03fb809a385f9b45a6ab0bfa5c79be8782c849cd"
UNION_SHA = "932efd8f636456817bdf73c0ec424bd887dcfed93bf471b4602ceba3fe54c9b3"
MODELS = ["a1cc4e82d9bc68dc0d0c562b69abdb775409ba60e35465e52ac693dcb3dbef2d","2ae488bf680646d79b6b7f2c381e8ffd24696b9c71b6deacb94e562767d42b77","8073e657edeca7e77a8ff671f9e8d9ea443f1966b4e7cbc0b0c91dd9bb22745b","aef8d2c1883294f215755578ca232ab72e3f115ed28769260532b809121a4714","c6d90bd656c98ce44cbbe83e81e37e5d820026ec4b2a28d60281e29a00fb332e","216bbeb40c6ba98a04aab43cb85196961f988723111749b64922a17637a52e70","5651c3c161be38a8fcbb71cf6e9df5ad25d1877ac549fbec917a9af20cda444c","f2486f8a725416ca0904e564557ae0296a12810272646613d79bad4cdd02df48","753fdd435e0b67911c763bb1287baac5566f6088df30179c6159b408575d7de4"]
FIELDS = ("first", "honly", "highFloors", "retiredWindows", "retiredSlots", "windows", "slots")
START = time.monotonic()


def verify(ok, label):
    if not ok:
        raise RuntimeError(label)


def guard():
    verify(time.monotonic() - START < 44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 153600, "time/RSS guard")


def sha(data):
    return hashlib.sha256(data).hexdigest()


def pack(row):
    return (json.dumps(row, separators=(",", ":")) + "\n").encode()


def audit_anchor(raw, b, model, meta):
    # Optional direct replay of the deterministic greedy rule on authenticated original rows.
    old = json.loads(raw)
    verify(sha(raw) == meta["receipt"] and len(raw) == meta["bytes"]
           and old["selector"] == "negative271" and old["block"] == b
           and sha(b"".join(map(pack, old["rows"]))) == meta["rowDigest"], "frozen source anchor")
    eligible = []
    for ix, item in enumerate(old["rows"], meta["lo"]):
        if ix == 649:
            verify(item["V"] == [43, 271, 5351] and item["slots"] == 50, "omit exact original pilot")
            continue
        eligible.append({"ordinal": ix, "bounds": item})
    verify(sha(b"".join(map(pack, eligible))) == model["rowsSHA"], "ordered model anchor rows")
    groups, row, windows, slots = [], [], 0, 0
    for entry in eligible:
        anchor = entry["bounds"]
        ow, os = anchor["windows"], anchor["slots"]
        if len(row) == 80 or windows + ow > 3000 or slots + os > 55000:
            verify(bool(row), "single source anchor larger than quota")
            groups.append(row)
            row, windows, slots = [], 0, 0
        row.append(entry)
        windows, slots = windows + ow, slots + os
    if row:
        groups.append(row)
    verify(len(groups) == len(model["packets"]), "greedy packet size")
    for entries, pkt in zip(groups, model["packets"]):
        verify(pkt["lo"] == entries[0]["ordinal"] and pkt["hi"] == entries[-1]["ordinal"] + 1
               and pkt["rowsSHA"] == sha(b"".join(map(pack, entries)))
               and pkt["counts"] == {k: sum(x["bounds"][k] for x in entries) for k in FIELDS}
               and pkt["first"] == entries[0]["bounds"]["V"] and pkt["last"] == entries[-1]["bounds"]["V"],
               "direct original anchor grouping")


def main():
    raw = sys.stdin.buffer.read(260001)
    verify(len(raw) <= 260000, "bounded anchored model input")
    lines = raw.splitlines(keepends=True)
    verify(10 <= len(lines) <= 19 and sha(lines[0]) == OLD_SHA
           and sha(b"".join(lines[1:10])) == UNION_SHA, "immutable original and model union")
    old = json.loads(lines[0])
    models = [json.loads(r) for r in lines[1:10]]
    regions, stats = [], dict.fromkeys(FIELDS, 0)
    pa = []
    for b, (m, meta) in enumerate(zip(models, old["blocks"]), 1):
        guard()
        verify(sha(lines[b]) == MODELS[b-1] and m["block"] == b and m["blockSHA"] == meta["receipt"]
               and (m["lo"], m["hi"]) == (meta["lo"], meta["hi"])
               and m["excluded"] == ([649] if b == 9 else []), "model block source range")
        v, next_id, local = [], m["lo"], dict.fromkeys(FIELDS, 0)
        for ix, p in enumerate(m["packets"], 1):
            verify(p["k"] == ix and p["lo"] == next_id and p["lo"] < p["hi"] <= m["hi"], "packet disjoint ordinal span")
            verify(p["skip"] == ([649] if p["lo"] <= 649 < p["hi"] else []), "exact pilot omission")
            represented = [j for j in range(p["lo"], p["hi"]) if j not in p["skip"]]
            verify(len(represented) == p["supports"] <= 80 and 0 < p["counts"]["slots"] <= 55000
                   and 0 < p["counts"]["windows"] <= 3000, "bounded packet quotas")
            next_id = p["hi"]
            v.extend(represented)
            pa.append(p)
            for k in FIELDS:
                local[k] += p["counts"][k]
        expected = list(meta["counts"])
        if b == 9:
            expected[0] -= 53
            expected[2] -= 4
            expected[3] -= 50
        verify([m["counts"][k] for k in ("first", "honly", "windows", "slots")] == expected,
               "immutable baseline block count minus pilot")
        verify(next_id == m["hi"] and len(v) == m["supports"] and local == m["counts"], "exact block union")
        for k in FIELDS:
            stats[k] += local[k]
        regions.extend(v)
    verify(regions == [i for i in range(707) if i != 649], "complete disjoint ordinal coverage")
    adjustment = {"first":53,"highFloors":53,"windows":4,"slots":50}
    verify(all(stats[k] == old["summary"][k] - adjustment.get(k, 0) for k in FIELDS), "exact original union minus pilot")
    direct = []
    for raw_anchor in lines[10:]:
        guard()
        a = json.loads(raw_anchor)
        b = a["block"]
        verify(isinstance(b, int) and 1 <= b <= 9 and b not in direct, "unique original anchor block ID")
        audit_anchor(raw_anchor,b,models[b-1],old["blocks"][b-1])
        direct.append(b)
    guard()
    print(json.dumps({"supports":len(regions),"packets":len(pa),"stats":stats,
          "maxPacket":[max(p["supports"] for p in pa),max(p["counts"]["windows"] for p in pa),
                       max(p["counts"]["slots"] for p in pa)],
          "zeroSlotSupports":sum(p["zeroSlots"] for p in pa),"directAnchorBlocks":direct,
          "unionSHA":UNION_SHA,"terminalTests":0},separators=(",", ":")))


if __name__ == "__main__":
    main()
