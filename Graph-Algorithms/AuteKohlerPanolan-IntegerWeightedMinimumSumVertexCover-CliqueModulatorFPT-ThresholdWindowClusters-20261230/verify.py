"""Exact finite check of window decomposition; local regions enumerated directly."""
from itertools import permutations, product
from functools import lru_cache
import random

def objective(order,adj,w):
    p={x:i+1 for i,x in enumerate(order)}
    return sum(p[x]*w[x] for x in order)+sum(min(p[u],p[v]) for u in order for v in order if u<v and v in adj[u])

def check(adj,w,k):
    n=len(w); M=tuple(range(k)); Q=set(range(k,n)); sentinel=min(w[u] for u in Q)-2*k-1
    brute=min(objective(p,adj,w) for p in permutations(range(n)))
    best=None
    for mods in permutations(M):
        def score(u,j):return w[u]+sum(v in adj[u] for v in mods[j:])
        vals=sorted({w[u] for u in Q}|{sentinel},reverse=True)
        # Independent enumeration over all threshold sequences (not the FPT DP).
        for b in product(vals,repeat=k):
            if any(x<y for x,y in zip(b,b[1:])):continue
            clusters=[]; a=0
            for j in range(k-1):
                if b[j]-b[j+1]>3*k:
                    clusters.append((a,j,b[a],b[j]-k));a=j+1
            clusters.append((a,k-1,b[a],b[-1]-k))
            pre=set(); order=(); ok=True
            for a,z,U,L in clusters:
                H={u for u in Q if w[u]>U and score(u,a)<=U+k}
                D={u for u in Q if w[u]<L and score(u,z+1)>=L}
                R=H|D|{u for u in Q if L<=w[u]<=U}|set(mods[a:z+1])
                P=set(mods[:a])|{u for u in Q if w[u]>U and u not in H}
                S=set(range(n))-R-P
                assert not (R&P)
                assert pre<=P
                gap=P-pre
                assert not (gap&set(M))
                order+=tuple(sorted(gap,key=lambda u:(-score(u,a),u)))
                # Region brute optimum under its local blocks and forced sides.
                opt=None; regorder=None
                for p in permutations(R):
                    if tuple(u for u in p if u in M)!=mods[a:z+1]:continue
                    pos={u:j for j,u in enumerate(p)}
                    if any((w[u]>b[j] and pos[u]>pos[mods[j]]) or
                           (w[u]<b[j]-k and pos[u]<pos[mods[j]])
                           for u in R&Q for j in range(a,z+1)):continue
                    v=sum((len(P)+i+1)*(w[u]+len(adj[u]&S)+sum(x in adj[u] for x in p[i+1:])) for i,u in enumerate(p))
                    if opt is None or v<opt:opt=v;regorder=p
                if opt is None:ok=False;break
                order+=regorder;pre=P|R
            if not ok:continue
            gap=set(range(n))-pre
            assert not (gap&set(M))
            order+=tuple(sorted(gap,key=lambda u:(-score(u,k),u)))
            assert len(order)==n and len(set(order))==n
            cost=objective(order,adj,w)
            best=cost if best is None else min(best,cost)
    assert best==brute,(adj,w,k,best,brute)
rng=random.Random(20261230)
count=0
for k in (1,2,3):
    for _ in range(25):
        n=rng.randrange(k+1,8)
        adj=[set() for _ in range(n)]
        for u in range(n):
            for v in range(u+1,n):
                if (u>=k and v>=k) or rng.randrange(2):
                    adj[u].add(v);adj[v].add(u)
        w=[rng.choice([0,1,2,3,4,5,10,11,20,100]) for _ in range(n)]
        check(adj,w,k); count+=1
print(f'exact brute ordering vs threshold-region decomposition {count}; all passed')
# Independent local quadratic objective check including huge common baselines.
formula_cases=0
for _ in range(500):
    h=rng.randrange(1,5); m=rng.randrange(1,10); n=h+m
    adj=[set() for _ in range(n)]
    for u in range(n):
        for v in range(u+1,n):
            if (u>=h and v>=h) or rng.randrange(2):
                adj[u].add(v);adj[v].add(u)
    beta=rng.choice([0,1,10**12,10**16])
    w=[rng.randrange(10**13) for _ in range(h)]+[beta+rng.randrange(10) for _ in range(m)]
    b={v:rng.randrange(h+1) for v in range(h,n)}
    groups={}
    order=[]
    for j in range(h+1):
        a=[v for v in range(h,n) if b[v]==j]
        r=lambda v:w[v]-beta+sum(z in adj[v] for z in range(j,h))
        a.sort(key=lambda v:-r(v))
        for v in a:groups[j,r(v)]=groups.get((j,r(v)),0)+1
        order.extend(a)
        if j<h:order.append(j)
    total=objective(order,adj,w)
    ht=[sum(c for (i,r),c in groups.items() if i==j) for j in range(h+1)]
    q=[sum(ht[:j]) for j in range(h+1)]
    P={v:i+1 for i,v in enumerate(order)}
    f=0
    for (j,r),c in groups.items():
        f+=r*(c*(j+q[j]+sum(d for (i,s),d in groups.items() if i==j and s>r))+c*(c+1)//2)
    f+=beta*(n*(n+1)//2-sum(P[v] for v in range(h)))
    f+=sum(i*(m-i) for i in range(1,m+1))
    f+=sum(j*(m*ht[j]-q[j]*ht[j]-ht[j]*(ht[j]+1)//2) for j in range(h+1))
    f+=sum(P[v]*(w[v]+sum(P[u]>P[v] for u in adj[v])) for v in range(h))
    assert f==total
    formula_cases+=1
print(f'exact local normalized quadratic cost cases {formula_cases}; all passed')
