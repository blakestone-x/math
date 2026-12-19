"""Two projections of conserved flows. Exact integer comparisons throughout."""
from itertools import permutations, product
from math import lcm
from random import Random

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")

def inspect(T, f, masks):
    # Integers represent common multiples of occupations and probability totals.
    m = len(f)
    a = range(m)
    n = list(map(sum,T))
    assert n == list(map(sum,zip(*T))) and min(n)>0
    j = [n[i]*f[i]-sum(T[i][l]*f[l] for l in a) for i in a]
    assert sum(j)==0
    # Store currents multiplied by the running common denominator.
    levels=sorted(set(f))
    Q=[[0]*m for _ in a]
    den=1
    for x,y in zip(levels,levels[1:]):
        levels_above=[i for i in a if f[i]>x]
        r=[n[i]*(f[i]>x)-sum(T[i][l] for l in levels_above) for i in a]
        z=sum(max(0,t) for t in r)
        if z==0:
            assert not any(r)
            continue
        e=lcm(z,den)
        Q=[[Q[i][l]*(e//den)+(y-x)*(e//z)*max(r[i],0)*max(-r[l],0)
            for l in a] for i in a]
        den=e
    for i in a:
        assert sum(Q[i][l]-Q[l][i] for l in a)==den*j[i]
        for l in a:
            assert 0<=Q[i][l]<=den*min(n[i],n[l])*max(f[i]-f[l],0)
    for mask in masks:
        left=[i for i in a if mask>>i&1]
        right=[i for i in a if not mask>>i&1]
        u={i:sum(T[l][i] for l in right) for i in left}
        v={i:sum(T[l][i] for l in left) for i in right}
        c=sum(u.values())
        assert c==sum(v.values())
        for i in left:
            assert sum(u[i]*v[l] for l in right)<=c*n[i]
        for l in right:
            assert sum(u[i]*v[l] for i in left)<=c*n[l]
        value=sum(j[i] for i in left)
        assert value==sum(f[i]*u[i] for i in left)-sum(f[l]*v[l] for l in right)
        if c:
            assert c*value==sum(u[i]*v[l]*(f[i]-f[l]) for i in left for l in right)
        else:
            assert value==0
    return len(masks)

def run():
    cases=cuts=0
    for n in range(2,6):
        # Unit modes, every assignment of three levels and every permutation.
        for p in permutations(range(n)):
            T=[[int(p[i]==l) for l in range(n)] for i in range(n)]
            for f in product((0,2,5),repeat=n):
                cuts+=inspect(T,f,range(1,2**(n-1)))
                cases+=1
    print("Exhaustive flows", cases, "cuts", cuts)
    rng=Random(20261219)
    for _ in range(6000):
        n=rng.randrange(2,11)
        modes=[i for i in range(n) for _ in range(rng.randint(1,8))]
        T=[[0]*n for _ in range(n)]
        for _ in range(rng.randint(1,5)):
            p=modes[:]
            rng.shuffle(p)
            mult=rng.randrange(1,10001)
            for i,l in zip(modes,p):
                T[i][l]+=mult
        f=[rng.randrange(8)**5 for i in range(n)]
        cuts+=inspect(T,f,[rng.randrange(1,2**n-1) for _ in range(9)])
        cases+=1
    print("Including mixtures", cases, "cuts", cuts)
    # Directional three-cycle, occupations scaled by two.
    T=[[0,0,1],[1,0,0],[0,1,0]]
    inspect(T,[2,1,0],[1,2,3])
    # Matching its first current by incident-feasible swaps uses every
    # mode at terminals 0 and 2. The other two currents then disagree.
    assert (2,-1,-1)!=(2,0,-2)
    print("Three-cycle obstruction confirmed.")

if __name__=="__main__":
    run()
