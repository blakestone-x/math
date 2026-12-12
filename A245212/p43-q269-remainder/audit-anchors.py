#!/usr/bin/env python3
"""q269 independent original anchors, packet coverage, and optional synchronous forecast audit."""
from functools import lru_cache
import hashlib
import json
import math
import resource
import sys
import time

G,T,J,A=36*(1<<37)+1,1<<37,(1<<37)-1,37
OLD_SHA="e77fa8c6644367b824689d50625711d38b0ab40619aa18184cf511ed982472af"
UNION_SHA="fd9faa72085c83dad39bc1a6abfd6d73759e08f05bac7ccc4a5cb45e9742ba72"
MODELS=["617c5affbc421306c68e732dabe2b6b02d8dc6dcb5f94d1fe2c4b072d567a1e8","06a729fd80fe5a88ed8d562281ca4b8283327ce070556f57ae2c328c5e4b0762","0336a3f674579a046ce7cc1e40020ad39ec31269ed74d74454aaee3450510442","1c56a4fdcf62bd825c6bbaf8fd128a89d8f12785e4d66d4bb195a1192315b35b","f5d707d4ba7e8cb681f9c9955698d130ccdfe4ae078fd3ea8e28ac30cd514d33","cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744","0b813b59629d30396d04f98a41e6552eb42762aec503813935c969c7548293c9","81577ce973a894f6745c7fde1b19ea0850ba64c2679dabfafcf763ed4b8b7616","67d2b094f964389837fac747822786dd112f70d964734199517f4484f3352f61","cd23e105c4fe54a5c57f24df80846939ad4da5670fd7c523fd563066b3dd382a","f56e26d2b82561539ea4cc13f4c67a39acd5a92407c50702cf0c625d1c9697ad"]
BLOCKS=[[0,80,22704,"0acef919ec3346091fd6829d08f87aaaf336450df191b4c63a38b1be327da5af","42aed2c533672aa0839e5c47a7ba1bdc345d14d5a1e64d64fc19aca9199329ff",[1675,60,2808,19518]],[80,160,23000,"d9be8715eccb1a3e69a8444d3ae718202840ed3fac95b9e080c0408cd2d27521","ed6fe3f24e5cff173decf4f63f0b63157a57273796603161d984f9bbc9ab13d5",[3272,59,5348,61328]],[160,240,23455,"c4606ca00d3dfb9a357262335f6c988154fd8d1cd8976db973d012b928397b50","232fe525f1fba53c2d0b6ab923cc99eb7f89788d5078a2accba2d1c02bdc7fc7",[5153,111,8146,138905]],[240,320,23783,"b783e5801606900d93bd24e0f0f03c72f7f47639befe62e8c559201ff39d1b0d","5949491f1397755037a89b351ae96af8273c1abe68747a9b0297c579f056e67a",[7536,79,11883,279875]],[320,400,23956,"4b37c369a9562e8266d7e80a9e31c318e64a3ee82d92fdb3d6af4262446542d4","3c155ab0b978897c6fa2928f1f7dbe11b0cdae74ed61200c32c6578d3662e130",[8548,0,11823,406681]],[400,480,23974,"f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","9b1c85f4909040cbf4df2ad587bec607025a846ea89dbc01e12a7dbd224a4bdc",[7950,0,11422,624693]],[480,560,23904,"0facfa00cc6b9f75a72dd65c49b687332711c603c99821c82e11a348f183785e","cbd908aea36fd3ca9bd50d6c3462fe416023bd0c41eda343ae1c11590c85ec23",[6895,0,7506,745742]],[560,640,23770,"faca9cb7739e96c9d548a2f65434506eead89ef076c7973dada9ed0692fa5eea","6766ddb7007eb4ec14e99b55d2bdf3d1836dde92040590895330ba4d2a54645a",[5269,0,4207,544603]],[640,720,23690,"1439b4ad73486247e552dd68b563057c8a43e219f2fd0fbff89739512c803ff2","f7b044f50acd1aa7492fa0a34a6bdab6428330daaad23911d2e12dda653037f4",[4817,0,3191,340042]],[720,800,23534,"cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf","10ef8d942231b6ec5d17a37fd9d026d98cdebe5d998d36738e32b4d36d5595af",[4296,0,768,44062]],[800,833,9634,"af0c15ea37dd1a51e52507930ec5ee2358a687b49bf0068621fc8b6a75147255","dc639c26ba2d3817a75b1a6ae4173582b4a74f194067bcea07f28db83d714928",[613,0,0,0]]]
FIELDS=("first","honly","highFloors","retiredWindows","retiredSlots","windows","slots")
PILOT=766
START=time.monotonic()

def check(ok,why):
    if not ok:
        raise RuntimeError(why)

def guard():
    check(time.monotonic()-START<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=153600,"time/RSS guard")

def line(obj):
    return (json.dumps(obj,separators=(",",":"))+"\n").encode()

def sha(data):
    return hashlib.sha256(data).hexdigest()

def sha_rows(rows):
    return sha(b"".join(map(line,rows)))

def trial_prime(r):
    return r>=2 and all(r%j for j in range(2,math.isqrt(r)+1))

P,Q=43,269
HP=G*P*Q
NORM=A*T*(P-1)*(Q-1)
R=(NORM-1)//(NORM-HP)
check(HP<NORM and HP*Q>NORM*(Q-1) and R==6941,"independent strict mixed envelope")
PRIMES=[[P,Q,r] for r in range(Q+1,R+1) if trial_prime(r) and HP*r>NORM*(r-1)]
check(len(PRIMES)==833 and PRIMES[PILOT]==[43,269,6329],"independent trial-prime ordered census and omitted coordinate")

def audit_coverage(models_raw):
    check(len(models_raw)==11 and sha(b"".join(models_raw))==UNION_SHA,"whole candidate-free model manifest")
    total=dict.fromkeys(FIELDS,0);visit=[];packets=nonempty=analytic=0;maxima=[0,0,0,0,0,0,0,0,0]
    for b,raw in enumerate(models_raw,1):
        guard()
        lo,hi,nb,ash,rsh,original_counts=BLOCKS[b-1]
        m=json.loads(raw)
        check(sha(raw)==MODELS[b-1] and m["block"]==b and m["blockSHA"]==ash and [lo,hi]==[m["lo"],m["hi"]]
              and m["excluded"]==([PILOT] if b==10 else []),"block model anchor")
        cur=lo;partial=dict.fromkeys(FIELDS,0);zero=0
        for k,p in enumerate(m["packets"],1):
            check(p["k"]==k and p["lo"]==cur and cur<p["hi"]<=hi and
                  p["skip"]==([PILOT] if cur<=PILOT<p["hi"] else []),"unique contiguous packet coverage")
            curr=[i for i in range(cur,p["hi"]) if i!=PILOT]
            counts=p["counts"]
            check(curr and p["supports"]==len(curr)<=80 and 0<=counts["windows"]<=3000 and 0<=counts["slots"]<=55000
                  and (counts["slots"]==0)==(counts["windows"]==0),"packet caps and analytic-only classification")
            check(p["first"]==PRIMES[curr[0]] and p["last"]==PRIMES[curr[-1]],"ordered packet endpoints")
            visit.extend(curr);cur=p["hi"]
            for field in FIELDS:
                partial[field]+=counts[field]
            zero+=p["zeroSlots"];packets+=1;nonempty+=int(counts["slots"]>0)
            caps=[p["supports"],counts["windows"],counts["slots"],p["maxZ"],p["maxThetaBits"],
                  p["maxScaledResidualBits"],p["maxRetainedD"],p["maxRetainedPowerBits"],p["maxLocalLastPowerBits"]]
            maxima=list(map(max,zip(maxima,caps)))
        ex=list(original_counts)
        if b==10:
            ex[0]-=54;ex[2]-=1;ex[3]-=1
        check(cur==hi and partial==m["counts"] and zero==m["zeroSlots"] and m["supports"]==hi-lo-(b==10)
              and [partial[k] for k in ("first","honly","windows","slots")]==ex,"complete original block less one pilot")
        for field in FIELDS:
            total[field]+=partial[field]
        analytic+=zero
    check(visit==[i for i in range(833) if i!=PILOT] and packets==69 and nonempty==68 and analytic==66
          and total==dict(first=55970,honly=309,highFloors=4735,retiredWindows=974,retiredSlots=84815,windows=67101,slots=3205448),
          "full disjoint exact cover")
    return {"kind":"union","supports":len(visit),"packets":packets,"nonempty":nonempty,"zeroSupportCount":analytic,
            "counts":total,"maxima":maxima,"lastPrime":PRIMES[-1][2],"unionSHA":UNION_SHA,"terminalTests":0}

@lru_cache(maxsize=256)
def fixed_local(v,e):
    check(v>=43 and 1<=e<20000,"guard before first-axis arithmetic")
    power=1;h=s=0
    for j in range(e+1):
        h+=(j+1)*power;s+=power
        if j<e:
            power*=v
    return G*h,J*s,T*(e+1)*power

def audit_export(raw,b,p,group):
    o=json.loads(raw)
    check(o["block"]==b and o["packet"]==p["k"] and o["rowsSHA"]==p["rowsSHA"] and o["ownerSHA"]==p["ownerSHA"]
          and o["signedForecastSHA"]==p["signedForecastSHA"] and o["analyticOnly"]==(p["counts"]["slots"]==0),"exact synchronous owner/forecast pin")
    plans=o["plans"]
    check(len(plans)==len(group)
          and sha_rows(dict(ordinal=x["ordinal"],V=x["V"],owners=x["owners"]) for x in plans)==p["ownerSHA"]
          and sha_rows(dict(ordinal=x["ordinal"],V=x["V"],forecasts=x["forecasts"]) for x in plans)==p["signedForecastSHA"],
          "complete ordered owner and signed forecast bytes")
    slopes=[0]*5
    slots=windows=0
    for e0,x in zip(group,plans):
        guard()
        V=x["V"]
        check(x["ordinal"]==e0["ordinal"]!=PILOT and V==e0["bounds"]["V"] and len(x["owners"])==len(x["forecasts"]),
              "owner against exact original row")
        intervals={};row_slots=0
        for owner,forecast in zip(x["owners"],x["forecasts"]):
            i,e,j,u,flo,fhi,k,v,last,Zub,oldpower=owner
            check(sorted([i,j,k])==[0,1,2] and u==V[j] and v==V[k] and 0<flo<fhi<20000
                  and 0<last<Zub<20000,"model-only owner and strict power guards")
            H,S,Den=fixed_local(V[i],e)
            f=fhi-1;w=v-1
            Zu=(2*max(w*S,H*fhi)).bit_length()+f*u.bit_length()
            Th=(max(A*Den*w,2*v*H)*fhi).bit_length()+f*u.bit_length()
            dmax=(Zu-1)//(v.bit_length()-1)
            y,ly=dmax*v.bit_length(),(dmax+1)*v.bit_length()
            residual=1+max(ly+Zu,(w*(dmax+1)).bit_length()+y+Th)
            check(Zu==Zub and oldpower==(Zu-1)*v.bit_length()
                  and forecast==[dmax,y,ly,Th,residual],"independent exact signed bit envelope without any terminal coefficients")
            slopes=list(map(max,zip(slopes,forecast)))
            intervals.setdefault((i,e,j),[]).append((flo,fhi))
            windows+=1;row_slots+=fhi-flo
        slots+=row_slots
        check(all(a[1]<=b0[0] for iv in intervals.values() for a,b0 in zip(sorted(iv),sorted(iv)[1:]))
              and len(x["owners"])==e0["bounds"]["windows"] and row_slots==e0["bounds"]["slots"],
              "independent half-open disjoint interval count")
    check(slopes==[p[k] for k in ("maxRetainedD","maxRetainedPowerBits","maxLocalLastPowerBits","maxThetaBits","maxScaledResidualBits")]
          and slots==p["counts"]["slots"] and windows==p["counts"]["windows"],"packet signed forecast maximum")
    return dict(packet=p["k"],bytes=len(raw),sha=sha(raw),owners=windows,forecasts=slopes,analyticOnly=o["analyticOnly"])

def audit_anchor(ls):
    raw,model_raw=ls[:2]
    o=json.loads(raw);m=json.loads(model_raw);b=o["block"]
    check(1<=b<=11 and o["selector"]=="negative269" and m["block"]==b,"only one q269 anchor")
    lo,hi,nb,ash,rsh,cs=BLOCKS[b-1]
    check(len(raw)==nb and sha(raw)==ash and sha(model_raw)==MODELS[b-1] and m["blockSHA"]==ash
          and [o["item"]["lo"],o["item"]["hi"]]==[lo,hi] and sha_rows(o["rows"])==rsh
          and [row["V"] for row in o["rows"]]==PRIMES[lo:hi],"immovable bytes and trial-prime original anchor rows")
    expected=[]
    for i,row in enumerate(o["rows"],lo):
        if i==PILOT:
            check(row["V"]==[43,269,6329] and row["windows"]==row["slots"]==1,"closed exact omitted row only")
            continue
        expected.append(dict(ordinal=i,bounds=row))
    check(len(expected)==m["supports"] and sha_rows(expected)==m["rowsSHA"],"omitted pilot before greedy allocation")
    groups=[];current=[];w=s=0
    for en in expected:
        row=en["bounds"]
        if len(current)==80 or w+row["windows"]>3000 or s+row["slots"]>55000:
            check(bool(current),"single-row limit")
            groups.append(current);current=[];w=s=0
        current.append(en);w+=row["windows"];s+=row["slots"]
    if current:
        groups.append(current)
    check(len(groups)==len(m["packets"]),"independent greedy packet count")
    for k,(group,p) in enumerate(zip(groups,m["packets"]),1):
        check(p["k"]==k and p["lo"]==group[0]["ordinal"] and p["hi"]==group[-1]["ordinal"]+1
              and p["counts"]=={f:sum(x["bounds"][f] for x in group) for f in FIELDS}
              and p["rowsSHA"]==sha_rows(group),"independent grouping against original anchors")
    audit={"kind":"anchor","block":b,"packets":len(groups),"supports":len(expected),"auditRowsSHA":m["rowsSHA"],"terminalTests":0}
    if len(ls)==3:
        owner=json.loads(ls[2]);k=owner["packet"]
        check(1<=k<=len(groups),"one selected owner packet")
        audit["synchronousExport"]=audit_export(ls[2],b,m["packets"][k-1],groups[k-1])
    return audit

def main():
    raw=sys.stdin.buffer.read(1850001)
    check(len(raw)<=1850000 and len(sys.argv)==2,"bounded independent arithmetic-only audit")
    ls=raw.splitlines(keepends=True)
    if sys.argv[1]=="union":
        check(len(ls)==12 and sha(ls[0])==OLD_SHA,"old canonical whole manifest")
        result=audit_coverage(ls[1:])
    else:
        check(sys.argv[1]=="anchor" and 2<=len(ls)<=3,"either union or anchor arithmetic audit")
        result=audit_anchor(ls)
    guard()
    sys.stdout.buffer.write(line(result))

if __name__=="__main__":
    main()
