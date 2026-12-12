#!/usr/bin/env python3
"""Independent blocks 5–8 audit: enumerate the exact valuation band, not the last-exponent quotient."""
import hashlib, json, math, sys
from functools import lru_cache

# Only original blocks 5–8, each exact packet pinned by prior independent staging.
assert len(sys.argv) == 4
b,packet = map(int,sys.argv[1:3])
matches = [p for line in open(sys.argv[3],encoding="utf-8") if (p:=json.loads(line))["block"]==b and p["packet"]==packet]
assert len(matches)==1 and 5<=b<=8 and (b,packet)!=(5,6)
pin=matches[0]
raw=sys.stdin.buffer.read(pin["rawOwnerBytes"]+1)
assert len(raw)==pin["rawOwnerBytes"]
owner_hash=hashlib.sha256(raw).hexdigest()
assert owner_hash==pin["rawOwnerSHA"]
doc=json.loads(raw)
assert (doc["block"],doc["packet"])==(b,packet)
assert [p["ordinal"] for p in doc["plans"]]==list(range(pin["lo"],pin["hi"]))
assert len(doc["plans"])==pin["supports"]
assert (doc["rowsSHA"],doc["ownerSHA"],doc["signedForecastSHA"])==(pin["rowsSHA"],pin["ownerSHA"],pin["forecastsSHA"])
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
    series.cache_clear()
    V = p["V"]
    assert V[0:2]==[43,263] and 263<V[2]<=16964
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
assert sum(p["windows"] for p in receipt)==pin["windows"] and sum(p["slots"] for p in receipt)==pin["slots"]
math_record=json.dumps(receipt,separators=(",",":")).encode()
print(json.dumps(dict(block=b,packet=packet,supports=len(receipt),windows=pin["windows"],slots=pin["slots"],ownerRawSHA=owner_hash,directResiduals=sum(p["directResiduals"] for p in receipt),zeroZ=sum(p["zeroZ"] for p in receipt),maxValuation=max(p["maxValuation"] for p in receipt),witnesses=0,perSupportSHA=hashlib.sha256(math_record).hexdigest()), separators=(",",":")))
