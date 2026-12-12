#!/usr/bin/env python3
"""Independent explicit divisor-sum audit for the 67 active q269 complement packets only."""
from hashlib import sha256
import json
import math
import resource
import sys
import time

ANCHORS=[[0,80,22704,"0acef919ec3346091fd6829d08f87aaaf336450df191b4c63a38b1be327da5af","42aed2c533672aa0839e5c47a7ba1bdc345d14d5a1e64d64fc19aca9199329ff",1021,"617c5affbc421306c68e732dabe2b6b02d8dc6dcb5f94d1fe2c4b072d567a1e8"],[80,160,23000,"d9be8715eccb1a3e69a8444d3ae718202840ed3fac95b9e080c0408cd2d27521","ed6fe3f24e5cff173decf4f63f0b63157a57273796603161d984f9bbc9ab13d5",1672,"06a729fd80fe5a88ed8d562281ca4b8283327ce070556f57ae2c328c5e4b0762"],[160,240,23455,"c4606ca00d3dfb9a357262335f6c988154fd8d1cd8976db973d012b928397b50","232fe525f1fba53c2d0b6ab923cc99eb7f89788d5078a2accba2d1c02bdc7fc7",2323,"0336a3f674579a046ce7cc1e40020ad39ec31269ed74d74454aaee3450510442"],[240,320,23783,"b783e5801606900d93bd24e0f0f03c72f7f47639befe62e8c559201ff39d1b0d","5949491f1397755037a89b351ae96af8273c1abe68747a9b0297c579f056e67a",4235,"1c56a4fdcf62bd825c6bbaf8fd128a89d8f12785e4d66d4bb195a1192315b35b"],[320,400,23956,"4b37c369a9562e8266d7e80a9e31c318e64a3ee82d92fdb3d6af4262446542d4","3c155ab0b978897c6fa2928f1f7dbe11b0cdae74ed61200c32c6578d3662e130",5514,"f5d707d4ba7e8cb681f9c9955698d130ccdfe4ae078fd3ea8e28ac30cd514d33"],[400,480,23974,"f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","9b1c85f4909040cbf4df2ad587bec607025a846ea89dbc01e12a7dbd224a4bdc",8700,"cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744"],[480,560,23904,"0facfa00cc6b9f75a72dd65c49b687332711c603c99821c82e11a348f183785e","cbd908aea36fd3ca9bd50d6c3462fe416023bd0c41eda343ae1c11590c85ec23",10620,"0b813b59629d30396d04f98a41e6552eb42762aec503813935c969c7548293c9"],[560,640,23770,"faca9cb7739e96c9d548a2f65434506eead89ef076c7973dada9ed0692fa5eea","6766ddb7007eb4ec14e99b55d2bdf3d1836dde92040590895330ba4d2a54645a",7395,"81577ce973a894f6745c7fde1b19ea0850ba64c2679dabfafcf763ed4b8b7616"],[640,720,23690,"1439b4ad73486247e552dd68b563057c8a43e219f2fd0fbff89739512c803ff2","f7b044f50acd1aa7492fa0a34a6bdab6428330daaad23911d2e12dda653037f4",4838,"67d2b094f964389837fac747822786dd112f70d964734199517f4484f3352f61"],[720,800,23534,"cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf","10ef8d942231b6ec5d17a37fd9d026d98cdebe5d998d36738e32b4d36d5595af",1052,"cd23e105c4fe54a5c57f24df80846939ad4da5670fd7c523fd563066b3dd382a"]]
RAW={"1:1":[160689,"237b2f01097f6d33d181ce4b5e3d85bc97d032fbfecc928342de92ef564a5700"],"2:1":[173470,"8038f58aab8ad5412a65512581ee0f5ddf4bc51a28855b57dc3afe57fbcb66ba"],"2:2":[139452,"c7b369ad5bdced2cbc70de65cc46e58aaaf7bcc038d4a796792b4c6607870a5f"],"3:1":[177627,"e1aa7ff92346e9f66bc365d4451be17cf99caf825b6d3447f9841fd47013b117"],"3:2":[175993,"3c31eeed732ae6d5bdfdb6454adff9b6b191cbf1832ae867d02ebc9066d278a8"],"3:3":[138624,"e2f30979c00cbd8e5e1ea03a8336aefc81cf9679bf038786c60f31f54fb7e8af"],"4:1":[164378,"29b9b8b63489a84ba58267ff709afe4271b0b28f9edd58ded8fde7d58500a3cd"],"4:2":[154490,"69fba78681521c6950e8bb528c8ec842e52b3ded17097353e0a5c4a48d19d615"],"4:3":[148179,"87094a40ec92afcc7bbc6f590a6a59d0cbf502b2e4416b7340147eda594c3412"],"4:4":[136789,"3a493d5355a84ee66bfe8c383cbf31029edb49c8bea1494fd5e799228113cc2e"],"4:5":[130456,"19202d308850f0b10124c0718c19bb15396760705dda468bec86b2dc353b6f98"],"4:6":[28443,"38deb92adfb65234a7d853cb91fcf5dae3c7d42b2795a2f3f3b621880098fb31"],"5:1":[119644,"4909e85d01bf7a00311025551a7b87fdee9d0f5a7c211b449ba3442991d0fdb6"],"5:2":[106808,"f50a661b24e94e58cde880b0c6ee6edb0e2f3a30a1cac2ff1d823289454f6546"],"5:3":[96472,"692cd53da3d86520ff9ba6747e7ed6385f10aaa32ef2933135053ec15a64846c"],"5:4":[87018,"564bcbda5c9d9c68700a6ee80099b870cae00649eb01e59cdf6075e544579ecf"],"5:5":[100505,"fc92dbc3732f8469b5c5bc05f595cec55f3611649a1c5bb02b0f61809599357e"],"5:6":[96849,"80197a7924415265e535ac30794ec9f173095d77f7aea770bb88f3262aaec430"],"5:7":[94266,"8b956f1af0f362959c55fc3f9185d8e6c3e9b49dc2cbcaa0650ddebd2182d507"],"5:8":[61976,"c62d6f5dfa1a349f97821a20afe087ccd7095d9eafd2a3a91f4bb4d78800ec5b"],"6:1":[80929,"a7b2a2f1d998ce340f2fc65be258cb58b64cb7863cd29261e97a706dedee6baf"],"6:2":[70962,"fc15d500a3cb277bb9014f98e48a3b2ff022b119fbf73b2910f59fd312dbc5a0"],"6:3":[69682,"45b804b938a00d5dfb2102b32e41a3cfd29cce928625e43c0d9d6ad701435f70"],"6:4":[68250,"81cf88753787bf0b8c873500825f501f0c6fa90a860744a0da268bc54bd0a928"],"6:5":[66930,"e6b5e1dcf60b3213a3066049efb7082b4cf03a9c665052e17152a1ef37f623af"],"6:6":[65550,"ffe3885ebfc61214d8a855e50aa3ac4ea458c3611a9f0f15cc2a5beab49dccf5"],"6:7":[55416,"175ca4d0111379e631de512749829914337fbad82a3a9cb71635e0cdbe04a0ef"],"6:8":[54456,"3ebf97b77fe8d9a7ceee8c97ba0a8694217825ad3aedd101f6dca7fe12d97887"],"6:9":[53395,"c91d16a28b837952fbb22d04474f38cccf7b235d767b601b9ae7bd98bef87200"],"6:10":[52088,"680f6dd463f78cb1ac29446b457d1a14c00a52559120e32a22c4b0f0faaecb4d"],"6:11":[50881,"72028fdfa8f6e5b5b0d5403588b81f4b7ac2b5a0300142ab61ffa7dac062e252"],"6:12":[49460,"c6809ec99c1cd6f76b27372438495dab320ef6284f5b32137d16948eafc63e1c"],"7:1":[47981,"3ba114d417c80498fb9ffd1e2ed360fcb760eedc8c1de53b6ab2e7a6baee7ef9"],"7:2":[39199,"1e95b0d0381460cc0e48b0f436ec2d2aff9f6622f2563dd8cc4709654156e528"],"7:3":[37801,"577de750b9cd33182329342d8ee1e8b863dd5edd24eb7f97762bac52a12786e3"],"7:4":[36903,"f7931534c45d9182157baa71205547565e42c72b2b220f41089f34b66063c140"],"7:5":[35739,"d90d79cab0eb350a557ba0813a185aa5deb54329e8d24f5cfa5aa902a2bfe9a0"],"7:6":[34581,"d7a84666ecab54b9e8d61210ad4cc4fa6b3d5abef8d115ed88cf42e7b0338972"],"7:7":[33478,"6fa4e89117d5c5c0e4d70e36040c66ed6bb08f25c67588f48f9cb5f2cf2e3fc4"],"7:8":[31983,"2ba2c3c018efeac85fe0ae5f0c505d40df7c9c01dd8f7f6e8a9ccef7e09cfe73"],"7:9":[30740,"c59bd94f28a1459ae3ccd7b6c261c0fbafe959491008ba24df6ea95ab85ee77b"],"7:10":[29898,"9c445794a1abb3ccaecff2e76de3e728a44dcf63a58ff3c6bd6093729bfa2c30"],"7:11":[28474,"b89fe37a962763ca6549291800207bfd4f9c2bc28ce7421d6fe98aecb029b5ea"],"7:12":[26849,"7ecba7b37815c62e204d0b977708c12fc4c7794a6742fc0a57a179dd1fc1e952"],"7:13":[24801,"8d5a7c8758ac21dca671bff9459188215523893a42ac3ce0e1fa9a17da2cf950"],"7:14":[28340,"e45bf9580f9daee2b1ccfd9b36cb1c9990b949c34ee7cf5c7f79b6c7c342b20a"],"7:15":[26579,"4effe8dca9a25d6372cd15fa4c3c5f30812ff0bfeefb4977d12d03657e96ea8a"],"7:16":[8699,"f51c74a97975704dd53634f0a47e5081b0341466d413f0f012864d437b953c84"],"8:1":[25162,"46f34c428dca4074acc32f8d4964c04ffae29881cc9a3c3b4dab09a345683d32"],"8:2":[23986,"d28be41f6564ecabae32104ff34c61e0087b6b346f2ff9b76459d23829053e06"],"8:3":[27039,"ebca520404ba0241337ecc7b23e978ae81b19b1f22b5176a44d4c549fc1bc021"],"8:4":[25369,"4988933765c07257f3b0da691bb9e8d17bb526557d710434c0897693ce99f96d"],"8:5":[27970,"5c9d7654f96ffa314577e8f7dfe75ff97dfd5a97c6fb30c9b68a1c06e9e6109d"],"8:6":[27412,"c2117bc697bbfcdb03d8616d90ac16e1cc1270834c2261879b34b86bd8df7b1c"],"8:7":[27040,"5f34f78379250b20cc04c0209416ad0b14112785387549246b5302cf80e91c07"],"8:8":[27376,"b3970aba85cb55621b497bc948d760ce015867b8b56ca4dfba3450c282af9e01"],"8:9":[26992,"068db932d21b754efeb4e6e32b7966fcce49bf35c0e7d21e3b83e03e65776b80"],"8:10":[29570,"1274a78410731e72c614a0f22c2145ca764f1c632ecac8390c71185e1d1c8c19"],"8:11":[16391,"877ea8c6bd143d3ba8347be3f6073ac0bb8d7e4e02ba9252078e62b72c80be24"],"9:1":[28537,"084a72b2d1c1bc5137d06fc05c8bd703b7fc0b0d30b5cbe45f5064aacb002430"],"9:2":[30723,"5138fff62ed9ec40ff2a100d00e326d8392c1b3209ce1a701904b812323f1760"],"9:3":[32922,"e925c9f08fe4284edf78d7f8b9bb0df07c044e12747f11645b922f810f02c4da"],"9:4":[34274,"30d1d8f67113918b69e7486cded9ea0a636548c92dd852fd6dedd99bcd67b324"],"9:5":[34630,"ebbdfd76294f1e7038b3184e0996162aeab5715f8d99a18de3e3538404f61e6c"],"9:6":[38751,"f993e47981ae2aee3ebc382604d9f83a098492017e8cb3a5ce658d576f0b2c1a"],"9:7":[20393,"68a7ee12046b8bf93028d4363550d69f466a12798d42b779fa93405946e7a63d"],"10:1":[57180,"d366f25782b2ca3f28d9470ca0c4fa123dcd1c038a2d3e1665e54c4060daa85d"]}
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
        ck(0<=e<CAP and v>=2,"strict bound before independent divisor sums")
        a=self.cache.setdefault(v,[(1,1,1,1)])
        while len(a)<=e:
            j=len(a)
            h,s,_,u=a[-1]
            u*=v
            a.append((h+(j+1)*u,s+u,(j+1)*u,u))
        return a[e]

def plan_only(ls,block,packet):
    a,b,c,child=ls
    lo,hi,old_bytes,old_sha,row_sha,model_bytes,model_sha=ANCHORS[block-1]
    owner_bytes,owner_sha=RAW[f"{block}:{packet}"]
    ck(len(a)==old_bytes and sha(a)==old_sha and len(b)==model_bytes and sha(b)==model_sha
       and len(c)==owner_bytes and sha(c)==owner_sha,"whole immutable original/model/owner bytes")
    old,model,exp,out=map(json.loads,ls)
    p=model["packets"][packet-1]
    ck(old["block"]==model["block"]==exp["block"]==block and old["selector"]=="negative269" and
       old["item"]["lo"]==lo and old["item"]["hi"]==hi and old["item"]["rowDigest"]==rowsha(old["rows"])==row_sha
       and model["blockSHA"]==old_sha and p["k"]==exp["packet"]==packet and
       lo<=p["lo"]<p["hi"]<=hi<=800 and not(p["lo"]<=479<p["hi"]) and
       p["skip"]==([766] if p["lo"]<=766<p["hi"] else []),"authorized original complement packet")
    entries=[]
    for i in range(p["lo"],p["hi"]):
        bounds=old["rows"][i-lo]
        if i==766:
            ck(bounds["V"]==[43,269,6329] and bounds["slots"]==1,"physical prior isolated omission")
            continue
        ck(i!=479 and bounds["V"][:2]==[43,269] and bounds["V"][2] not in (3877,6329),"selected q269 row only")
        entries.append(dict(ordinal=i,bounds=bounds))
    ck(rowsha(entries)==exp["rowsSHA"]==p["rowsSHA"] and len(entries)==p["supports"]<=80 and
       0<p["counts"]["slots"]<=55000 and 0<p["counts"]["windows"]<=3000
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
        ck(pp["ordinal"]==ordinal and V==base["V"] and all(map(prime,V)) and 269<V[2]<=6941
           and len(owners)==len(forecasts)==base["windows"],"ordered independently trial-prime owned coordinates")
        loc=Local(); intervals={}; row_max=[0]*5; n=0;ctx=[]
        for owner,forecast in zip(owners,forecasts):
            guard()
            i,e,j,u,l,h,k,v,last,U,oldPow=owner
            ck(sorted([i,j,k])==[0,1,2] and u==V[j] and v==V[k] and 1<=e<CAP and 1<=l<h<=1112 and 1<=last<U<=base["zMax"],
               "authentic owner integer coordinates")
            h1,s1,u1,_=loc.at(V[i],e);w=v-1
            H,S,W=dy[0]*h1,dy[1]*s1,2*dy[2]*u1
            F=h-1
            z=(2*max(w*S,H*h)).bit_length()+F*u.bit_length()
            th=(max(W*w,2*v*H)*h).bit_length()+F*u.bit_length()
            d=(z-1)//(v.bit_length()-1); y=d*v.bit_length(); ly=(d+1)*v.bit_length()
            res=1+max(ly+z,(w*(d+1)).bit_length()+y+th)
            ck(z==U and oldPow==(z-1)*v.bit_length() and d+1<CAP and [d,y,ly,th,res]==forecast,
               "independent fixed-first-axis signed forecast and strict last bound")
            row_max=list(map(max,zip(row_max,forecast)));maxima=list(map(max,zip(maxima,forecast)))
            intervals.setdefault((i,e,j),[]).append((l,h))
            n+=h-l;ctx.append((H,S,W,z,th,d,y,ly,res))
        ck(all(a0[1]<=b0[0] for seq in intervals.values() for a0,b0 in zip(sorted(seq),sorted(seq)[1:]))
           and n==base["slots"],"half-open independent interval count")
        r=dict(ordinal=ordinal,V=V,windows=len(owners),slots=n,forecastMax=row_max)
        arith.append(r);contexts.append((r,owners,ctx))
        total_slots+=n;total_windows+=len(owners);empty+=int(n==0)
    ck(total_slots==p["counts"]["slots"] and total_windows==p["counts"]["windows"] and empty==p["zeroSlots"]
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
    ck(len(sys.argv)==4 and sys.argv[1] in ("preflight","audit"),"explicit isolated complement packet and audit mode")
    mode=sys.argv[1];block=int(sys.argv[2]);packet=int(sys.argv[3])
    ck(1<=block<=10 and (block,packet)!=(6,13) and f"{block}:{packet}" in RAW,"only authorized 67 active packets")
    raw=sys.stdin.buffer.read(2400001)
    ls=raw.splitlines(keepends=True)
    ck(len(raw)<=2400000 and len(ls)==4,"bounded three frozen input records and one primary receipt")
    model,arith,contexts,out=plan_only(ls,block,packet)
    r=out["receipt"]
    if mode=="preflight":
        ck(out["mode"]=="preflight" and out["powerMax"]<=1112 and r==dict(model,terminalTests=0,arithmetic=arith),
           "only candidate-free verified primary receipt")
        result=dict(block=block,packet=packet,supports=model["supports"],windows=model["windows"],slots=model["slots"],
                    ownerSHA=model["ownerSHA"],forecastsSHA=model["signedForecastSHA"],arithmeticSHA=model["arithmeticSHA"],
                    primaryReceiptSHA=out["digest"],terminalTests=0)
    else:
        ck(out["mode"]=="exact" and 0<out["powerMax"]<=1112,"complete bounded primary exact receipt")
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
