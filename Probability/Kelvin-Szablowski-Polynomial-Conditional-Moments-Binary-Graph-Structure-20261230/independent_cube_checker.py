from itertools import product,combinations
from fractions import Fraction as F
from collections import deque

# Independently check all symmetric five-vertex sign configurations and all four-vertex slope configurations,
# using odds-edge consistency on a spanning cube rooted at all minus (not candidate C).
def trial(n, vals, den=12):
    es=list(combinations(range(n),2)); b=[[0]*n for _ in range(n)]
    for (i,j),v in zip(es,vals): b[i][j]=b[j][i]=v
    if any(sum(map(abs,row))>=den for row in b): return None
    N=1<<n; mass=[None]*N; mass[0]=F(1)
    for mask in range(1,N):
        j=(mask&-mask).bit_length()-1; prev=mask^(1<<j)
        r=sum(b[j][i]*(1 if prev>>i&1 else -1) for i in range(n))
        mass[mask]=mass[prev]*F(den+r,den-r)
    for mask in range(N):
        for j in range(n):
            if mask>>j&1: continue
            r=sum(b[j][i]*(1 if mask>>i&1 else -1) for i in range(n))
            if mass[mask|(1<<j)]*(den-r)!=mass[mask]*(den+r):return False
    adj=[{j for j in range(n) if b[i][j]}for i in range(n)]
    for i in range(n):
        if len(adj[i])>=3:
            assert all(adj[j]|{j}==adj[i]|{i} for j in adj[i])
    if n>=5 and all(len(x)==n-1 for x in adj):
        v=abs(b[0][1]); assert all(abs(b[i][j])==v for i,j in es)
        for c in (v,-v):
            t=[1]+[b[0][j]//c for j in range(1,n)]
            if all(b[i][j]==c*t[i]*t[j] for i,j in es):break
        else: raise AssertionError('not signed exchangeable')
    # directly verify conditional degree for every block and every output monomial via finite differences
    for obs in range(N):
        free=(N-1)^obs; os=[i for i in range(n)if obs>>i&1]; fs=[i for i in range(n)if free>>i&1]
        groups={p:[]for p in range(1<<len(os))}
        for x in range(N):
            p=sum((x>>i&1)<<k for k,i in enumerate(os))
            groups[p].append(x)
        for r in range(1,1<<len(fs)):
            fm=sum(1<<fs[k] for k in range(len(fs))if r>>k&1); deg=r.bit_count()
            v=[sum(mass[x]*(-1)**((fm&x).bit_count())for x in group)/sum(mass[x]for x in group)for group in groups.values()]
            for bit in range(len(os)):
              for p in range(len(v)):
                if p>>bit&1:v[p]-=v[p^(1<<bit)]
            assert all(x==0 for p,x in enumerate(v)if p.bit_count()>deg)
    return True
for n,options in [(4,(-2,-1,0,1,2)),(5,(-1,1))]:
    ntry=npass=nfail=nskip=0
    for vals in product(options,repeat=n*(n-1)//2):
        ntry+=1; r=trial(n,vals)
        if r is None:nskip+=1
        elif r:npass+=1
        else:nfail+=1
    print(n,ntry,npass,nfail,nskip,flush=True)
