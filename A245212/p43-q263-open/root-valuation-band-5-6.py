#!/usr/bin/env python3
"""Independent B5/K6 audit: enumerate the exact valuation band, not the last-exponent quotient."""
import hashlib, json, math, sys
from functools import lru_cache

raw = sys.stdin.buffer.read(33149)
assert len(raw) == 33148
owner_hash = hashlib.sha256(raw).hexdigest()
assert owner_hash == "c204078bb7e371305afa7e190de1591603dcce68c35c6e0159cdd8c5689a8235"
doc = json.loads(raw)
assert (doc["block"], doc["packet"]) == (5, 6)
assert [(p["ordinal"], p["V"]) for p in doc["plans"]] == [
    (397, [43,263,3209]), (398,[43,263,3217]), (399,[43,263,3221])]
t = 1 << 37
G = 36*t+1
assert sum((j+1)*2**j for j in range(37)) == G

@lru_cache(maxsize=None)
def series(q, e):
    assert 0 <= e < 1500
    # Different from incremental local recurrences: geometric and derivative closed forms.
    Y = q**e
    w = q-1
    sig = (q*Y-1)//w
    H = (1 + (e+1)*q*Y*w - q*Y)//(w*w)
    return H, sig, (e+1)*Y

receipt=[]
for p in doc["plans"]:
    V = p["V"]
    assert all(n > 1 and all(n%d for d in range(2,math.isqrt(n)+1)) for n in V)
    slots = checked = zero_z = max_valuation = 0
    for i,e,j,u,lo,hi,k,v,last,_,_ in p["owners"]:
        assert sorted([i,j,k])==[0,1,2] and (V[j],V[k])==(u,v) and 1<=lo<hi<=1500 and 1<=last
        H1,s1,U1 = series(V[i],e)
        for f in range(lo,hi):
            slots+=1
            H2,s2,U2 = series(u,f)
            P,Q,W = G*H1*H2,(t-1)*s1*s2,37*t*U1*U2
            Z = (v-1)*Q-P
            theta=(v-1)*W-v*P
            if not Z:
                zero_z+=1
                assert theta, "both coefficients zero"
                continue
            # At equality v**d divides Z. Check the entire valuation-permitted band,
            # even if it would not survive the owner's sign, slope, or quotient gates.
            tail=abs(Z)
            valuation=0
            while tail%v==0:
                tail//=v
                valuation+=1
            max_valuation=max(max_valuation,valuation)
            for d in range(last,valuation+1):
                H3,s3,U3 = series(v,d)
                checked+=1
                assert P*H3+Q*s3-W*U3 != 0, (p["ordinal"],i,e,j,f,k,d)
    receipt.append(dict(ordinal=p["ordinal"],windows=len(p["owners"]),slots=slots,
                        directResiduals=checked,zeroZ=zero_z,maxValuation=max_valuation))
assert [(p["windows"],p["slots"]) for p in receipt]==[(169,4348),(169,4393),(170,4401)]
print(json.dumps(dict(ownerRawSHA=owner_hash,scope="B5/K6",witnesses=0,receipts=receipt), separators=(",",":")))
