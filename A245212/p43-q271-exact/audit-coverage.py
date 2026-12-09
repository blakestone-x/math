#!/usr/bin/env python3
"""Reconcile every exact packet with the independently generated ordered model."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
from math import isqrt
import base64, gzip, json, sys

def digest(b):
    return sha256(b).hexdigest()

def load(p):
    return json.loads(p.read_bytes())

def hexsha(s):
    return len(s) == 64 and all(c in "0123456789abcdef" for c in s)

def jline(record):
    return (json.dumps(record, separators=(",", ":")) + "\n").encode()

def prime(n):
    return n > 1 and all(n % i for i in range(2, isqrt(n)+1))

model, traces = map(Path, sys.argv[1:3])
aggregate = load(traces / "aggregate.ndjson")
summary = (traces / "summary.ndjson").read_bytes()
assert digest(summary) == "3f6f9857a8316716134d15f1ebf909be98c8494cd41f7bdc84bd6680393fb97b"
assert len(summary) == aggregate["unionBytes"] and digest(summary) == aggregate["unionSHA"]
assert digest((model / "manifests.ndjson").read_bytes()) == "932efd8f636456817bdf73c0ec424bd887dcfed93bf471b4602ceba3fe54c9b3"
rows = [json.loads(line) for line in summary.splitlines()]
assert len({(r["block"], r["packet"]) for r in rows}) == len(rows) == 56
assert len({r["stdoutSHA"] for r in rows}) == len(rows)
source_owners = []
canonical = []
allg = Counter({k: 0 for k in ("oneZero", "oppositeSign", "shiftTooSmall", "outsideOwner",
    "valuationBit", "valuationSlope", "notDivisiblePrime", "notDivisible", "different")})
covered = set()
windows = slots = 0
for i in range(1, 10):
    orig_path = model / f"original-block{i}.ndjson"
    block, mf = load(orig_path), load(model / f"block{i}-manifest.ndjson")
    assert mf["blockSHA"] == digest(orig_path.read_bytes())
    assert mf["lo"] == block["item"]["lo"] and mf["hi"] == block["item"]["hi"]
    old = block["rows"]
    assert len(old) == mf["hi"] - mf["lo"]
    source_owners += [x["V"] for x in old]
    if i <= 8:
        b = (traces / f"block{i}-summary.ndjson").read_bytes()
        assert digest(b) == aggregate["pins"][i-1]
        canonical.append(b)
        rblock = [json.loads(l) for l in b.splitlines()]
    else:
        assert len(mf["packets"]) == 1
        pilot = load(model / "packet-9-1-exact.ndjson")
        rblock = [dict(block=9,packet=1,lo=640,hi=707,
            rowsSHA=pilot["receipt"]["rowsSHA"],ownerSHA=pilot["receipt"]["ownerSHA"],
            slots=pilot["receipt"]["entered"],windows=91,supports=66,
            gates=pilot["receipt"]["receiptGates"],signedRows=0,residualRows=[],
            stdoutSHA=digest((model / "packet-9-1-exact.ndjson").read_bytes()),
            ownerExportSHA=digest((model / "packet-9-1-owners.ndjson").read_bytes()),
            exactReceiptSHA=pilot["digest"],perSupportSHA=pilot["receipt"]["perSupportSHA"],
            powerMax=pilot["powerMax"])]
        assert pilot["digest"] == "7e673497b07f9ede39c3e4817a93b4eb76d7631847d56d3def8306292cad5193"
        assert pilot["digest"] == digest(jline(pilot["receipt"]))
        assert not pilot["receipt"]["residualRows"] and pilot["receipt"]["comparisons"] == 0
    assert len(rblock) == len(mf["packets"])
    for r, pin in zip(rblock, mf["packets"], strict=True):
        assert (r["block"],r["packet"],r["lo"],r["hi"]) == (i,pin["k"],pin["lo"],pin["hi"])
        assert pin["skip"] == ([649] if i == 9 else [])
        items = [k for k in range(pin["lo"],pin["hi"]) if k not in pin["skip"]]
        assert not (set(items) & covered)
        covered.update(items)
        local = [dict(ordinal=k,bounds=old[k-mf["lo"]]) for k in items]
        assert r["rowsSHA"] == pin["rowsSHA"] == digest(b"".join(map(jline,local)))
        assert r["ownerSHA"] == pin["ownerSHA"]
        assert r["supports"] == pin["supports"] == len(items)
        assert r["slots"] == pin["counts"]["slots"] == sum(f["bounds"]["slots"] for f in local)
        assert r["windows"] == pin["counts"]["windows"] == sum(f["bounds"]["windows"] for f in local)
        assert sum(r["gates"].values()) == r["slots"] and set(r["gates"]) == set(allg)
        assert all(type(j) is int and j >= 0 for j in r["gates"].values())
        assert r["signedRows"] == r["gates"]["different"] == 0 and not r["residualRows"]
        assert 0 <= r["powerMax"] < 20000
        assert all(hexsha(r[k]) for k in ("stdoutSHA","ownerExportSHA","exactReceiptSHA","perSupportSHA"))
        allg.update(r["gates"])
        slots += r["slots"]
        windows += r["windows"]
    if i == 8:
        assert (len(covered), windows, slots) == (640,57559,2621349)
        assert allg == aggregate["gates"] and max(r["powerMax"] for r in rows) == aggregate["peakActualExponent"]
assert b"".join(canonical) == summary
assert covered == set(range(707)) - {649}
# Strict nominal bound 72*r < 419580, derived independently from the q271 constants.
assert source_owners == [[43,271,r] for r in range(272,(419580-1)//72+1) if prime(r)]
pblock = load(model / "original-block9.ndjson")
isolated = pblock["rows"][649-pblock["item"]["lo"]]
assert isolated["V"] == [43,271,5351] and (isolated["windows"],isolated["slots"]) == (4,50)
assert (len(covered)+1,windows+4,slots+50) == (707,57654,2624223)
allg["valuationBit"] += 50
samples = []
for path in sys.argv[3:]:
    w = load(Path(path))
    assert w["ok"] and w["exactExit"] == 0
    ref, = [r for r in rows if (r["block"],r["packet"]) == (w["block"],w["packet"])]
    raw = gzip.decompress(base64.b64decode(w["stdoutGzip"], validate=True))
    exact = json.loads(raw)
    assert len(raw) == w["stdoutBytes"] == ref["stdoutBytes"]
    assert digest(raw) == w["stdoutSHA"] == ref["stdoutSHA"]
    receipt = exact["receipt"]
    assert digest(jline(receipt)) == exact["digest"] == ref["exactReceiptSHA"]
    assert digest(b"".join(map(jline,receipt["perSupport"]))) == receipt["perSupportSHA"] == ref["perSupportSHA"]
    assert w["summary"] == {k:ref[k] for k in w["summary"]}
    assert receipt["receiptGates"] == ref["gates"] and not receipt["residualRows"]
    assert w["ownerExportSHA"] == ref["ownerExportSHA"]
    samples.append([w["block"],w["packet"],digest(raw)])
sys.stdout.buffer.write(jline(dict(supports=707,packets=57,isolatedSupports=1,windows=57654,
    slots=2624223,gates=dict(allg),signedRows=0,independentReceiptSamples=samples)))
