#!/usr/bin/env python3
"""Independent explicit-sum audit of the sole q271 remainder pilot block 9, packet 1."""
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from pathlib import Path
import json, math, resource, sys, time

G=("oneZero","oppositeSign","shiftTooSmall","outsideOwner","valuationBit",
   "valuationSlope","notDivisiblePrime","notDivisible","different")
PIN="faec1ee46a9d4d0960d8eec139b2a41aea0d4e9b81c243497b469249206defba"
START=time.monotonic()
def guard():
    assert time.monotonic()-START < 44
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 150*1024
def ln(a):return (json.dumps(a,separators=(",",":"))+"\n").encode()
def sha(b):return sha256(b).hexdigest()
def prime(v):return v>1 and all(v%d for d in range(2,math.isqrt(v)+1))
@lru_cache(maxsize=1024)
def local(v,d):
    assert 0<=d<20000
    a=1; h=s=0
    for j in range(d+1):
        h+=(j+1)*a;s+=a
        if j<d:a*=v
    return h,s,(d+1)*a

assert len(sys.argv)==3
o=json.loads(Path(sys.argv[1]).read_bytes())
exact=json.loads(Path(sys.argv[2]).read_bytes())
r=exact["receipt"]
assert o["block"]==r["block"]==9 and o["packet"]==r["packet"]==1
assert o["ownerSHA"]==r["ownerSHA"]==PIN
assert sha(b"".join(map(ln,o["plans"])))==PIN
assert sha(ln(r))==exact["digest"]
assert sha(b"".join(map(ln,r["perSupport"])))==r["perSupportSHA"]
assert [x["ordinal"] for x in o["plans"]]==[i for i in range(640,707) if i!=649]
hs2,ss2,us2=local(2,36)
total=Counter({k:0 for k in G});rs=[];entered=0
for plan in o["plans"]:
    ordinal,V=plan["ordinal"],plan["V"]
    assert V[0:2]==[43,271] and 271<V[2]<=5827 and all(map(prime,V))
    counts={k:0 for k in G}
    stats=dict(counts=counts,entered=0,comparisonOriginal=0,comparisonScaled=0,
               confirmed=0,largestZ=0,largestTestExponent=0,largestTestPowerBits=0)
    ray,window=sha256(),sha256()
    for ix,owner in enumerate(plan["owners"]):
        i,e,j,u,lo,hi,k,v,last,U,oldpower=owner
        assert sorted([i,j,k])==[0,1,2] and u==V[j] and v==V[k]
        h1,s1,u1=local(V[i],e)
        g={x:0 for x in G}
        for f in range(lo,hi):
            guard()
            h2,s2,u2=local(u,f)
            P,Q,W=hs2*h1*h2,ss2*s1*s2,2*us2*u1*u2
            w=v-1; Z=w*Q-P; theta=w*W-v*P
            zbits=abs(Z).bit_length(); assert zbits<=U
            stats["largestZ"]=max(stats["largestZ"],zbits)
            assert Z or theta
            B=0; direct=""; scaled=""
            if not Z or not theta:gate="oneZero"
            elif (Z>0)!=(theta>0):gate="oppositeSign"
            else:
                B=(v*Z)//(w*theta);d=B-1
                if B<2:gate="shiftTooSmall"
                elif d<last:gate="outsideOwner"
                elif d>=zbits:gate="valuationBit"
                elif (v.bit_length()-1)*d>=zbits:gate="valuationSlope"
                elif Z%v:gate="notDivisiblePrime"
                else:
                    assert d<20000
                    Y=v**d
                    assert Y.bit_length()<=oldpower
                    stats["largestTestExponent"]=max(stats["largestTestExponent"],d)
                    stats["largestTestPowerBits"]=max(stats["largestTestPowerBits"],Y.bit_length())
                    if Z%Y:gate="notDivisible"
                    else:
                        H,S,Uv=local(v,d)
                        di=P*H+Q*S-W*Uv
                        sc=(v*Y-1)*Z-w*B*Y*theta
                        assert w*w*di==sc and di!=0
                        direct,scaled=str(di),str(sc)
                        rs.append([ordinal,V,ix,i,e,j,u,f,v,d,direct,scaled])
                        stats["comparisonOriginal"]+=1;stats["comparisonScaled"]+=1
                        gate="different"
            stats["entered"]+=1; counts[gate]+=1;g[gate]+=1
            ray.update((",".join(map(str,[ix,i,e,j,u,f,v,Z,theta,B,gate,direct,scaled]))+"\n").encode())
        window.update(ln(dict(owner=owner,gates=g)))
    expected=r["perSupport"][o["plans"].index(plan)]
    assert expected==dict(ordinal=ordinal,V=V,raySHA=ray.hexdigest(),windowGateSHA=window.hexdigest(),stats=stats)
    total.update(counts);entered+=stats["entered"]
assert entered==r["entered"]==2824 and dict(total)==r["receiptGates"]
assert rs==r["residualRows"] and len(rs)==r["comparisons"]
sys.stdout.buffer.write(ln(dict(block=9,packet=1,slots=entered,supports=len(o["plans"]),gates=dict(total),signedRows=len(rs),ownerSHA=PIN,exactReceiptSHA=exact["digest"])))
