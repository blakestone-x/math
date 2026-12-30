"""Exact finite diagnostics; not the asymptotic proof."""
from itertools import permutations,combinations
from functools import lru_cache
from collections import Counter
from fractions import Fraction
from math import factorial
import random
rng=random.Random(2100)

def tours(n):
    for p in permutations(range(1,n)):
        p=(0,)+p
        yield tuple(zip(p,p[1:]+p[:1]))
def score(w,T):return sum(w[i][j] for i,j in T)
def sw(T,a,b):
    def f(x):return b if x==a else a if x==b else x
    return tuple((f(i),f(j)) for i,j in T)
def count(n,F):
    out={};inc={}
    for u,v in set(F):
        if u==v or u in out or v in inc:return 0
        out[u]=v;inc[v]=u
    for u in out:
        seen=set();v=u
        while v in out and v not in seen:seen.add(v);v=out[v]
        if v in seen:
            return int(len(seen)==n and len(out)==n)
    return factorial(n-len(out)-1)
def metrics(w):
    n=len(w);D={};E={}
    for a,b in combinations(range(n),2):
        Z=[x for x in range(n) if x not in (a,b)]
        D[a,b]=Fraction(sum(abs(w[a][r]-w[b][r]-w[a][s]+w[b][s]) for r,s in permutations(Z,2)),(n-2)*(n-3))
        E[a,b]=Fraction(sum(abs(w[r][a]-w[r][b]-w[s][a]+w[s][b]) for r,s in permutations(Z,2)),(n-2)*(n-3))
    return D,E
def median(x):return sorted(x)[len(x)//2]
def normalize(w,D,E):
    n=len(w)
    a=min(range(n),key=lambda i:sum(D[tuple(sorted((i,j)))]+E[tuple(sorted((i,j)))] for j in range(n) if j!=i))
    R0=sum(D[tuple(sorted((a,j)))] for j in range(n) if j!=a)
    C0=sum(E[tuple(sorted((a,j)))] for j in range(n) if j!=a)
    c={j:w[a][j] for j in range(n) if j!=a}
    r={i:median([w[i][j]-c[j] for j in range(n) if j not in (i,a)]) for i in range(n) if i!=a};r[a]=0
    S=sum(abs(w[i][j]-r[i]-c[j]) for i in range(n) for j in range(n) if i!=j and j!=a)
    assert S<=(n-2)*R0
    v=[w[i][a]-r[i] for i in range(n) if i!=a]
    T=sum(abs(x-y) for x,y in permutations(v,2))
    assert T<=(n-2)*C0+2*S
    c[a]=median(v)
    R=[[w[i][j]-r[i]-c[j] if i!=j else 0 for j in range(n)] for i in range(n)]
    assert sum(abs(w[i][a]-r[i]-c[a]) for i in range(n) if i!=a)<=C0+2*R0
    return R,sum(r.values())+sum(c.values())
def swap_checks():
    n=9;J=((0,1),(2,3),(4,5),(6,7))
    P={(0,1),(1,2),(3,4)}
    totaldesc=0; total=0
    for case in range(3):
        w=[[0 if i==j else rng.randrange(-9,10) for j in range(n)] for i in range(n)]
        if case==1:
            r=[rng.randrange(-30,31) for i in range(n)];c=[rng.randrange(-30,31) for i in range(n)]
            w=[[0 if i==j else r[i]+c[j]+(rng.randrange(-2,3) if rng.random()<.2 else 0) for j in range(n)] for i in range(n)]
        D,E=metrics(w);R,offset=normalize(w,D,E);absums=Counter();gsum=0;desc=Counter();cond=0
        for T in tours(n):
            v=score(w,T);assert score(R,T)==v-offset
            d={p:v-score(w,sw(T,*p)) for p in D}
            for p in D:absums[p]+=abs(d[p])
            # Positive greedy independent swaps; actual weight additivity.
            left={p for p in J if d[p]>0};chosen=[]
            g=sum(max(d[p],0) for p in J);gsum+=g
            while left:
                p=max(left,key=lambda p:d[p]);chosen.append(p);left.remove(p)
                left={q for q in left if not any((u in p and z in q) or (u in q and z in p) for u,z in T)}
            U=T
            for p in chosen:U=sw(U,*p)
            gain=sum(d[p] for p in chosen)
            assert score(w,U)==v-gain and 5*gain>=g
            if P<=set(T):
                cond+=1
                for a,b in J:
                    Dsc=frozenset((u,v) for u,v in T if u in (a,b) or v in (a,b))
                    desc[a,b,Dsc]+=1
            total+=1
        N=factorial(n-1)
        for p in D:assert 4*absums[p]>=N*(D[p]+E[p])
        assert 8*gsum>=N*sum(D[p]+E[p] for p in J)
        assert cond==count(n,P)
        for (a,b,F),got in desc.items():assert got==count(n,P|F);totaldesc+=1
    print('Directed tours checked for swap, normalization and gain:',total)
    print('Conditional incident-arc descriptor count identities:',totaldesc)
def forest_dp(w,t,colors):
    n=len(w);X=range(t,n);h=2*t
    A={(j,a):min((w[x][j] for x in X if colors[x-t]==a),default=10**9) for j in range(t) for a in range(h)}
    B={(i,a):min((w[i][x] for x in X if colors[x-t]==a),default=10**9) for i in range(t) for a in range(h)}
    C={(i,j,a):min((w[i][x]+w[x][j] for x in X if colors[x-t]==a),default=10**9)
       for i in range(t) for j in range(t) if i!=j for a in range(h)}
    states={(1<<i,i,1<<a):A[i,a] for i in range(t) for a in range(h) if A[i,a]<10**9}
    def put(k,v):
        if v<new.get(k,10**9):new[k]=v
    for _ in range(t-1):
        new={}
        for (S,i,U),v in states.items():
            for j in range(t):
                if S>>j&1:continue
                put((S|1<<j,j,U),v+w[i][j])
                for a in range(h):
                    if U>>a&1:continue
                    if C[i,j,a]<10**9:put((S|1<<j,j,U|1<<a),v+C[i,j,a])
                    if B[i,a]>=10**9:continue
                    for b in range(h):
                        if b!=a and not(U>>b&1) and A[j,b]<10**9:
                            put((S|1<<j,j,U|1<<a|1<<b),v+B[i,a]+A[j,b])
        states=new
    return min((v+B[i,a] for (S,i,U),v in states.items() for a in range(h) if not(U>>a&1) and B[i,a]<10**9),default=10**9)
def dp_checks():
    tested=0;cycs=0
    for t in (1,2,3):
        n=2*t+t+1 if t<3 else 9 # ensure |X|>=2t
        for _ in range(15):
            w=[[0 if i==j or i>=t and j>=t else rng.randrange(-7,8) for j in range(n)] for i in range(n)]
            # Pure zero X arcs; add disjoint positive arcs when B=n-2t>3.
            if n-2*t>3:
                xx=list(range(t,n));rng.shuffle(xx)
                for i,j in zip(xx[::2],xx[1::2]):w[i][j]=rng.randrange(1,4)
            opt=min(score(w,T) for T in tours(n))
            vals=[]
            for r in combinations(range(n-t),2*t):
                c=[0]*(n-t)
                for k,x in enumerate(r):c[x]=k
                vals.append(forest_dp(w,t,c))
            assert min(vals)==opt
            tested+=1;cycs+=factorial(n-1)
    print('Color-coded forest vs exact full tour optimum instances:',tested)
    print('Exhaustive optima tour evaluations:',cycs)
if __name__=='__main__':
    swap_checks();dp_checks();print('All exact finite diagnostic checks passed.')

