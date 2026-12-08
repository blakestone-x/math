from hashlib import sha256
from pathlib import Path
from collections import defaultdict
from itertools import combinations
import sys

assert __debug__ and len(sys.argv)==4, "usage: discover cores.txt exactone-count-final.txt opposite-selector.txt"
cores,source,opp=(Path(x).read_bytes() for x in sys.argv[1:])
sha=lambda x:sha256(x).hexdigest()
assert sha(cores)=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
assert sha(source)=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
assert sha(opp)=="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
opposite={int(l.split()[1]) for l in opp.splitlines() if l.startswith(b"row ")}
assert len(opposite)==4661
bit=lambda x:1<<x
ALL=bit(18)-1

def members(x):
    while x:
        v=x&-x
        yield v.bit_length()-1
        x^=v

def neigh(A,S):
    out=0
    for x in members(S):out|=A[x]
    return out

def levels(A,S):
    result=[-1]*18
    reached=0
    for d in range(18):
        if not S:break
        for a in members(S):
            assert result[a]<0
            result[a]=d
        reached|=S
        S=neigh(A,S)&~reached
    assert reached==ALL
    return result

def exterior_reaches(A,S):
    left=ALL^S
    z=left&-left
    reach=0
    while z:
        reach|=z
        z=neigh(A,z)&left&~reach
    return reach==left

def core_input():
    L=[]
    ns=0; fan3_labeled=0; fan3_cores=0
    for line in cores.decode().splitlines():
        if not line.startswith("g4 core "):continue
        z=line.split()
        assert int(z[2])==len(L)<5646 and z[3]==":"
        edges=[tuple(map(int,e.split("-"))) for e in z[4:]]
        assert edges==sorted(set(edges)) and len(edges)==27
        A=[0]*18
        for a,b in edges:
            assert 0<=a<b<18
            A[a]|=bit(b);A[b]|=bit(a)
        assert all(z.bit_count()==3 for z in A)
        assert all(not (A[a]&A[b]) for a,b in edges)
        qs={}
        for a,b in combinations(range(18),2):
            for c,d in combinations(members(A[a]&A[b]),2):
                if a>=c:continue
                Q=bit(a)|bit(b)|bit(c)|bit(d)
                assert Q.bit_count()==4 and Q not in qs
                E=neigh(A,Q)&~Q
                assert E.bit_count()==4
                qs[Q]=(E,levels(A,Q))
        assert qs
        ns+=len(qs);assert ns<=13925
        cand={}
        for Q,(E,_) in qs.items():
            for a in members(E):
                rest=E^bit(a)
                follow=ALL
                for v in members(rest):follow&=A[v]
                follow&=~(Q|E|A[a])
                for b in members(follow):
                    T=bit(a)|bit(b)
                    if any(S!=Q and not(S&T) for S in qs):continue
                    assert T not in cand
                    cand[T]=Q
        fan3_labeled+=len(cand);fan3_cores+=bool(cand)
        L.append((A,edges,qs,cand))
    assert len(L)==5646 and ns==13925 and (fan3_labeled,fan3_cores)==(58,54)
    print("input cores",len(L),"core squares",ns,"fan3 retained labeled pairs",fan3_labeled,"fan3 cores",fan3_cores)
    return L

L=core_input()

def add(group,key,p):
    c=group[key]; c[0]+=1;c[1]+=p!=0;c[2]+=p;c[3]=max(c[3],p)

by_distance=defaultdict(lambda:[0,0,0,0])
by_spokes=defaultdict(lambda:[0,0,0,0])
by_joint=defaultdict(lambda:[0,0,0,0])
by_common=defaultdict(lambda:[0,0,0,0])
fan3=[];center4=[];other=[]
allrows=0; gotOpp=set(); prev=-1
fan3_cores=set();center4_cores=set()
for line in source.splitlines(keepends=True):
    if not line.startswith(b"row "):continue
    a=tuple(map(int,line.split()[1:]))
    idx,ord,gid,T,q,k,sq,pe=a
    assert allrows==idx<270896 and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
    allrows+=1
    if k!=1:continue
    assert ord>prev
    prev=ord
    A,edges,qs,cand=L[gid]
    live=[S for S in qs if not(S&T)]
    assert len(live)==1
    Q=live[0]
    E,d=qs[Q]
    hits=(E&T).bit_count()
    assert hits in (1,2)
    if hits==2:
        assert idx in opposite
        gotOpp.add(idx)
        continue
    assert idx not in opposite
    old=next(members(E&T)); otherCenter=next(members(T&~E))
    assert old!=otherCenter and not(A[old]&bit(otherCenter)) and d[old]==1 and d[otherCenter]>=2
    t=(A[otherCenter]&(E^bit(old))).bit_count()
    r=(A[old]&A[otherCenter]).bit_count()
    assert 0<=t<=3 and 0<=r<=2 and ((d[otherCenter]==2)==(t>0))
    add(by_distance,d[otherCenter],pe);add(by_spokes,t,pe)
    add(by_joint,(d[otherCenter],t,r),pe);add(by_common,r,pe)
    if t==3:
        assert cand.get(T)==Q
        U=Q|(E^bit(old))|bit(otherCenter)
        assert U.bit_count()==8
        inner=[e for e in edges if bit(e[0])&U and bit(e[1])&U]
        outer=[e for e in edges if bool(bit(e[0])&U)!=bool(bit(e[1])&U)]
        Z=[v if (bit(u)&U) else u for u,v in outer]
        assert len(inner)==10 and len(outer)==4 and len(set(Z))==4
        assert exterior_reaches(A,U)
        fan3.append((line,a));fan3_cores.add(gid)
    elif r==2:
        center4.append((line,a));center4_cores.add(gid)
    else:
        other.append((line,a))
assert allrows==270896 and gotOpp==opposite
assert fan3_cores=={g for g,(_,_,_,C) in enumerate(L) if C}
assert (len(fan3),len(fan3_cores),sum(a[-1] for _,a in fan3),max(a[-1] for _,a in fan3))==(55,54,6731,435)
assert (len(center4),len(center4_cores),sum(a[-1] for _,a in center4))==(1460,908,484777)
assert by_joint[(2,1,2)]==[251,162,9460,278]
assert by_joint[(2,2,1)]==[523,439,29847,357]
allone=fan3+center4+other
assert (len(allone),sum(a[-1]>0 for _,a in allone),sum(a[-1] for _,a in allone))==(116216,110480,190408657)
for title,tab in (("distance",by_distance),("intermediate edges",by_spokes),("common center neighbors",by_common),("joint d/t/r",by_joint)):
    for k,v in sorted(tab.items()):print(title,k,*v)
def describe(name,rows,core_count):
    n=len(rows)
    print("scope",name,"types",n,"cores",core_count,"active",sum(a[-1]>0 for _,a in rows),
          "post-square",sum(a[-2] for _,a in rows),"post-pentagon",sum(a[-1] for _,a in rows),
          "max per type",max(a[-1] for _,a in rows),"row sha256",sha(b"".join(l for l,_ in rows)))

describe("fan3",fan3,len(fan3_cores))
describe("center4-fan3-excluded",center4,len(center4_cores))
print("other types",len(other),"post-pentagon",sum(a[-1] for _,a in other))
for l,_ in fan3:sys.stdout.write(l.decode())
blocks=16 if len(fan3)>=16 else len(fan3)
assert blocks>0
maxes=[0]*4
for j in range(blocks):
    a,e=j*len(fan3)//blocks,(j+1)*len(fan3)//blocks
    rows=fan3[a:e]
    v=(len(rows),sum(r[-1]>0 for _,r in rows),sum(r[-1] for _,r in rows),max(r[-1] for _,r in rows))
    maxes=list(map(max,zip(maxes,v)))
    print("fan3-block",j,a,e,*v,sha(b"".join(l for l,_ in rows)))
assert blocks==16 and maxes==[4,4,1042,435]
print("fan3-max",blocks,*maxes)

# Pure arithmetic plan: fine blocks with a secondary fixed-width packing.
ordered=sorted(allone,key=lambda r:r[1][0])
assert all(a[1][0]<b[1][0] and a[1][2]<=b[1][2] for a,b in zip(ordered,ordered[1:]))
total=len(ordered)
N=1024
limits=[]
print("one-center-block-number start stop rows active post-pentagon cores row-sha256")
for j in range(N):
    a,b=j*total//N,(j+1)*total//N
    M=ordered[a:b]
    val=len(M),sum(r[-1]!=0 for _,r in M),sum(r[-1] for _,r in M),len({r[2] for _,r in M})
    limits.append(val)
    print("one-center-block",j,a,b,*val,sha(b"".join(l for l,_ in M)))
print("one-center-max",*map(max,zip(*limits)))
print("one-center distinct cores",len({r[2] for _,r in ordered}),"block incidences",sum(x[3] for x in limits))
for width in (8,16,32):
    vals=[]
    for j in range(0,N,width):
        M=ordered[j*total//N:(j+width)*total//N]
        vals.append((len(M),sum(r[-1]!=0 for _,r in M),sum(r[-1] for _,r in M),len({r[2] for _,r in M})))
    assert sum(x[3] for x in vals)<=len({r[2] for _,r in ordered})+len(vals)-1
    print("packed-width",width,"packs",len(vals),"incidences",sum(x[3] for x in vals),"max",*map(max,zip(*vals)))
print("no hex, masks, actual expansions, or witnesses")
