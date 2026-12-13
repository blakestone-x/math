"""Exact finite checks for the cluster-family construction (Python 3).

The estimates on smooth cycles, weak convergence and singularity are analytic.
This checks discrete mass transfers, a nonconvex itinerary and inverse ranks.
"""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict


def mean(law):
    assert sum(p for y, p in law) == 1
    assert all(p > 0 for y, p in law)
    return sum(y*p for y, p in law)


def clipped_cost(first, second):
    # Use the same uniform variable to couple the two quantiles. This gives
    # an upper bound on bounded-Lipschitz distance, not an optimality claim.
    one, two = sorted(first, reverse=True), sorted(second, reverse=True)
    total = F(0)
    while one and two:
        x, p = one.pop()
        y, q = two.pop()
        t = min(p, q)
        total += t*min(2, abs(x-y))
        if p > t:
            one.append((x,p-t))
        if q > t:
            two.append((y,q-t))
    assert not one and not two
    return total


def cycle(law, A, B, R, gamma=F(1,2)):
    assert mean(law) <= gamma
    if B is not None:
        assert mean(law) == gamma
    R = F(R)
    top = B if B is not None else R
    counts, costs = defaultdict(F), defaultdict(F)
    for x, p in law:
        y = min(x,R/2) if B is None else x
        i = (R*y).__floor__()
        counts[i] += p
        costs[i] += p*y
    data = [(costs[i]/p,p) for i,p in counts.items()]
    m = mean(data)
    if m < gamma:
        w = (gamma-m)/(R-m)
        data = [(x,(1-w)*p) for x,p in data]+[(R,w)]
    assert mean(data) == gamma
    step = 1/R**3
    data = [(x,(1-2*step)*p) for x,p in data]+[(A,step),(top,step)]
    e = mean(data)-gamma
    assert abs(e) <= 2/R**2
    data = [((1-1/R)*(x-e)+gamma/R,p) for x,p in data]
    assert mean(data) == gamma
    assert min(x for x,p in data) >= gamma/(2*R)
    assert min(x for x,p in data) >= A-2/R**2
    assert max(x for x,p in data) <= top+2/R**2
    joins = [(gamma,step)]
    data = joins + [(x,p*(1-2*step)) for x,p in data] + joins
    assert mean(data) == gamma
    assert abs(data[-3][0]-A) <= 1/R
    assert abs(data[-2][0]-top) <= (1/R if B is not None else 1)
    assert min(data[-2][1],data[-3][1])-2/R**8 >= step/3
    assert clipped_cost(law,data) <= 12/R
    return m < gamma


def transfer_tests():
    checks = restores = clipped = 0
    gamma = F(1, 2)
    sites = [F(0),F(1,7),F(7,16),gamma,F(2,3),F(1)]
    laws = []
    for w in product(range(3), repeat=len(sites)):
        if not sum(w):
            continue
        law = [(x,F(i,sum(w))) for x,i in zip(sites,w) if i]
        if mean(law) <= gamma:
            laws.append(law)
    # Include exact boundary, missing-mass and far-atom cases, with no
    # assumptions about the minimal target probabilities.
    for k in (12, 100, 10000):
        laws.append([(F(0),1-gamma/k),(F(k),gamma/k)])
    for R in (12,21,51,100):
        for law in laws:
            A = min(x for x,p in law)
            for endpoint in {A,F(0)}:
                restores += int(cycle(law,endpoint,None,R))
                checks += 1
            if max(x for x,p in law)>F(R,2):
                clipped += 1
            if mean(law) == gamma and max(x for x,p in law)<=1:
                for B in {max(x for x,p in law),F(1)}:
                    assert not cycle(law,A,B,R)
                    checks += 1
    print("exact mean cycles and endpoint plateaux:", checks)
    print("mean-restoring corrections:", restores, "far clips:", clipped)


def itinerary():
    # A triangle boundary (not its convex hull) in mixtures of three
    # probability laws of common mean 1/2 on disjoint supports.
    def distance(x,y):
        return sum(abs(p-q) for p,q in zip(x,y))
    start = (F(1),F(0),F(0))
    targets = [start]
    for res in range(1,16):
        for i in range(3):
            for j in range(1,res+1):
                x = [F(0)]*3
                x[i],x[(i+1)%3] = 1-F(j,res),F(j,res)
                assert sum(x) == 1 and min(x) == 0
                assert distance(x,targets[-1]) == F(2,res)
                targets.append(tuple(x))
    # Exact doubling-block model for the prefix weighting estimate:
    # early mass <=2^-H; the H latest targets differ by <=H*largest step.
    avg = start
    checked = 0
    for k,t in enumerate(targets[1:],1):
        avg = tuple((p+q)/2 for p,q in zip(avg,t))
        for H in (1,2,3,8,12):
            if H > k:
                continue
            jump = max(distance(targets[j],targets[j-1])
                       for j in range(k-H+1,k+1))
            assert distance(avg,t) <= F(2,2**H)+H*jump
            checked += 1
    print("nonconvex edge traversal:",len(targets)-1,"prefix estimates:",checked)


def inverse_ranks():
    checks = 0
    for k in (2,3,5,7):
        for j in range(3,13):
            v = [F(1,(j+i)**k) for i in range(9)]
            g = [F(j+i)+F((-1)**i,4) for i in range(9)]
            assert all(x<y for x,y in zip(g,g[1:]))
            atoms = [(1/z,(w-u)*z) for z,w,u in zip(g,v,v[1:]+[F(0)])]
            assert sum(p for t,p in atoms)<1
            for i,(t,p) in enumerate(atoms):
                m = sum(x*mass for x,mass in atoms if x<=t)
                assert m == v[i]
                lo = m-t*p
                for weight in (F(1),F(1,2),F(1,1000)):
                    rank = lo+weight*t*p
                    y = min(a for a,_ in atoms
                            if sum(x*mass for x,mass in atoms if x<=a)>=rank)
                    assert t==y
                    assert sum(q for x,q in atoms if x<t)+weight*p == (
                        sum(g[l]*(v[l]-(v[l+1] if l+1<len(v) else 0))
                            for l in range(i+1,len(v)))+(rank-lo)*g[i])
                    checks += 1
    print("generalized inverse and weighted-rank splits:",checks)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    transfer_tests()
    itinerary()
    inverse_ranks()
    print("PASS: finite diagnostics only")
