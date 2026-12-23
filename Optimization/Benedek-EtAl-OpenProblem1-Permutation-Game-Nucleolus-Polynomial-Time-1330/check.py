# Supplementary finite replay: independently brute coalition permutations and
# compare two-record and residue-layer dynamic programs at core payoffs.
import itertools, random
from fractions import Fraction as F
from math import lcm, comb
rng=random.Random(1330)
def best_dp(c,a,residue=None):
    n=len(a); best=None
    for s in range(n):
        state=[{} for _ in a]; state[s][0]=F(0)
        for _ in range(n):
            nxt=[{} for _ in a]
            for v,records in enumerate(state):
                for lab,cost in records.items():
                    for w in range(n):
                        if c[v][w] is None:continue
                        z=lab+a[v]
                        if residue is not None:z%=residue
                        val=cost+c[v][w]
                        if z not in nxt[w] or val<nxt[w][z]:nxt[w][z]=val
            if residue is None:
                nxt=[dict(sorted(d.items(),key=lambda z:z[1])[:2]) for d in nxt]
            for lab,val in nxt[s].items():
                if lab!=0 and (best is None or val<best):best=val
            state=nxt
    return best
def brute_values(u):
    n=len(u);out={}
    for mask in range(1<<n):
        S=[i for i in range(n) if mask>>i&1]
        best=max((sum((u[i][j] for i,j in zip(S,pi)),F(0)) for pi in itertools.permutations(S) if all(u[i][j] is not None for i,j in zip(S,pi))),default=None)
        assert best is not None
        out[mask]=best
    return out
num=0;cases=0;negative_edges=0
for n in range(2,8):
    for trial in range(35):
        p=[F(rng.randrange(-8,9),3) for _ in range(n)]
        # zero reduced costs on a full cyclic permutation ensure efficient x
        # while others nonnegative ensure core membership.
        pi=list(range(n));rng.shuffle(pi);succ={pi[i]:pi[(i+1)%n] for i in range(n)}
        x=[F(rng.randrange(32,46),3) for _ in range(n)]
        u=[[None]*n for _ in range(n)]
        for i in range(n):
            for j in range(n):
                if i==j:u[i][j]=F(0)
                elif j==succ[i] or rng.random()<0.65:
                    d=F(0) if j==succ[i] else F(rng.randrange(0,15),3)
                    u[i][j]=x[i]-(p[j]-p[i]+d)
                    assert u[i][j]>=0
        c=[[None if u[i][j] is None else x[i]-u[i][j] for j in range(n)] for i in range(n)]
        negative_edges+=sum(k is not None and k<0 for row in c for k in row)
        V=brute_values(u); assert V[(1<<n)-1]==sum(x)
        exc={mask:sum((x[i] for i in range(n) if mask>>i&1),F(0))-val for mask,val in V.items()}
        assert min(exc.values())>=0
        num+=1
        for tr in range(3):
            a=[rng.randint(-7,7) for _ in range(n)]
            if not any(a):a[0]=1
            expect=min(e for mask,e in exc.items() if sum(a[i] for i in range(n) if mask>>i&1)!=0)
            found=best_dp(c,a)
            assert expect==found,(a,expect,found)
            H=n*max(map(abs,a));m=2*H.bit_length()+4
            assert lcm(*range(1,m+1))>H
            candidates=[v for r in range(2,m+1) if (v:=best_dp(c,a,r)) is not None]
            assert expect==min(candidates)
            cases+=1
for m in range(2,101):
    L=lcm(*range(1,m+1))
    assert all(L%comb(m,j)==0 for j in range(m+1))
print("PASS", num,"core game instances,",cases,"exact nonzero coalition comparisons per method,",negative_edges,"negative directed arc costs; 99 lcm/binomial tests")
