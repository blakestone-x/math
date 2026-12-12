#!/usr/bin/env python3
"""Independently reconcile q269 canonical anchors, packet ledgers and prior exclusions."""
from collections import Counter
from hashlib import sha256
from math import isqrt
from pathlib import Path
import base64, gzip, json, sys

def sha(b): return sha256(b).hexdigest()
def jl(x): return (json.dumps(x,separators=(",",":"))+"\n").encode()
def sh(s): return len(s)==64 and not set(s)-set("0123456789abcdef")
def load(p): return json.loads(p.read_bytes())
def rows(p): return [json.loads(s) for s in p.read_bytes().splitlines()]
def prime(v): return v>1 and all(v%i for i in range(2,isqrt(v)+1))

model,cur,pilot,prior=map(Path,sys.argv[1:5])
exact=[] 
for n in ("exact-summary-1-6.ndjson","exact-summary-7-10.ndjson"):
    exact += rows(cur/n)
owner_raw=(cur/"owner-pins.ndjson").read_bytes()
forecast_raw=(cur/"preflight.ndjson").read_bytes()
assert sha(owner_raw)=="a04953930f7cb720688d6a1c4ba34bafa7bb0cb89bbbae3e692fefc2624c81ba"
assert sha(forecast_raw)=="ded46aa690c154be081096eec0e15289f2d23bd8b3f0de1c8ee51b04347bb541"
owner=[json.loads(x) for x in owner_raw.splitlines()]
forecast=[json.loads(x) for x in forecast_raw.splitlines()]
assert len(exact)==len(owner)==len(forecast)==67
KEY=lambda r:(r["block"],r["packet"])
order=list(map(KEY,exact))
assert order==sorted(set(order)) and order==list(map(KEY,owner))==list(map(KEY,forecast))
assert len({r["primaryRawSHA"] for r in exact})==67
lookup=dict(zip(order,zip(exact,owner,forecast),strict=True))
assert sha((model/"manifests.ndjson").read_bytes())=="fd9faa72085c83dad39bc1a6abfd6d73759e08f05bac7ccc4a5cb45e9742ba72"
frozen=[]
full_cover=set()
tested=set()
support_primes=[]
gate=Counter({k:0 for k in ("oneZero","oppositeSign","shiftTooSmall","outsideOwner","valuationBit","valuationSlope","notDivisiblePrime","notDivisible","different")})
win=slots=pros_win=pros_slots=0
for block in range(1,12):
    original=model/f"original-block{block}.ndjson"
    blockfile=model/f"block{block}-manifest.ndjson"
    old,new=load(original),load(blockfile)
    frozen.append(blockfile.read_bytes())
    assert old["block"]==new["block"]==block and old["selector"]=="negative269"
    assert sha(original.read_bytes())==new["blockSHA"]
    assert (new["lo"],new["hi"])==(old["item"]["lo"],old["item"]["hi"])
    assert len(old["rows"])==new["hi"]-new["lo"]
    support_primes.extend(x["V"] for x in old["rows"])
    for i,p in enumerate(new["packets"],1):
        assert p["k"]==i and p["skip"]==([766] if p["lo"]<=766<p["hi"] else [])
        inds=[j for j in range(p["lo"],p["hi"]) if j not in p["skip"]]
        assert not (full_cover&set(inds)) and new["lo"]<=p["lo"]<p["hi"]<=new["hi"]
        ans=[dict(ordinal=j,bounds=old["rows"][j-new["lo"]]) for j in inds]
        assert sha(b"".join(map(jl,ans)))==p["rowsSHA"]
        assert p["supports"]==len(ans)
        assert p["counts"]["slots"]==sum(x["bounds"]["slots"] for x in ans)
        assert p["counts"]["windows"]==sum(x["bounds"]["windows"] for x in ans)
        full_cover.update(inds)
        pros_win+=p["counts"]["windows"]
        pros_slots+=p["counts"]["slots"]
        if (block,i)==(6,13):
            z=load(pilot);r=z["receipt"]
            assert sha(jl(r))==z["digest"]=="c056f49737d12286811f00415a2dd420dcc415d06fad38b719d7dbbaf5789178"
            assert inds==[479] and r["ordinal"]==479 and r["V"]==[43,269,3877]
            assert r["ownerSHA"]==p["ownerSHA"] and r["rowsSHA"]==p["rowsSHA"]
            assert r["windows"]==p["counts"]["windows"]==122 and r["slots"]==r["stat"]["entered"]==p["counts"]["slots"]==9004
            assert r["stat"]["confirmed"]==r["stat"]["comparisonOriginal"]==r["stat"]["comparisonScaled"]==0 and not r["residualRows"]
            assert sum(r["stat"]["counts"].values())==9004
            continue
        if (block,i)==(11,1):
            assert inds==list(range(800,833)) and p["counts"]["windows"]==p["counts"]["slots"]==0
            continue
        r,o,f=lookup.pop((block,i))
        assert (r["lo"],r["hi"],r["skip"])==(o["lo"],o["hi"],o["skip"])==(p["lo"],p["hi"],p["skip"])
        for k,v in {"supports":p["supports"],"windows":p["counts"]["windows"],"slots":p["counts"]["slots"],"ownerSHA":p["ownerSHA"]}.items():
            assert r[k]==o[k]==f[k]==v
        assert r["rowsSHA"]==o["rowsSHA"]==p["rowsSHA"]
        assert o["forecastsSHA"]==f["forecastsSHA"]==p["signedForecastSHA"]
        assert r["rawOwnerSHA"]==o["rawOwnerSHA"]==f["rawOwnerSHA"]
        assert f["terminalTests"]==0 and 0<r["exactPowerMax"]<=1112
        assert r["signedRows"]==r["gates"]["different"]==0 and r["residualSHA"]==sha(b"")
        assert set(r["gates"])==set(gate) and sum(r["gates"].values())==r["slots"]
        assert all(type(x) is int and x>=0 for x in r["gates"].values())
        assert all(sh(r[k]) for k in ("ownerSHA","rawOwnerSHA","primaryRawSHA","perSupportSHA","exactReceiptSHA","auditRawSHA"))
        tested.update(inds);win+=r["windows"];slots+=r["slots"]
        gate.update(r["gates"])
assert not lookup and b"".join(frozen)==(model/"manifests.ndjson").read_bytes()
assert (win,slots,len(tested))==(66979,3196444,798)
assert tested==set(range(800))-{479,766} and full_cover==set(range(833))-{766}
assert (pros_win,pros_slots)==(67101,3205448)
# Independent exact strict nominal arithmetic for the support census.
assert support_primes==[[43,269,v] for v in range(270,(416472-1)//60+1) if prime(v)]
prior=load(prior)
pr=prior["receipt"]
assert sha(jl(pr))==prior["digest"]=="4fc457c9ea1b6e59862c0667c5d4d555a7114764e30fdf2d979d3b21b9f8b5ea"
assert pr["originalIndex"]==766 and pr["bounds"]["V"]==support_primes[766]==[43,269,6329]
assert pr["bounds"]["windows"]==pr["bounds"]["slots"]==pr["stats"]["entered"]==pr["stats"]["counts"]["valuationBit"]==1
assert not pr["residualRows"]
assert gate==dict(oneZero=0,oppositeSign=0,shiftTooSmall=0,outsideOwner=13130,valuationBit=614680,
    valuationSlope=1640369,notDivisiblePrime=922192,notDivisible=6073,different=0)
gate.update(load(pilot)["receipt"]["stat"]["counts"]);gate["valuationBit"]+=1
assert sum(gate.values())==3205449
samples=[]
for path in sys.argv[5:]:
    w=load(Path(path)); key=KEY(w)
    r,= [row for row in exact if KEY(row)==key]
    assert w["ok"] and w["auditExit"]==0 and w["primaryRawSHA"]==r["primaryRawSHA"] and w["auditStdoutSHA"]==r["auditRawSHA"]
    raw=gzip.decompress(base64.b64decode(w["auditStdoutGzip"],validate=True))
    a=json.loads(raw)
    assert sha(raw)==w["auditStdoutSHA"] and all(r[k]==v for k,v in a.items())
    samples.append(list(key))
sys.stdout.buffer.write(jl(dict(supports=833,activePackets=68,analyticPacketSupports=33,standalonePriorSupports=1,
  windows=67102,slots=3205449,gates=dict(gate),signedRows=0,resumedSamples=samples)))
