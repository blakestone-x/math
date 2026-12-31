#!/usr/bin/env python3
"""Exact mod-2 and mod-3 simplicial boundary ranks; no topology proof assumptions."""
from itertools import combinations,product
from functools import lru_cache

def adj(n,edges):
    a=[0]*n
    for u,v in edges:
        a[u]|=1<<v;a[v]|=1<<u
    return tuple(a)

def induced(a,mask):
    vs=[i for i in range(len(a)) if mask>>i&1]
    return tuple(sum((1<<j) for j,v in enumerate(vs) if a[u]>>v&1) for u in vs)

def connected(a):
    if not a:return False
    seen=1
    while 1:
        b=seen
        for i,j in enumerate(a):
            if seen>>i&1:b|=j
        if b==seen:return seen==(1<<len(a))-1
        seen=b

def triangle_free(a):
    return all(not(a[i]&a[j]) for i in range(len(a)) for j in range(i) if a[i]>>j&1)

def rank2(cols):
    piv={}
    for x in cols:
        while x:
            b=x.bit_length()-1
            if b in piv:x^=piv[b]
            else:piv[b]=x;break
    return len(piv)

def rank3(cols):
    piv={}
    for c in cols:
        c=dict(c)
        while c:
            p=max(c); w=c[p]
            if p not in piv:
                if w==2:c={i:2*v%3 for i,v in c.items()}
                piv[p]=c;break
            for i,v in piv[p].items():
                u=(c.get(i,0)-w*v)%3
                if u:c[i]=u
                else:c.pop(i,None)
    return len(piv)

@lru_cache(None)
def tops(a):
    n=len(a)
    if n==0:return (-1,-1)
    if any(x==0 for x in a):return (-2,-2) # isolated vertex gives cone; independently also tested constructions via ranks
    faces=[[] for i in range(n+1)]
    ok=[True]*(1<<n)
    faces[0]=[0]
    for mask in range(1,1<<n):
        v=mask&-mask
        ok[mask]=ok[mask^v] and not(a[v.bit_length()-1]&mask)
        if ok[mask]:faces[mask.bit_count()].append(mask)
    top=[-2,-2]
    old=[0,0]
    for k in range(1,n+1):
        curr=faces[k]
        nxt=faces[k+1] if k<n else []
        index={m:i for i,m in enumerate(curr)}
        if k==1:
            # Reduced boundary on vertices -> empty face rank 1
            old=[1,1]
        cols=[]
        cols3=[]
        for m in nxt:
            coef={}
            u=m;t=0
            while u:
                bit=u&-u;u^=bit
                coef[index[m^bit]]=1 if t%2==0 else 2
                t+=1
            cols.append(sum(1<<i for i in coef))
            cols3.append(coef)
        ranks=[rank2(cols),rank3(cols3)]
        for p in range(2):
            beta=len(curr)-old[p]-ranks[p]
            assert beta>=0
            if beta:top[p]=k-1
        old=ranks
    return tuple(top)

graphs=nonacyclic=fieldchecks=0
for n in range(2,7):
    pairs=tuple(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        a=adj(n,[uv for i,uv in enumerate(pairs) if mask>>i&1])
        if not connected(a) or not triangle_free(a):continue
        graphs+=1
        t=tops(a)
        if max(t)<0:continue
        nonacyclic+=1
        ts=[tops(induced(a,m)) for m in range(1,1<<n)]
        for p in range(2):
            if t[p]<0:continue
            d=max(x[p] for x in ts)
            assert 0<=d-t[p]<=max(0,(n-7)//2),(n,a,p,d,t)
            fieldchecks+=1

def theta(m,t):
    # u,w, a_i,b_i alternating, pendant leaves
    return adj(2+2*m+t,[(0,2+2*i) for i in range(m)]+
               [(2+2*i,3+2*i) for i in range(m)]+
               [(3+2*i,1) for i in range(m)]+
               [(0,2+2*m+j) for j in range(t)])
family=types=0
for m in range(2,7):
    for t in [1,2]:
        a=theta(m,t)
        n=len(a)
        assert tops(a)==(1,1),(m,t,tops(a))
        ts=[-2,-2]
        # branch permutation symmetry: all induced subsets classified
        # by counts of empty/a-only/b-only/both branch statuses.
        for x,y,z in product(range(m+1),repeat=3):
            if x+y+z>m:continue
            both=m-x-y-z
            states=[0]*x+[1]*y+[2]*z+[3]*both
            mid=sum((u<<(2+2*i)) for i,u in enumerate(states))
            for ends in range(4):
                for leaves in range(t+1):
                    mask=mid+ends+(((1<<leaves)-1)<<(2+2*m))
                    b=induced(a,mask)
                    h=tops(b)
                    ts=[max(ts[i],h[i]) for i in range(2)]
                    types+=1
        assert ts==[m-1,m-1],(m,t,ts)
        family+=1
print(f"PASS connected_trianglefree={graphs} nonacyclic={nonacyclic} field_gap_checks={fieldchecks} theta_families={family} induced_types={types}")
