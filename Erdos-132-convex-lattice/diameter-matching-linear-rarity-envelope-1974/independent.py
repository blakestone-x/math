"""Independent 1974 finite graph and critical threshold stress. No input files."""
from itertools import combinations
from collections import Counter

def scan(n, report):
    # All simple spanning families, not assuming the fan-word encoding.
    edges=list(combinations(range(n),2))
    masks=[(1<<i)|(1<<j) for i,j in edges]
    crossed=[]
    for k,(a,b) in enumerate(edges):
        crossed.append(sum(1<<h for h,(c,d) in enumerate(edges) if h>k and
            (masks[k]&masks[h] or ((a<c<b) != (a<d<b)))))
    cuts=[]
    for x in range(n):
        perm=[(x+i)%n for i in range(n)]
        for y in range(1,n):
            left=set(perm[:y])
            cuts.append(sum(1<<k for k,(i,j) in enumerate(edges) if
                            (i in left) != (j in left)))
    def recurse(opts,used,pts):
        if pts==(1<<n)-1:
            assert used.bit_count()<=n
            if used.bit_count()<n:
                assert any(used&~cut==0 for cut in cuts)
                report['forest']+=1
            else:
                fan=[set() for _ in range(n)]
                for l,(a,b) in enumerate(edges):
                    if used>>l&1:
                        fan[a].add(b)
                        fan[b].add(a)
                # Core by leaf peeling; not fan-word or interior removal.
                active=set(range(n))
                while (p:=next((k for k in active if len(fan[k]&active)<=1),None)) is not None:
                    active.remove(p)
                report['cyclic']+=1
                assert len(active)>=3
                report['deleted']+=n-len(active)
                for t in set(range(n))-active:
                    assert len(fan[t])==1 and fan[t]<=active
                for t in active:
                    key=lambda v:(v-t)%n
                    F=sorted(fan[t],key=key)
                    assert fan[t]&active == {F[0],F[-1]} and len(fan[t]&active)==2
                    for v in fan[t]&active:
                        x={(t+i)%n for i in range(1,key(v))}
                        y=set(range(n))-{t,v}-x
                        assert bool(x&fan[t]) ^ bool(y&fan[t])
                        if x&fan[t]: y.add(t)
                        else: x.add(t)
                        for arc in x,y:
                            assert arc and all(not (fan[z]&arc) for z in arc)
                            assert sum((z+1)%n not in arc for z in arc)==1
                        report['seams']+=1
        while opts:
            bit=opts&-opts
            opts-=bit
            k=bit.bit_length()-1
            recurse(opts&crossed[k],used|bit,pts|masks[k])
    recurse((1<<len(edges))-1,0,0)
C=Counter()
for n in range(3,11):
    scan(n,C)
print(dict(C))
G=Counter()
def ceildiv(a,b):return -(-a//b)
for nu in range(1,72):
    for r in range(1,77):
        low=max(85*nu+32*r,68*nu+224*r)
        def hiL(n,d):
            return r+(n*(n-1)//2-r+1-d)//(n+1)
        for n in [low,low+1]:
            assert 17*ceildiv(n-5*nu+1,2)-16*hiL(n,nu)>=31
            G['two-block']+=1
        for h in range(3,2*nu+2):
            crossover=ceildiv(408*h*nu,6*h-119) if h>=20 else None
            for n in [low,low+1]+([] if crossover is None else
                [m for m in range(crossover-1,crossover+2) if m>=low]):
                if h*6*(n-68*nu)>=119*n:
                    u=ceildiv((n-2*h+1)*(h-1),2*h)
                    assert 17*u-16*hiL(n,h)>=31
                    G['long-cycle']+=1
                else:
                    assert ceildiv(n-2*h+1,h)-1>=r
                    assert 6*h*r+3*h+(3*r+5)*(h-1)<n
                    G['short-cycle']+=1
print(dict(G))
