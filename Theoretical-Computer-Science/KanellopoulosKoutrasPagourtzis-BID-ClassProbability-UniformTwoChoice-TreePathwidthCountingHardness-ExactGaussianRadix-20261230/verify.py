"""Finite exact diagnostics, independent of the universal proofs."""
from itertools import product
from collections import defaultdict
import random

def arc_count(edges,k):
    ans=0
    for choices in product((0,1),repeat=len(edges)):
        a=[0]*len(k)
        for (u,v,m),b in zip(edges,choices): a[v if b else u]+=m
        ans+=tuple(a)==k
    return ans

def cap_gadget(m):
    if m<3:return [(0,1,m)],2
    v=list(range(2,2*m-2))
    a=[(0,v[0],2),(v[-1],1,2)]
    a += [(v[i],v[i+1],1 if i%2==0 else 2) for i in range(len(v)-1)]
    a += [(0,v[i],1) for i in range(1,len(v),2)]
    a += [(v[i],1,1) for i in range(0,len(v),2)]
    return a,len(v)+2

def packed(edges,k):
    assert all(m in (1,2) for _,_,m in edges)
    n=sum(m for _,_,m in edges); M=6**n; R=2*M+1
    state={tuple(0 for _ in k):1}
    factors=[]
    for u,v,m in edges:
        for Q in ([1] if m==1 else [2*(1+R*R)+R,2*(1+R*R)-R]):
            assert Q>0
            factors.append((u,v,1,Q))
            nxt=defaultdict(int)
            for a,p in state.items():
                for x,w in ((u,1),(v,Q)):
                    if a[x]<k[x]:
                        z=list(a); z[x]+=1; nxt[tuple(z)]+=p*w
            state=nxt
    Z=state.get(k,0)
    T=Z+M*sum(R**h for h in range(2*n+1))
    coeff=[T//R**h%R-M for h in range(2*n+1)]
    assert sum(a*R**h for h,a in enumerate(coeff))==Z
    assert sum((-1)**((h-1)//2)*coeff[h] for h in range(1,2*n+1,2))==0
    out=sum((-1)**(h//2)*coeff[h] for h in range(0,2*n+1,2))
    return out,factors

def dag(z,W,target):
    edges=[(z,(z,target,0))]
    old=(z,target,0)
    for i,bit in enumerate(bin(W)[3:],1):
        new=(z,target,i); a=(new,'a'); b=(new,'b')
        edges.extend([(old,a),(old,b),(a,new),(b,new)])
        if bit=='1': edges.append((z,new))
        old=new
    edges.append((old,target))
    paths={z:1}
    for x,y in edges: paths[y]=paths.get(y,0)+paths.get(x,0)
    assert paths[target]==W
    return edges

rng=random.Random(20261230)
cases=0; gadget_cases=0
for _ in range(120):
    vertices=rng.randrange(2,5); edges=[]
    for _ in range(rng.randrange(1,8)):
        u,v=rng.sample(range(vertices),2); edges.append((u,v,rng.randrange(1,3)))
    n=sum(m for _,_,m in edges)
    for _ in range(3):
        k=[0]*vertices
        for _ in range(n): k[rng.randrange(vertices)]+=1
        k=tuple(k)
        exact=arc_count(edges,k); recovered,factors=packed(edges,k)
        assert exact==recovered; cases+=1
        for j,(u,v,a,b) in enumerate(factors):
            dag(('src',j),a,u); dag(('src',j),b,v); gadget_cases+=2
# Enumerate capacities 1..5: private gadget admits exactly two states.
cap_cases=0
for m in range(1,6):
    arcs,n=cap_gadget(m); accepted=[]
    for bits in product((0,1),repeat=len(arcs)):
        d=[0]*n
        for (u,v,c),f in zip(arcs,bits): d[u]+=f*c; d[v]-=f*c
        if not any(d[2:]): accepted.append((d[0],d[1]))
    assert sorted(accepted)==[(0,0),(m,-m)]
    cap_cases+=1
world_cases=0
for a,b in ((1,1),(1,2),(2,1),(2,3),(3,2)):
    arcs=dag('s',a,'u')+dag('s',b,'v')
    for k in (0,1):
        count=0
        for bits in product((0,1),repeat=len(arcs)):
            div=defaultdict(int)
            for (u,v),f in zip(arcs,bits): div[u]+=f; div[v]-=f
            if div['s']==1 and div['u']==-k and div['v']==-(1-k) and all(val==0 for x,val in div.items() if x not in ('s','u','v')):
                count+=1
        assert count==(a if k else b); world_cases+=1
print(f'exact Gaussian packed coefficient cases {cases}; path-count gadgets {gadget_cases}; exhaustive capacity gadgets {cap_cases}; exhaustive unit-flow cases {world_cases}; all passed')
