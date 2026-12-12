#!/usr/bin/env python3
"""Independent explicit-divisor-sum audit of only p43/q269 block6/packet13."""
from hashlib import sha256
import json
import math
import resource
import sys
import time

PIN={"block":6,"packet":13,"ordinal":479,"V":[43,269,3877],"originalSHA":"f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","originalBytes":23974,"originalRowsSHA":"9b1c85f4909040cbf4df2ad587bec607025a846ea89dbc01e12a7dbd224a4bdc","modelSHA":"cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744","modelBytes":8700,"ownersBytes":8320,"ownersRawSHA":"5c44373f29b7cf88c5fe900134a0da97a7cd5eb12ea4c5564ce338cec78874b9","packetRecord":{"k":13,"lo":479,"hi":480,"skip":[],"supports":1,"first":[43,269,3877],"last":[43,269,3877],"counts":{"first":94,"honly":0,"highFloors":0,"retiredWindows":3,"retiredSlots":268,"windows":122,"slots":9004},"zeroSlots":0,"maxZ":5152,"maxPower":61812,"maxAxisFloor":209,"maxRetainedD":489,"maxRetainedPowerBits":5616,"maxLocalLastPowerBits":5628,"maxThetaBits":5164,"maxScaledResidualBits":10802,"rowsSHA":"061adbff6622dfb7553038149361bd08caca7fe775b2de0856c40ca2d86d4bc4","ownerSHA":"6df41234970d555bf036d9ab54ed0e4fdd71dfb5332c8f7637af76b90b6c3483","signedForecastSHA":"fe6823660fb41b31a04c68de4240e2cbbdba93386fac7a2d44bcaab317b37ea0"}}
PREFLIGHT_SHA="c365a5a0d5eb3738986e2beb0ce0a87669ecfceff9da2e100e9fc81e68bd9233"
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
        # Explicitly add each weighted and unweighted local divisor from powers 0 through e.
        ck(0<=e<CAP and v>=2,"strict bound before independent divisor sums")
        a=self.cache.setdefault(v,[(1,1,1,1)])
        while len(a)<=e:
            j=len(a)
            h,s,_,u=a[-1]
            u*=v
            a.append((h+(j+1)*u,s+u,(j+1)*u,u))
        return a[e]

def plan_only(ls,loc):
    a,b,c,child=ls
    ck(len(a)==PIN["originalBytes"] and sha(a)==PIN["originalSHA"] and len(b)==PIN["modelBytes"] and sha(b)==PIN["modelSHA"]
       and len(c)==PIN["ownersBytes"] and sha(c)==PIN["ownersRawSHA"],"immutable complete original/model/owner bytes")
    old,model,exp,out=map(json.loads,ls)
    p=model["packets"][12];r=out["receipt"]
    base=old["rows"][479-old["item"]["lo"]]
    ck(old["block"]==model["block"]==exp["block"]==r["block"]==6 and exp["packet"]==r["packet"]==13
       and old["selector"]=="negative269" and old["item"]["lo"]==400 and old["item"]["hi"]==480
       and rowsha(old["rows"])==old["item"]["rowDigest"]==PIN["originalRowsSHA"]
       and model["blockSHA"]==PIN["originalSHA"] and model["excluded"]==[] and p==PIN["packetRecord"],
       "exact block6 packet13 origin")
    ck(base["V"]==PIN["V"] and p["lo"]==r["ordinal"]==479 and p["hi"]==480 and p["skip"]==[]
       and base["windows"]==p["counts"]["windows"]==r["windows"]==122 and base["slots"]==p["counts"]["slots"]==r["slots"]==9004
       and p["rowsSHA"]==exp["rowsSHA"]==r["rowsSHA"]==rowsha([dict(ordinal=479,bounds=base)]),
       "one original row and authentic interval scope")
    V=PIN["V"]
    ck(r["V"]==V and all(map(prime,V)) and 43==V[0]<269==V[1]<3877==V[2] and not exp["analyticOnly"] and len(exp["plans"])==1,
       "trial-prime coordinate and isolated scope")
    ck(r["originalSHA"]==PIN["originalSHA"] and r["modelSHA"]==PIN["modelSHA"] and r["ownersRawSHA"]==PIN["ownersRawSHA"]
       and sha(line(r))==out["digest"],"signed receipt content hash")
    pp=exp["plans"][0]
    owners,forecasts=pp["owners"],pp["forecasts"]
    ck(pp["ordinal"]==479 and pp["V"]==V and len(owners)==len(forecasts)==122
       and rowsha([dict(ordinal=479,V=V,owners=owners)])==exp["ownerSHA"]==r["ownerSHA"]==p["ownerSHA"]
       and rowsha([dict(ordinal=479,V=V,forecasts=forecasts)])==exp["signedForecastSHA"]==r["signedForecastSHA"]==p["signedForecastSHA"],
       "independent authenticated whole owner and forecast hashes")
    maxima=[0]*5; intervals={};total=0;ctx=[]
    dh,ds,du,_=loc.at(2,36)
    for owner,forecast in zip(owners,forecasts):
        guard()
        i,e,j,u,lo,hi,k,v,last,U,oldPow=owner
        ck(sorted([i,j,k])==[0,1,2] and u==V[j] and v==V[k] and 1<=e<CAP and 1<=lo<hi<CAP
           and 1<=last<U<=p["maxZ"],"ordered owner arithmetic caps")
        h1,s1,u1,_=loc.at(V[i],e)
        H,S,W=dh*h1,ds*s1,2*du*u1
        w=v-1; F=hi-1
        z=(2*max(w*S,H*hi)).bit_length()+F*u.bit_length()
        th=(max(W*w,2*v*H)*hi).bit_length()+F*u.bit_length()
        d=(z-1)//(v.bit_length()-1);y=d*v.bit_length();ly=(d+1)*v.bit_length()
        rs=1+max(ly+z,(w*(d+1)).bit_length()+y+th)
        ck(z==U and oldPow==(z-1)*v.bit_length() and d+1<CAP and forecast==[d,y,ly,th,rs],"independent exact signed forecast for each owner")
        maxima=list(map(max,zip(maxima,forecast)))
        intervals.setdefault((i,e,j),[]).append((lo,hi))
        total+=hi-lo
        ctx.append((H,S,W,z,th,d,y,ly,rs))
    ck(all(a[1]<=b[0] for seq in intervals.values() for a,b in zip(sorted(seq),sorted(seq)[1:]))
       and total==9004 and maxima==r["forecastMax"]==[489,5616,5628,5164,10802],"full candidate-free ownership and forecast totals")
    return out,owners,ctx

def audit_exact(out,owners,ctx,loc):
    r=out["receipt"];counts=zeros()
    stat=dict(counts=counts,entered=0,comparisonOriginal=0,comparisonScaled=0,confirmed=0,largestZ=0,largestTheta=0,
              largestTestExponent=0,largestTestPowerBits=0,largestLocalLastPowerBits=0,largestScaledResidual=0)
    rays,windows=sha256(),sha256()
    residuals=[]
    V=PIN["V"]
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
                    ck(0<d<=capD and d+1<CAP,"bounded independent last exponent")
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
                        r0=[479,V,ix,i,e,j,u,f,v,d,str(R),str(S0)]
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
    ck(stat["entered"]==sum(counts.values())==9004 and r["stat"]==stat and r["raySHA"]==rays.hexdigest()
       and r["windowGateSHA"]==windows.hexdigest() and r["residualRows"]==residuals,"independent signed ray/window/residual agreement")
    return dict(block=6,packet=13,ordinal=479,slots=stat["entered"],wins=122,gates=counts,signedRows=len(residuals),
                raySHA=r["raySHA"],windowGateSHA=r["windowGateSHA"],exactReceiptSHA=out["digest"])

def main():
    ck(len(sys.argv)==2 and sys.argv[1] in ("preflight","audit"),"only preflight/audit for frozen isolated pilot")
    raw=sys.stdin.buffer.read(250001)
    ls=raw.splitlines(keepends=True)
    ck(len(raw)<=250000 and len(ls)==4,"bounded exact raw input and receipt")
    loc=Local()
    out,owners,ctx=plan_only(ls,loc)
    if sys.argv[1]=="preflight":
        ck(out["mode"]=="preflight" and out["receipt"]["terminalTests"]==0 and out["digest"]==PREFLIGHT_SHA
           and 0<=out["powerMax"]<=788,"only the staged worker's candidate-free receipt")
        result=dict(block=6,packet=13,ordinal=479,slots=9004,windows=122,terminalTests=0,preflightSHA=out["digest"])
    else:
        ck(out["mode"]=="exact" and 0<out["powerMax"]<=788,"only a complete exact receipt and guarded model exponents")
        result=audit_exact(out,owners,ctx,loc)
    guard()
    sys.stdout.buffer.write(line(result))

if __name__=="__main__":
    main()
