#!/usr/bin/env python3
"""Independent explicit divisor-sum audit for the q263 block21/1 pilot only."""
from hashlib import sha256
import json
import math
import resource
import sys
import time

PIN={"block":21,"packet":1,"lo":1600,"hi":1680,"omit":1611,"nOrig":23167,"shaOrig":"8ea4f9fca351150a65575a710af38f4374387d871039993393c86e5756f7bfc9","rowOrig":"8a2e25efd7ab91b3900ba563fbd265703f395cb39bb9b5d41ad891845ada0f98","nModel":1054,"shaModel":"e623b291e82f4b30bce1e58b99dc45ea09eafb56dcb1063c1aefd5dfa9c6433f","nOwners":7156,"shaOwners":"469f479e39200dca264162eba90905873c029e0d89b1c46a527a803611cfe82f","supports":79,"windows":28,"slots":259,"emptySupports":68,"secondCap":362,"actualPowerCap":844}
PRE_DIGEST="ec8c2e39e1d6333f605fb344615a36c8b29177e7c02edc82b2f7cf0f091ca5f4"
GATES=("oneZero","oppositeSign","shiftTooSmall","outsideOwner","valuationBit","valuationSlope",
       "notDivisiblePrime","notDivisible","different")
T0=time.monotonic()
CAP=20000
sys.set_int_max_str_digits(15000)
def ck(ok,why):
    if not ok:
        raise RuntimeError(why)
def guard():
    ck(time.monotonic()-T0<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=153600,"strict Python time/RSS guard")
def line(x):
    return (json.dumps(x,separators=(",",":"))+"\n").encode()
def sha(x):
    return sha256(x).hexdigest()
def rowsha(xs):
    return sha(b"".join(map(line,xs)))
def prime(v):
    return v>1 and all(v%d for d in range(2,math.isqrt(v)+1))
def zeros():
    return dict.fromkeys(GATES,0)

class Local:
    def __init__(self):
        self.cache={}
    def at(self,v,e):
        # Independent direct accumulation of weighted and unweighted divisor powers.
        ck(0<=e<CAP and e+1<=PIN["actualPowerCap"] and v>=2,"strict bound before independent divisor sums")
        a=self.cache.setdefault(v,[(1,1,1,1)])
        while len(a)<=e:
            j=len(a)
            h,s,_,u=a[-1]
            u*=v
            a.append((h+(j+1)*u,s+u,(j+1)*u,u))
        return a[e]

def plan_only(ls,block,packet):
    a,b,c,child=ls
    lo,hi=PIN["lo"],PIN["hi"]
    old_bytes,old_sha,row_sha=PIN["nOrig"],PIN["shaOrig"],PIN["rowOrig"]
    model_bytes,model_sha,owner_bytes,owner_sha=PIN["nModel"],PIN["shaModel"],PIN["nOwners"],PIN["shaOwners"]
    ck(len(a)==old_bytes and sha(a)==old_sha and len(b)==model_bytes and sha(b)==model_sha
       and len(c)==owner_bytes and sha(c)==owner_sha,"whole immutable original/model/owner bytes")
    old,model,exp,out=map(json.loads,ls)
    p=model["packets"][packet-1]
    ck(old["block"]==model["block"]==exp["block"]==block==PIN["block"] and old["selector"]=="negative263" and
       old["item"]["lo"]==lo and old["item"]["hi"]==hi and old["item"]["rowDigest"]==rowsha(old["rows"])==row_sha
       and model["blockSHA"]==old_sha and len(model["packets"])==1 and p["k"]==exp["packet"]==packet==PIN["packet"] and
       p["lo"]==lo and p["hi"]==hi and p["skip"]==[PIN["omit"]],"only original block21 packet1 and precise omission")
    entries=[]
    for i in range(p["lo"],p["hi"]):
        bounds=old["rows"][i-lo]
        if i==PIN["omit"]:
            ck(bounds["V"]==[43,263,14173] and bounds["windows"]==bounds["slots"]==1 and bounds["first"]==bounds["highFloors"]==61,
               "physical old isolated omission before independent arithmetic")
            continue
        ck(bounds["V"][:2]==[43,263] and 263<bounds["V"][2]<=16964 and bounds["V"][2]!=14173,"retained q263 exact coordinate only")
        entries.append(dict(ordinal=i,bounds=bounds))
    ck(rowsha(entries)==exp["rowsSHA"]==p["rowsSHA"] and len(entries)==p["supports"]==PIN["supports"] and
       p["counts"]["slots"]==PIN["slots"] and p["counts"]["windows"]==PIN["windows"]
       and not exp["analyticOnly"] and len(exp["plans"])==len(entries),"bounded complete authenticated packet")
    plans=exp["plans"]
    ck(rowsha(dict(ordinal=x["ordinal"],V=x["V"],owners=x["owners"]) for x in plans)==exp["ownerSHA"]==p["ownerSHA"]
       and rowsha(dict(ordinal=x["ordinal"],V=x["V"],forecasts=x["forecasts"]) for x in plans)
       ==exp["signedForecastSHA"]==p["signedForecastSHA"],"unmodified owner and signed forecasts")
    total_slots=total_windows=empty=0;maxima=[0]*5; arith=[]; contexts=[]
    dy=Local().at(2,36)
    for entry,pp in zip(entries,plans):
        guard()
        ordinal,base=entry["ordinal"],entry["bounds"]
        V,owners,forecasts=pp["V"],pp["owners"],pp["forecasts"]
        ck(pp["ordinal"]==ordinal and V==base["V"] and all(map(prime,V)) and 263<V[2]<=16964
           and len(owners)==len(forecasts)==base["windows"],"ordered independently trial-prime owned coordinates")
        loc=Local(); intervals={}; row_max=[0]*5; n=0;ctx=[]
        for owner,forecast in zip(owners,forecasts):
            guard()
            i,e,j,u,l,h,k,v,last,U,oldPow=owner
            ck(sorted([i,j,k])==[0,1,2] and u==V[j] and v==V[k] and 1<=e<CAP and 1<=l<h<=PIN["secondCap"] and 1<=last<U<=base["zMax"],
               "authentic owner integer coordinates")
            h1,s1,u1,_=loc.at(V[i],e);w=v-1
            H,S,W=dy[0]*h1,dy[1]*s1,2*dy[2]*u1
            F=h-1
            z=(2*max(w*S,H*h)).bit_length()+F*u.bit_length()
            th=(max(W*w,2*v*H)*h).bit_length()+F*u.bit_length()
            d=(z-1)//(v.bit_length()-1); y=d*v.bit_length(); ly=(d+1)*v.bit_length()
            res=1+max(ly+z,(w*(d+1)).bit_length()+y+th)
            ck(z==U and oldPow==(z-1)*v.bit_length() and d+1<CAP and d+1<=PIN["actualPowerCap"] and [d,y,ly,th,res]==forecast,
               "independent fixed-first-axis signed forecast and strict last bound")
            row_max=list(map(max,zip(row_max,forecast)));maxima=list(map(max,zip(maxima,forecast)))
            intervals.setdefault((i,e,j),[]).append((l,h))
            n+=h-l;ctx.append((H,S,W,z,th,d,y,ly,res))
        ck(all(a0[1]<=b0[0] for seq in intervals.values() for a0,b0 in zip(sorted(seq),sorted(seq)[1:]))
           and n==base["slots"],"half-open independent interval count")
        r=dict(ordinal=ordinal,V=V,windows=len(owners),slots=n,forecastMax=row_max)
        arith.append(r);contexts.append((r,owners,ctx))
        total_slots+=n;total_windows+=len(owners);empty+=int(n==0)
    ck(total_slots==p["counts"]["slots"] and total_windows==p["counts"]["windows"] and empty==p["zeroSlots"]==PIN["emptySupports"]
       and maxima==[p[k] for k in ("maxRetainedD","maxRetainedPowerBits","maxLocalLastPowerBits","maxThetaBits","maxScaledResidualBits")],
       "full candidate-free coverage and signed envelope")
    base_model=dict(block=block,packet=packet,lo=p["lo"],hi=p["hi"],skip=p["skip"],supports=p["supports"],emptySupports=empty,
      windows=total_windows,slots=total_slots,originalSHA=old_sha,modelSHA=model_sha,ownersRawSHA=owner_sha,rowsSHA=p["rowsSHA"],
      ownerSHA=p["ownerSHA"],signedForecastSHA=p["signedForecastSHA"],forecastMax=maxima,arithmeticSHA=rowsha(arith))
    ck(sha(line(out["receipt"]))==out["digest"] and all(out["receipt"][k]==v for k,v in base_model.items()),
       "exact immutable identity of signed/preflight receipt")
    return base_model,arith,contexts,out

def audit_support(V,ordinal,owners,ctx):
    loc=Local();counts=zeros()
    stat=dict(counts=counts,entered=0,comparisonOriginal=0,comparisonScaled=0,confirmed=0,largestZ=0,largestTheta=0,
              largestTestExponent=0,largestTestPowerBits=0,largestLocalLastPowerBits=0,largestScaledResidual=0)
    rays,windows=sha256(),sha256()
    residuals=[]
    for ix,(owner,c) in enumerate(zip(owners,ctx)):
        i,e,j,u,lo,hi,k,v,last,U,oldPow=owner
        H,S,W,z,th,capD,capY,capLY,capR=c
        wg=zeros();w=v-1
        for f in range(lo,hi):
            guard()
            h2,s2,U2,_=loc.at(u,f)
            P,Q,WW=H*h2,S*s2,W*U2
            Z,Theta=w*Q-P,w*WW-v*P
            zb,thb=abs(Z).bit_length(),abs(Theta).bit_length()
            ck((Z or Theta) and zb<=z and thb<=th,"exact independent signed coefficient size")
            stat["largestZ"]=max(stat["largestZ"],zb);stat["largestTheta"]=max(stat["largestTheta"],thb)
            B=0;direct=scaled=""
            if not Z or not Theta:
                gate="oneZero"
            elif (Z>0)!=(Theta>0):
                gate="oppositeSign"
            else:
                B,_=divmod(v*abs(Z),w*abs(Theta));d=B-1
                if B<2:
                    gate="shiftTooSmall"
                elif d<last:
                    gate="outsideOwner"
                elif d>=zb:
                    gate="valuationBit"
                elif (v.bit_length()-1)*d>=zb:
                    gate="valuationSlope"
                elif Z%v:
                    gate="notDivisiblePrime"
                else:
                    ck(0<d<=capD and d+1<CAP and d+1<=PIN["actualPowerCap"],"bounded independent last exponent")
                    q=abs(Z);valuation=0
                    while valuation<d:
                        n0,rem=divmod(q,v)
                        if rem:
                            break
                        q=n0;valuation+=1
                    # v^d for the receipt's physical size; divisibility classification uses explicit repeated division.
                    h3,s3,U3,Y=loc.at(v,d)
                    yb=Y.bit_length()
                    ck(yb<=capY and ((valuation==d)==(Z%Y==0)),"last-power bit size and independent exact valuation")
                    stat["largestTestExponent"]=max(stat["largestTestExponent"],d)
                    stat["largestTestPowerBits"]=max(stat["largestTestPowerBits"],yb)
                    if valuation<d:
                        gate="notDivisible"
                    else:
                        lb=(v*Y).bit_length()
                        ck(lb<=capLY,"inclusive independent local last power size")
                        stat["largestLocalLastPowerBits"]=max(stat["largestLocalLastPowerBits"],lb)
                        R=P*h3+Q*s3-WW*U3
                        S0=(v*Y-1)*Z-w*B*Y*Theta
                        r0=[ordinal,V,ix,i,e,j,u,f,v,d,str(R),str(S0)]
                        ck(w*w*R==S0 and abs(S0).bit_length()<=capR and R!=0,
                           "dual signed residual disagreement or exact equality: "+repr(r0))
                        direct,scaled=str(R),str(S0)
                        residuals.append(r0)
                        stat["comparisonOriginal"]+=1;stat["comparisonScaled"]+=1
                        stat["largestScaledResidual"]=max(stat["largestScaledResidual"],abs(S0).bit_length())
                        gate="different"
            stat["entered"]+=1;counts[gate]+=1;wg[gate]+=1
            rays.update((",".join(map(str,[ix,i,e,j,u,f,v,Z,Theta,B,gate,direct,scaled]))+"\n").encode())
        ck(sum(wg.values())==hi-lo,"all owner slots exact")
        windows.update(line(dict(owner=owner,gates=wg)))
    ck(stat["entered"]==sum(counts.values()),"independent support slot gate accounting")
    return stat,rays.hexdigest(),windows.hexdigest(),residuals


def main():
    ck(len(sys.argv)==2 and sys.argv[1] in ("preflight","audit"),"only isolated q263 block21 packet1 with preflight/audit")
    mode=sys.argv[1];block=PIN["block"];packet=PIN["packet"]
    raw=sys.stdin.buffer.read(250001)
    ls=raw.splitlines(keepends=True)
    ck(len(raw)<=250000 and len(ls)==4,"bounded three frozen inputs and one primary receipt")
    model,arith,contexts,out=plan_only(ls,block,packet)
    r=out["receipt"]
    if mode=="preflight":
        ck(out["mode"]=="preflight" and out["digest"]==PRE_DIGEST and out["powerMax"]<=PIN["actualPowerCap"] and r==dict(model,terminalTests=0,arithmetic=arith),
           "only candidate-free verified primary receipt")
        result=dict(block=block,packet=packet,supports=model["supports"],windows=model["windows"],slots=model["slots"],
                    ownerSHA=model["ownerSHA"],forecastsSHA=model["signedForecastSHA"],arithmeticSHA=model["arithmeticSHA"],
                    primaryReceiptSHA=out["digest"],terminalTests=0)
    else:
        ck(out["mode"]=="exact" and 0<out["powerMax"]<=PIN["actualPowerCap"],"complete bounded primary exact receipt")
        per_support=[];residual_rows=[];totals=zeros();entered=0
        for a0,owners,ctx in contexts:
            stat,ray,win,rs=audit_support(a0["V"],a0["ordinal"],owners,ctx)
            ck(stat["entered"]==a0["slots"],"independent complete original support")
            per_support.append(dict(a0,stat=stat,raySHA=ray,windowGateSHA=win));residual_rows.extend(rs)
            for key in GATES:
                totals[key]+=stat["counts"][key]
            entered+=stat["entered"]
        ck(entered==model["slots"] and entered==sum(totals.values()) and totals["different"]==len(residual_rows)
           and r==dict(model,entered=entered,gates=totals,signedRows=len(residual_rows),residualRows=residual_rows,
                       perSupportSHA=rowsha(per_support),perSupport=per_support),"full independent signed rays, windows and residuals")
        result=dict(block=block,packet=packet,supports=model["supports"],windows=model["windows"],slots=entered,gates=totals,
                    signedRows=len(residual_rows),residualSHA=rowsha(residual_rows),perSupportSHA=rowsha(per_support),
                    exactReceiptSHA=out["digest"],ownerSHA=model["ownerSHA"])
    guard();sys.stdout.buffer.write(line(result))
if __name__=="__main__":
    try:
        main()
    except Exception as e:
        sys.stderr.buffer.write(line(dict(kind="auditStopped",argv=sys.argv[1:],message=str(e))))
        sys.exit(1)
