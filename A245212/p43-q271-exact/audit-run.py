#!/usr/bin/env python3
"""q271 exact remainder driver + independent divisor-sum/gate audit. No block 9 mode."""
import base64
from collections import Counter
import gzip
from hashlib import sha256
import json
import math
from pathlib import Path
import resource
import subprocess
import sys
import time
import traceback

G=("oneZero","oppositeSign","shiftTooSmall","outsideOwner","valuationBit",
   "valuationSlope","notDivisiblePrime","notDivisible","different")
OLD_PINS=["d49fa79d1665d384ca2f89978e159656f3fbc3f2a0d059fb67a1666ac39b5b68","e08d06b7f368570c1257ea9fef7ac1a9663a3229aa0165ce5206f85b3e400329","682340e02808fb98d44c20fc3f936e1f6d993053be602415180040470a686571","4839358ed5e168660d0bfa63117d48d1f68316a06b9d964091e9cff1ba1a04f9","02ce969d25b306719a5c87dadcff1484ff699cf9e76c0f97baa0d9dc924c1406","4af83cc3a292f37a6a8f07611b28c6edaa43790514d121ddb9f88fdab3727fac","d6921dfb1603a02f0bc17317883a9105314d1aea7e293bf2d850a6b393dce5c5","08aa39a83d247ef8baff7ea3878b3560bf372082c5cb76f218f2dc95d9096ef2"]
MODEL_PINS=["a1cc4e82d9bc68dc0d0c562b69abdb775409ba60e35465e52ac693dcb3dbef2d","2ae488bf680646d79b6b7f2c381e8ffd24696b9c71b6deacb94e562767d42b77","8073e657edeca7e77a8ff671f9e8d9ea443f1966b4e7cbc0b0c91dd9bb22745b","aef8d2c1883294f215755578ca232ab72e3f115ed28769260532b809121a4714","c6d90bd656c98ce44cbbe83e81e37e5d820026ec4b2a28d60281e29a00fb332e","216bbeb40c6ba98a04aab43cb85196961f988723111749b64922a17637a52e70","5651c3c161be38a8fcbb71cf6e9df5ad25d1877ac549fbec917a9af20cda444c","f2486f8a725416ca0904e564557ae0296a12810272646613d79bad4cdd02df48"]
W_SHA="f025e01eb8509e14f2ea8616ee8ce380481cc4d6693a72eaccde5cdf3aedf4ee"
EXPORT_SHA="34678d381717c75664acd8039169caa19bca7818884bd29a239f41d16f54538b"
SYNC_EXPORT_SHA="55ae77d4eb0a4ff65aadf1a39315b62cd19e04e98b5624f4b1f736359b8dd362"
BAD_EXPORT = "process.stdout.write(jline({block:blockNo,packet:packetNo,ownerSHA:rec.ownerSHA,plans:plans.map(({ordinal,bounds,owners})=>({ordinal,V:bounds.V,owners}))}));process.exit(0);"
GOOD_EXPORT = BAD_EXPORT.replace("process.stdout.write(jline(", "fs.writeFileSync(1,jline(")
CAP=20_000
sys.set_int_max_str_digits(15000)
def ck(ok, why):
    if not ok:
        raise RuntimeError(why)
def ln(a):
    return (json.dumps(a,separators=(",",":"))+"\n").encode()
def sha(b):
    return sha256(b).hexdigest()
def prime(v):
    return v>1 and all(v%d for d in range(2,math.isqrt(v)+1))
def guard(started):
    ck(time.monotonic()-started < 44, "independent arithmetic audit wall cap")
    ck(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 150*1024, "independent audit RSS cap")

class LocalSums:
    def __init__(self):
        self.values={}
    def get(self,v,d):
        # Independent additive updates over explicit divisors, including the tau(d) weight.
        ck(0<=d<CAP, "actual independent exponent bound")
        a=self.values.setdefault(v,[(1,1,1,1)])
        while len(a)<=d:
            j=len(a)
            h,s,_,vpow=a[-1]
            vpow*=v
            a.append((h+(j+1)*vpow,s+vpow,(j+1)*vpow,vpow))
        return a[d][:3]

def preflight(path,b,k):
    ck(1<=b<=8 and 1<=k<=99, "only frozen block 1-8 complement; no pilot/block 9")
    original=(path/f"original-block{b}.ndjson").read_bytes()
    model=(path/f"block{b}-manifest.ndjson").read_bytes()
    ck(sha(original)==OLD_PINS[b-1] and sha(model)==MODEL_PINS[b-1], "immutable original/model bytes")
    ck(sha((path/"worker.js").read_bytes())==W_SHA and sha((path/"owner-export.js").read_bytes())==EXPORT_SHA,
       "frozen original solver and candidate-free export")
    block=json.loads(original)
    m=json.loads(model)
    ck(block["block"]==m["block"]==b and block["selector"]=="negative271" and m["blockSHA"]==OLD_PINS[b-1]
        and m["excluded"]==[] and k<=len(m["packets"]), "manifest scope")
    pin=m["packets"][k-1]
    ck(pin["k"]==k and 0<=pin["lo"]<pin["hi"]<=640 and pin["skip"]==[]
        and 0<pin["counts"]["slots"]<=55000 and pin["counts"]["windows"]<=3000 and pin["supports"]<=80,
        "authorized nonempty bounded packet, ordinal 649 physically absent")
    entries=[dict(ordinal=i,bounds=block["rows"][i-block["item"]["lo"]])
             for i in range(pin["lo"],pin["hi"])]
    ck(len(entries)==pin["supports"] and all(x["bounds"]["V"][:2]==[43,271] and x["bounds"]["V"][2]!=5351 for x in entries)
        and sha(b"".join(map(ln,entries)))==pin["rowsSHA"], "ordered original anchors and omitted pilot")
    return original+model,pin,entries

def audit_exact(exact_raw,owners_raw,b,k,pin,entries):
    started=time.monotonic()
    exact=json.loads(exact_raw);o=json.loads(owners_raw);r=exact["receipt"]
    ck(set(exact)=={"receipt","digest","powerMax"} and 0<=exact["powerMax"]<CAP, "strict actual worker power cap")
    ck(o["block"]==r["block"]==b and o["packet"]==r["packet"]==k
        and r["blockSHA"]==OLD_PINS[b-1] and r["manifestSHA"]==MODEL_PINS[b-1]
        and o["ownerSHA"]==r["ownerSHA"]==pin["ownerSHA"]==sha(b"".join(map(ln,o["plans"])))
        and r["rowsSHA"]==pin["rowsSHA"], "frozen original owner and packet digest")
    ck(sha(ln(r))==exact["digest"] and sha(b"".join(map(ln,r["perSupport"])))==r["perSupportSHA"], "exact signed receipt bytes")
    ck([p["ordinal"] for p in o["plans"]]==[x["ordinal"] for x in entries]
        and len(r["perSupport"])==len(entries), "row union in both paths")
    hs2,ss2,us2=LocalSums().get(2,36)
    total=Counter({k:0 for k in G});rs=[];entered=0;window_count=0
    for index,(plan,entry) in enumerate(zip(o["plans"],entries)):
        guard(started)
        ordinal,V=plan["ordinal"],plan["V"]
        ck(ordinal!=649 and V==entry["bounds"]["V"] and V[:2]==[43,271] and 271<V[2]<=5827
            and all(map(prime,V)) and len(plan["owners"])==entry["bounds"]["windows"], "authorized ordered trial primes and support extent")
        counts={g:0 for g in G}
        stats=dict(counts=counts,entered=0,comparisonOriginal=0,comparisonScaled=0,
                   confirmed=0,largestZ=0,largestTestExponent=0,largestTestPowerBits=0)
        local=LocalSums().get
        ray,window=sha256(),sha256()
        seen=set()
        for ix,owner in enumerate(plan["owners"]):
            i,e,j,u,lo,hi,kidx,v,last,U,oldpower=owner
            ck(sorted([i,j,kidx])==[0,1,2] and u==V[j] and v==V[kidx]
               and 1<=e<CAP and 1<=lo<hi<CAP and 1<=last<U<CAP and U<=entry["bounds"]["zMax"]
               and oldpower<=entry["bounds"]["powerBits"], "strict owner arithmetic guards")
            h1,s1,u1=local(V[i],e)
            g={x:0 for x in G}
            for f in range(lo,hi):
                key=(i,e,j,f)
                ck(key not in seen, "nonoverlapping anchor cover")
                seen.add(key)
                h2,s2,u2=local(u,f)
                P,Q,W=hs2*h1*h2,ss2*s1*s2,2*us2*u1*u2
                w=v-1; Z=w*Q-P; theta=w*W-v*P
                zbits=abs(Z).bit_length()
                ck(zbits<=U and (Z or theta), "nonzero bounded signed coefficients")
                stats["largestZ"]=max(stats["largestZ"],zbits)
                B=0; direct=""; scaled=""
                if not Z or not theta:
                    gate="oneZero"
                elif (Z>0)!=(theta>0):
                    gate="oppositeSign"
                else:
                    B,rem=divmod(v*abs(Z),w*abs(theta))
                    d=B-1
                    if B<2:
                        gate="shiftTooSmall"
                    elif d<last:
                        gate="outsideOwner"
                    elif d>=zbits:
                        gate="valuationBit"
                    elif (v.bit_length()-1)*d>=zbits:
                        gate="valuationSlope"
                    elif Z%v:
                        gate="notDivisiblePrime"
                    else:
                        ck(0<d<=pin["maxRetainedD"] and d+1<CAP, "strict independent last exponent")
                        # Repeated exact prime division independently agrees with the large power modulus.
                        quotient=abs(Z)
                        ndiv=0
                        for _ in range(d):
                            candidate,remainder=divmod(quotient,v)
                            if remainder:
                                break
                            quotient=candidate
                            ndiv+=1
                        Y=v**d
                        ck(Y.bit_length()<=min(oldpower,pin["maxRetainedPowerBits"])
                           and ((ndiv==d)==(Z%Y==0)), "independent valuation and last power bound")
                        stats["largestTestExponent"]=max(stats["largestTestExponent"],d)
                        stats["largestTestPowerBits"]=max(stats["largestTestPowerBits"],Y.bit_length())
                        if ndiv<d:
                            gate="notDivisible"
                        else:
                            H,S,Uv=local(v,d)
                            di=P*H+Q*S-W*Uv
                            sc=(v*Y-1)*Z-w*B*Y*theta
                            row=[ordinal,V,ix,i,e,j,u,f,v,d,str(di),str(sc)]
                            ck(w*w*di==sc and di!=0, "unresolved or exact witness: "+repr(row))
                            direct,scaled=str(di),str(sc)
                            rs.append(row)
                            stats["comparisonOriginal"]+=1;stats["comparisonScaled"]+=1
                            gate="different"
                stats["entered"]+=1; counts[gate]+=1;g[gate]+=1
                ray.update((",".join(map(str,[ix,i,e,j,u,f,v,Z,theta,B,gate,direct,scaled]))+"\n").encode())
            window.update(ln(dict(owner=owner,gates=g)))
            window_count+=1
            guard(started)
        expected=r["perSupport"][index]
        ck(stats["entered"]==entry["bounds"]["slots"] and expected==dict(ordinal=ordinal,V=V,raySHA=ray.hexdigest(),
           windowGateSHA=window.hexdigest(),stats=stats), "independent signed ray/window gate disagreement")
        total.update(counts);entered+=stats["entered"]
    ck(entered==r["entered"]==pin["counts"]["slots"] and window_count==pin["counts"]["windows"] and dict(total)==r["receiptGates"],
       "all packet slots/window receipts")
    ck(rs==r["residualRows"] and len(rs)==r["comparisons"], "exact signed residual list disagreement")
    return dict(block=b,packet=k,rowsSHA=pin["rowsSHA"],ownerSHA=pin["ownerSHA"],
        slots=entered,windows=window_count,supports=len(entries),gates=dict(total),signedRows=len(rs),
        residualRows=rs,exactReceiptSHA=exact["digest"],perSupportSHA=r["perSupportSHA"],powerMax=exact["powerMax"])

def main():
    ck(len(sys.argv)==5 and sys.argv[1] in ("preflight","run","resume"), "use preflight/run/resume ROOT_DIR BLOCK PACKET")
    mode=sys.argv[1];path=Path(sys.argv[2]);b=int(sys.argv[3]);k=int(sys.argv[4])
    out=dict(block=b,packet=k,ok=False)
    try:
        stream,pin,entries=preflight(path,b,k)
        if mode=="preflight":
            out.update(ok=True,terminalTests=0,ownerSHA=pin["ownerSHA"],slots=pin["counts"]["slots"])
        else:
            if mode=="resume":
                saved=json.load(sys.stdin)
                ck((saved["block"],saved["packet"])==(b,k) and saved["exactExit"]==0, "candidate-free resume scope and preserved exit")
                raw=gzip.decompress(base64.b64decode(saved["stdoutGzip"],validate=True))
                ck(sha(raw)==saved["stdoutSHA"] and len(raw)==saved["stdoutBytes"], "preserved primary raw bytes")
                exact=subprocess.CompletedProcess(["resume"],0,raw,saved["stderr"].encode())
            else:
                exact=subprocess.run(["timeout","-k","1","45","node","--max-old-space-size=64",str(path/"worker.js"),"exact",str(b),str(k)],
                    input=stream,capture_output=True,timeout=47,check=False)
            # Preserve literal original stdout and stderr, including if the independent audit fails.
            out.update(exactExit=exact.returncode,stdoutSHA=sha(exact.stdout),stdoutBytes=len(exact.stdout),
                stdoutGzip=base64.b64encode(gzip.compress(exact.stdout,mtime=0)).decode(),stderr=exact.stderr.decode())
            ck(exact.returncode==0 and len(exact.stdout)<250000, "original exact solver failed or receipt cap")
            telem=json.loads(exact.stderr)
            ck(telem["mode"]=="exact" and (telem["block"],telem["packet"])==(b,k)
               and 0<=telem["elapsedMs"]<44000 and 0<=telem["rssKiB"]<=153600, "original exact telemetry gates")
            historical=(path/"owner-export.js").read_bytes()
            pred=BAD_EXPORT.encode()
            ck(sha(historical)==EXPORT_SHA and historical.count(pred)==1, "only authenticated exporter line may change")
            sync=historical.replace(pred,GOOD_EXPORT.encode())
            ck(sha(sync)==SYNC_EXPORT_SHA,"frozen exporter transport-only change")
            export=subprocess.run(["timeout","-k","1","45","node","--max-old-space-size=64","-e",
                "process.argv.splice(1,0,'owner-export-sync.js');\\n".replace("\\n","\n")+sync.decode(),"--","exact",str(b),str(k)],
                input=stream,capture_output=True,timeout=47,check=False)
            ck(export.returncode==0 and not export.stderr and len(export.stdout)<2000000, "candidate-free export failure")
            audit=audit_exact(exact.stdout,export.stdout,b,k,pin,entries)
            out.update(ok=True,summary=audit,ownerExportSHA=sha(export.stdout),telemetry=telem)
    except Exception:
        out["error"]=traceback.format_exc()
    sys.stdout.buffer.write(ln(out))
    return 0 if out["ok"] else 1

if __name__=="__main__":
    sys.exit(main())
