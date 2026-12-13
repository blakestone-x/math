"""Independent exact lattice replay for the eight-coordinate obstruction.

No external data or dependencies. Every support is signed, including both
endpoints of every antipodal pair. Python 3, assertions required.
"""
from collections import Counter
from itertools import combinations_with_replacement, product


def check():
    # A single cube generates all five shells. 50 squared exceeds all of them.
    shells = (32, 33, 441, 2466, 2467)
    assert 50*50 > max(shells)
    lattice = {s: set() for s in shells}
    for x,y,z in product(range(-49,50), repeat=3):
        s = x*x+y*y+z*z
        if s in lattice:
            lattice[s].add((x,y,z))
    P,D,A,Q,B = [lattice[s] for s in shells]
    sizes = [len(lattice[s]) for s in shells]
    print("signed shell sizes", sizes)
    assert sizes == [12,48,270,720,168]

    def plus(a,b):
        return a[0]+b[0], a[1]+b[1], a[2]+b[2]

    def twice(a):
        return plus(a,a)

    def pattern(a):
        return tuple(sorted(map(abs,a)))

    def chord_centers(upper, lower):
        # Map each allowed lower center to all possible upper endpoints.
        out = {}
        for u,v in combinations_with_replacement(sorted(upper), 2):
            x,y,z = plus(u,v)
            if (x|y|z)&1:
                continue
            p = x//2,y//2,z//2
            if p in lower:
                out.setdefault(p,set()).update([u,v])
        return out

    def disjoint_differences(left,right):
        # Equivalent to uniqueness of every cross sum.
        return len({plus(a,b) for a,b in product(left,right)})==len(left)*len(right)

    # Pure K. A may use the union of both midpoint sets simultaneously.
    AQ, AB = chord_centers(Q,A), chord_centers(B,A)
    allowed_A = set(AQ)|set(AB)
    print("A midpoint sizes Q B union", len(AQ),len(AB),len(allowed_A))
    assert (len(AQ),len(AB),len(allowed_A))==(30,54,78)
    assert set(AQ)=={a for a in A if pattern(a) in {(0,0,21),(7,14,14)}}
    assert set(AB)=={a for a in A if pattern(a) in {(0,0,21),(6,9,18)}}
    assert disjoint_differences(P,allowed_A)
    assert disjoint_differences(P,AB)
    print("unique P + allowed A sums",len(P)*len(allowed_A))
    # Lower doubled D frequencies cannot come from A or B.
    DA, DB, DQ = chord_centers(A,D),chord_centers(B,D),chord_centers(Q,D)
    assert not DA and not DB and set(DQ)==D
    endpoints = set().union(*DQ.values())
    print("D centers A B Q and Q endpoints", len(DA),len(DB),len(DQ),len(endpoints))
    print("Q endpoint types",sorted(Counter(map(pattern,endpoints)).items()))
    assert endpoints=={q for q in Q if pattern(q) in
                       {(9,9,48),(13,19,44),(21,27,36),(28,29,29)}}
    assert disjoint_differences(P,endpoints)
    count_PQ = Counter(plus(p,q) for p,q in product(P,Q))
    assert all(count_PQ[plus(p,q)]==1 for p,q in product(P,endpoints))
    print("unique P + Q endpoint sums in full P + Q",len(P)*len(endpoints))
    assert not chord_centers(B,P)
    print("P centers B",0)

    # Residual K. At a norm defect, only a Q midpoint of B can work.
    QB = chord_centers(B,Q)
    assert set(QB)=={p for p in Q if pattern(p)==(0,21,45)}
    assert len(QB)==24
    for p, ends in QB.items():
        axis = p.index(0)
        assert ends=={tuple(x+(j==axis)*sgn for j,x in enumerate(p)) for sgn in [-1,1]}
    print("Q centers B and endpoint count per center", len(QB),sorted(set(map(len,QB.values()))))

    # By signed coordinate permutation take the offset e=(1,0,0).
    e = (1,0,0)
    X = {b for b in B if b[0]==1}
    assert len(X)==8
    assert chord_centers(B,{e})=={e:X}
    count_BB = Counter(plus(x,y) for x,y in combinations_with_replacement(sorted(B),2))
    assert count_BB[twice(e)]==4
    mixed = [plus(x,y) for x,y in combinations_with_replacement(sorted(X),2)
             if x!=y and plus(x,y)!=twice(e)]
    assert len(mixed)==24 and all(count_BB[m]==1 for m in mixed)
    print("B unordered pairs at 2e and unique mixed sums",count_BB[twice(e)],len(mixed))

    # Uniqueness against the FULL B shell, not just X.
    count_PB = Counter(plus(p,b) for p,b in product(P,B))
    count_DB = Counter(plus(d,b) for d,b in product(D,B))
    assert all(count_PB[plus(p,x)]==1 for p,x in product(P,X))
    print("unique P + X sums in full P + B",len(P)*len(X))
    collisions = Counter(d[0] for d,x in product(D,X) if count_DB[plus(d,x)]>1)
    assert collisions==Counter({-1:32,4:16})
    print("nonunique D + X sums by first coordinate of d",sorted(collisions.items()))
    for x in X:
        details = Counter((d[0],count_DB[plus(d,x)]) for d in D if count_DB[plus(d,x)]>1)
        assert details==Counter({(-1,2):4,(4,2):2})
    for d in D:
        assert any(all(count_DB[plus(v,x)]==1 for x in X)
                   for v in (d,tuple(-i for i in d)))
    print("D lines with a sign giving all unique sums",len(D)//2)
    print("PASS")


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Assertions are required. Run without -O.")
    check()
