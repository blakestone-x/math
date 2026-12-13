from collections import Counter
from itertools import product
from heapq import heappush,heappop
from math import inf

def label(x):
    return min(x%360,(-x)%360)

def raw_shapes(theta, deleted=None):
    angles={ (sign*theta+60*j)%360 for sign in (-1,1) for j in range(6) }
    cap=Counter()
    loaded=Counter()
    for p in range(3):
        for x in angles:
            vals=tuple(sorted((label(x),label(x-60))))
            if deleted is not None and deleted in vals:
                a,b=vals
                loaded[a+b-deleted]+=1
            else:
                cap[vals]+=1
    if deleted is not None:
        assert sorted(loaded.values())==[6,6]
    base={k:v//2 for k,v in loaded.items()}
    z=base.pop(0,0)
    assert z==(3 if deleted==60 else 0)
    return cap,base,z

def endpoints(theta,deleted=None):
    cap,base,z=raw_shapes(theta,deleted)
    edges=sorted(cap)
    out={}
    for change in range(len(edges)):
        boxes=[range(cap[e]+1) if i==change else (0,cap[e]) for i,e in enumerate(edges)]
        for x in product(*boxes):
            d=Counter(base)
            for count,(u,v) in zip(x,edges):
                d[u]+=count
                d[v]+=count
            assert max(d.values())<=12
            cost=12*z+sum(r*(12-r) for r in d.values())
            s=sum(x)
            out[s]=min(cost,out.get(s,inf))
    assert len(out)==sum(cap.values())+1
    return out
C=endpoints(11)
Z=endpoints(0)
H=endpoints(30)
P=endpoints(7,7)
J=endpoints(0,60)
assert all(endpoints(label(i)%60,i)==P for i in range(1,90) if i%30)
print("C",sorted(C.items()))
print("P",sorted(P.items()))
print("J",sorted(J.items()))
print("H",sorted(H.items()))
print("Z",sorted(Z.items()))
print("strict margin",min(C[i]+C[j]-C[(i+j)%36] for i in range(1,36) for j in range(1,36)))
def dist_tables(special):
    best=[inf]*36
    sizes=[]
    for ks in product(*(s for s in special)):
        k=6+sum(ks)
        v=sum(t[q] for t,q in zip(special,ks))
        sizes.append((k,v))
        best[k%36]=min(best[k%36],v)
    heap=[]
    for i,v in enumerate(best):heappush(heap,(v,i))
    while heap:
        v,k=heappop(heap)
        if best[k]<v:continue
        for j,u in C.items():
            b=(k+j)%36
            if v+u<best[b]:
                best[b]=v+u
                heappush(heap,(best[b],b))
    a=[inf]*400
    for k,v in sizes:a[k]=min(a[k],v)
    for i in range(len(a)):
        for j,v in C.items():
            if i+j<len(a):a[i+j]=min(a[i+j],a[i]+v)
    print("threshold",max(i for i,v in enumerate(a) if v!=best[i%36])+1)
    assert all(a[i]==best[i%36] for i in range(101,len(a)))
    return best
A=dist_tables([H,Z,P]);B=dist_tables([H,J])
print("normal",A);print("T=1",B);print("minimum T=1 excess",min(b-a for a,b in zip(A,B)));assert all(a<b for a,b in zip(A,B))
