"""Exact finite diagnostics; abstract proof is independent of enumeration."""
from itertools import combinations
from collections import deque
from random import Random

def comps(N,s):
    ans=[]
    while s:
        q=r=s&-s
        while q:
            b=q&-q;q^=b
            u=N[b.bit_length()-1]&s&~r
            r|=u;q|=u
        ans.append(r);s^=r
    return ans

def radius(N,s,tau):
    n=len(N);full=(1<<n)-1
    U=[(c,0) for c in comps(N,full^s)]+[(c,1) for c in comps(N,s)]
    H=[set() for _ in U]
    for i,(c,_) in enumerate(U):
        for j,(d,_) in enumerate(U):
            if c!=d and any(N[a]&d for a in range(n) if c>>a&1):H[i].add(j)
    best=n+1
    for i,(_,col) in enumerate(U):
        ds={i:0};q=deque([i])
        while q:
            a=q.popleft()
            for b in H[a]:
                if b not in ds:ds[b]=ds[a]+1;q.append(b)
        assert len(ds)==len(U)
        e=max(ds.values());best=min(best,e+int((col^(e%2))!=tau))
    return best

def mono_test():
    tot=0
    for n in range(1,6):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            N=[0]*n
            for k,(a,b) in enumerate(E):
                if mask>>k&1:N[a]|=1<<b;N[b]|=1<<a
            full=(1<<n)-1
            if len(comps(N,full))!=1:continue
            conn=[len(comps(N,s))==1 for s in range(1<<n)]
            adj=[[] for _ in range(1<<n)]
            for s in range(1<<n):
                for t in range(1<<n):
                    d=s^t
                    if conn[d] and s&d in (0,d):adj[s].append(t)
            for tau in (0,1):
                dst=full if tau else 0;dist={dst:0};Q=deque([dst])
                while Q:
                    s=Q.popleft()
                    for t in adj[s]:
                        if t not in dist:dist[t]=dist[s]+1;Q.append(t)
                for s in range(1<<n):
                    assert radius(N,s,tau)==dist[s]
                    tot+=1
    return tot

def twomove(N,E,I,J):
    full=(1<<len(N))-1
    if len(comps(N,I^J))<=2:return True
    for up in (True,False):
        U=full^(I|J) if up else I&J
        D=[J&~I,I&~J] if up else [I&~J,J&~I]
        req=E if up else [(b,a) for a,b in E]
        roots=[[1<<i for i in range(len(N)) if (D[j]|U)>>i&1] for j in range(2)]
        for r0 in roots[0]:
            for r1 in roots[1]:
                K=U
                while True:
                    old=K
                    for low,high in req:
                        if K>>high&1 and U>>low&1 and not K>>low&1:K&=~(1<<high)
                    for d,r in zip(D,(r0,r1)):
                        z=next((c for c in comps(N,d|K) if c&r),0)
                        if not z or d&~z:break
                        K&=z
                    else:
                        if K==old:return True
                        continue
                    break
    return False

def ideal_test():
    rng=Random(571);tot=0
    for n,m,masks in [(2,3,range(1<<6)),(3,3,rng.sample(range(1<<9),64))]:
        for mask in masks:
            E=[(a,n+b) for a in range(n) for b in range(m) if mask>>(a*m+b)&1]
            N=[0]*(n+m)
            for a,b in E:N[a]|=1<<b;N[b]|=1<<a
            ideals=[s for s in range(1<<(n+m)) if all(not(s>>b&1) or s>>a&1 for a,b in E)]
            adj={s:{t for t in ideals if len(comps(N,s^t))==1} for s in ideals}
            for I,J in combinations(ideals,2):
                exact=J in adj[I] or bool(adj[I]&adj[J])
                assert twomove(N,E,I,J)==exact,(E,I,J)
                tot+=1
    return tot

if __name__=='__main__':
    print('binary flood prescribed-color comparisons:',mono_test())
    print('two-move ideal endpoint comparisons:',ideal_test())
