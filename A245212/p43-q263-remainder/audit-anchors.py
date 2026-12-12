#!/usr/bin/env python3
"""q263 independent original anchors, packet coverage, and optional synchronous forecast audit."""
from functools import lru_cache
import hashlib
import json
import math
import resource
import sys
import time

G,T,J,A=36*(1<<37)+1,1<<37,(1<<37)-1,37
OLD_SHA="2bf696689a8e3af31029666a45cc3f27a07b4790a0f438b7c3e7903a2b97248b"
UNION_SHA="6aa5ca0bc793aadb252b48463b7bf2e9f448386929df366e77ffa4ced4804762"
MODELS=["b29f20b33d0c2f2d2d499d9c57c37539d911d2bca7a5969da5770d321856a2c9","ef6fa0dcf287ca361584f1bbfce4030f824c06dd4e7ac2bf150db8a7ebc0f3b8","5d1e6a8d8944a3a084c0ed807c8cf4a0e6f9e11c3572b25d0d8c313f33632748","9721b51fcfa6655fedc0a19cf4af2d0753873c01d48825418565b48feec5c055","3af5d9a29fa39ee653eec7d3d34522003adfbc3f4aee8e5d95c4389748203e66","29b9a3b551a6702e7724331a2e019ebe39efa304f9b6541569179b0c757383ac","330cf198b7ce568b6d45bba49ddb896c3895d2e13083d6d84e1cfc2a044e1369","0d663d23759fc79b3d4454b540fed8913b7b8b07f6b40e69142a87846d7b1241","04f9f4ff69188fa7f3823afb13071df56077d31eef1793a20032e124d5cb1eab","719115b1d559f6162aa1529c4bdd5480232bc0bed4367ef4c1d3bf9af480f8ee","82d21e3fdcce67451d404460e91d2a016a3bfbd610fe6381aa4d2275c963c825","80a324ea1293d46c7c36443d55cabbc4712570d8f17a4ac01c4d8b38e2e89fd9","00e318a6dc39c0c6b9b41a24574afff60c686cb67342ba35d1b871cc4aab005c","f6e0903d1604f8513270054ef4baf74b6efce76d92914c47b0d87372d29516b8","7fdea2336a7956b53549d1ad3686af9d3828cf5defb743334fcff182728f3be4","22a52fa83dc055a4a47570dffea872e9f459bc7ec116eefaee9f28ee640b0a95","e3d09d4d8ba28a4751a1865da943fab74fe7f3def9db558e0d8bb79fa341ef24","87ce85f68707802bcdfc830149d277a2548141f1c05d3b733a30add035a3e560","7e51b26f04a4c7fef49ee225619b334976e1c85f842983a4a09694d05a4d8621","4ec5f00bd39d150f8975794fa1ef31cfa05f121b7eedb2277e71eefd4a6c29fc","e623b291e82f4b30bce1e58b99dc45ea09eafb56dcb1063c1aefd5dfa9c6433f","02c110dd4af7408c5888d446d5abd84365324551d4f72c500886cd83eeee187d","2b40ab3d288b29271177fd1a8eae2b4b83d4b36610cef6a48a0d04e7313476ba","ebf8ef9d9a43138b4633370f2eb76a0f66d592d35f5624f753d3553dcc087d5e"]
BLOCKS=[[0,80,22771,"359c74b85cf0720ef73a0ff2c5589a79f5606ba43e8de8ed2aa4051832ec9632","d2e432eeb7d567c92de9eb94caa235cdc6e7ae9c86ea19b2609e13fb99b34ab3",[1612,87,2676,17582]],[80,160,23017,"a5436b9ef3311646b807b6cdf88849024168cc011190b120e1c1b6118dccbca3","65d1ee22a55e1791f7f13194d44ba8c60a117026ff3b29cc20613330df5b50d4",[2946,61,4833,50571]],[160,240,23449,"4fcbcea646bed7c009201a3932db0dc9312a8208d79805e90e142c9a2c9f5875","8d3a50a8a1fa8184e5baf3b374db4837494d0966d929a7ab73e9ad7e7c5185f5",[4352,120,6966,101286]],[240,320,23681,"4496fa2e75277466ad43bdc0efbd20c3261f90751c948994b6fc02d7220c92ae","8e3e6f0c66b1dc47739acde07c62128c3416d361741279b75a196272d774976e",[5846,68,9504,176078]],[320,400,23866,"34b4ea484c7dcb35ea48244e588dbb6a607a37c1632b60f560d254b66952e207","244e030bd389f2c1c0423ec606cf8865a088c0472da7933df79c1c391cf4c465",[7552,68,12220,282763]],[400,480,24008,"6224aa0f6098f890f7b6cc2da6ef18e010ab449083dc0e4007b1c3279c0e8e30","652124f8e14da5df6c0be16c5bf6ec0e5b6b9c26ec7ed5430b0e86a9a69d2db2",[8771,1,11793,354409]],[480,560,24075,"72236cd65d5764ee60161ab65b866a04bc420c5fff6c755483c9f66690e19c67","1a3167dd6fc1730eec3ecd8627c98ab1723ad1c2241443b5bff3acbcc81726ba",[8492,0,13048,463320]],[560,640,24095,"43b03c924872c94768a9f1581b4e4bc7cb4385415e29be766601c0c5b25d01f7","dbf71ecc669a8bbdebd1abe09c2044e3feb479e1b15bfa94b30a005196c73a44",[8139,0,12258,579639]],[640,720,24027,"e61515558b77f4dd18aae593f914b803617f81b9233569f3f97948f8dc21a162","cd6c44c1c82c222f2aa8cd51a71608bb519b92b62901760402a577cef46e0eca",[7811,0,10911,684960]],[720,800,24067,"50cd17927fec360329dcb19f0a5444b6c4d796089aa4bc6b1e447968c1d646f0","e5b9f3d18811b0e48724642116594616269217f8fe1315267e318c586b1b1dee",[7319,0,9118,757823]],[800,880,24088,"c1b0737ac234732eabda1c3f7efc7ea28634bec9c30259bfde7c29a8a3d410ec","4046da915a7dd0430093dd2243b4cacde53ec44652fffcb53ec69a908669dc13",[6732,0,7023,777185]],[880,960,23958,"0876e1951a4d2212ca398c37e3221b08b3a96503558ff0865d48b453340188c7","6ea2ce51d662de16f9661afcfaee73dfebb204d27129c6321f2098f6561c678f",[6130,0,5070,705797]],[960,1040,23872,"2d669e8bba04e175ef1e4e2c80dce9358d84cf27b4727dbf7ed527e7c7d8266b","798481a318e32567b4f5e6d3b877405a6d4777a0d49777b1d3c50683cc98631d",[5375,0,4372,615207]],[1040,1120,23777,"05b6337b0d5956e29c97e4fca12ae87e436109503bd7dd05665cc8824d97b5ee","a2af0683c2b251dcecb6e9c61f2c86544d04413c956f8aba5f386bfcfaf7ec00",[5120,0,4177,570189]],[1120,1200,23805,"a52c90a56cd6cd23ddd16287b66a415b6859c5f2f9c61d5dd659877faadd8275","9eda0a9222217b3d97c7a6ffb8b9abda49469168ff4c8ed4b0b5032b46bbeed4",[5120,0,3945,512420]],[1200,1280,24007,"21082fc7329162676b4ef539c2bfcd046e275673aeedee95bfb2c5b788f06336","d937431695218ba17b2b27f933b0b23876af1e38619d17726a2a8a927a399b53",[5120,0,3634,440560]],[1280,1360,24019,"0b2ddfde5e69da64b931b9f2de5c7204d30a0f616c78d70a5f21ddf6d1dc9144","35674657c2293357897e001cc5f1ffe2d7addab525739855ea97503005dc2479",[5096,0,3253,356176]],[1360,1440,24158,"8ead4a7ba360b6fe022976c6e06aaa0e67a328aef735f1c10899cedc89f38736","7033ff92fd7b20374d4e4a69471b9547977fa3def68c24a4f2cd5fdba1279738",[5120,0,2776,263563]],[1440,1520,24208,"afb873754bd5059c5557d6b8904c1a9382da76e0da5c9547dfe4629dab3b152c","cea2cc4caa2630d8637558cb0702ed575fee55fad196f18e728c1826e1ac955c",[5063,0,2097,153963]],[1520,1600,24072,"8d5ea6368044c7ce950e37678c91d19274b6926b81cfacc77f850ca485aabdca","8d2fc9761fa5145aeda56c0e3cf39d24b01049848f1778a31315c6de3e02add7",[4989,0,1043,42933]],[1600,1680,23167,"8ea4f9fca351150a65575a710af38f4374387d871039993393c86e5756f7bfc9","8a2e25efd7ab91b3900ba563fbd265703f395cb39bb9b5d41ad891845ada0f98",[4853,0,29,260]],[1680,1760,23111,"ffefae7c1d1c274b1d890ef35e925b5b2e9c2659ec5e6e654991e9c5bcd19764","8879c8e6f4a37644212c343d1d8c75798c768efedcae84482f254c59c7c99eef",[4615,0,0,0]],[1760,1840,23293,"c288b4cb0a8f084eef9cd31b73428794b5ad0309ce90efc8a888fe65b5cb79a0","77b2b97397974ae90343d3674cdef2110d36dd27e870bfea24c8ffdb91de5329",[4005,0,0,0]],[1840,1900,17604,"06657e875c0710bc7e536df98cda637333f3b19a0eb336569c552e42b1ff2b20","c4a52337c3c19ca3b8623787fd2345e4c13f7932d84a1a74cccda58636684f8d",[923,0,0,0]]]
FIELDS=("first","honly","highFloors","retiredWindows","retiredSlots","windows","slots")
PILOT=1611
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

P,Q=43,263
HP=G*P*Q
NORM=A*T*(P-1)*(Q-1)
R=(NORM-1)//(NORM-HP)
check(HP<NORM and HP*Q>NORM*(Q-1) and R==16964,"independent strict mixed envelope")
PRIMES=[[P,Q,r] for r in range(Q+1,R+1) if trial_prime(r) and HP*r>NORM*(r-1)]
check(len(PRIMES)==1900 and PRIMES[PILOT]==[43,263,14173],"independent trial-prime ordered census and omitted coordinate")

def audit_coverage(models_raw):
    check(len(models_raw)==24 and sha(b"".join(models_raw))==UNION_SHA,"whole candidate-free model manifest")
    total=dict.fromkeys(FIELDS,0);visit=[];packets=nonempty=analytic=0;maxima=[0,0,0,0,0,0,0,0,0]
    for b,raw in enumerate(models_raw,1):
        guard()
        lo,hi,nb,ash,rsh,original_counts=BLOCKS[b-1]
        m=json.loads(raw)
        check(sha(raw)==MODELS[b-1] and m["block"]==b and m["blockSHA"]==ash and [lo,hi]==[m["lo"],m["hi"]]
              and m["excluded"]==([PILOT] if b==21 else []),"block model anchor")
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
        if b==21:
            ex[0]-=61;ex[2]-=1;ex[3]-=1
        check(cur==hi and partial==m["counts"] and zero==m["zeroSlots"] and m["supports"]==hi-lo-(b==21)
              and [partial[k] for k in ("first","honly","windows","slots")]==ex,"complete original block less one pilot")
        for field in FIELDS:
            total[field]+=partial[field]
        analytic+=zero
    check(visit==[i for i in range(1900) if i!=PILOT] and packets==167 and nonempty==164 and analytic==288
          and total==dict(first=131040,honly=405,highFloors=29570,retiredWindows=2209,retiredSlots=240961,windows=130745,slots=7906683),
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
    check(1<=b<=24 and o["selector"]=="negative263" and m["block"]==b,"only one q263 anchor")
    lo,hi,nb,ash,rsh,cs=BLOCKS[b-1]
    check(len(raw)==nb and sha(raw)==ash and sha(model_raw)==MODELS[b-1] and m["blockSHA"]==ash
          and [o["item"]["lo"],o["item"]["hi"]]==[lo,hi] and sha_rows(o["rows"])==rsh
          and [row["V"] for row in o["rows"]]==PRIMES[lo:hi],"immovable bytes and trial-prime original anchor rows")
    expected=[]
    for i,row in enumerate(o["rows"],lo):
        if i==PILOT:
            check(row["V"]==[43,263,14173] and row["windows"]==row["slots"]==1,"closed exact omitted row only")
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
        check(len(ls)==25 and sha(ls[0])==OLD_SHA,"old canonical whole manifest")
        result=audit_coverage(ls[1:])
    else:
        check(sys.argv[1]=="anchor" and 2<=len(ls)<=3,"either union or anchor arithmetic audit")
        result=audit_anchor(ls)
    guard()
    sys.stdout.buffer.write(line(result))

if __name__=="__main__":
    main()
