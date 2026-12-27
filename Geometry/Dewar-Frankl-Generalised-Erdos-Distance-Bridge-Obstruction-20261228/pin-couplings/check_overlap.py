"""Finite checks for overlap.md. Python 3.10+ with no dependencies."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from random import Random


def order(a, p):
    j = 0
    assert a
    while a % p == 0:
        a //= p
        j += 1
    return j


def trees():
    """Residues are read least-significant digit first."""
    p,k = 5,3
    full = [a+p*b+p*p*c for a,b,c in product(range(3),range(2),range(2))]
    chain = branching = failures = witness_pairs = 0
    for size in range(3, len(full)+1):
        for points in combinations(full,size):
            # A child is heavy iff it contains >= 3 points.
            counts = [Counter(x%(p**j) for x in points) for j in range(k+1)]
            heavy = [{a for a,v in row.items() if v>=3} for row in counts]
            first = next((j for j in range(1,k+1) if len(heavy[j])>1),None)
            if first is not None:
                a,b = sorted(heavy[first])[:2]
                q = p**(first-1)
                assert (b-a)%q == 0
                digit = (b-a)//q % p
                assert digit
                pairs = [(x,y) for x,y in product(points,repeat=2)
                         if x%(q*p)==a and y%(q*p)==b]
                assert len(pairs)>=9
                for x,y in pairs:
                    assert order(y-x,p)==first-1 and (y-x)//q%p==digit
                branching += 1
                witness_pairs += len(pairs)
                continue
            chain += 1
            path = {x:max(j for j in range(k+1) if x%(p**j) in heavy[j])
                    for x in points}
            piece = {x:(path[x], x%(p**(path[x]+1))) for x in points}
            bad = 0
            for x,y in product(points,repeat=2):
                mismatch = x==y or order(y-x,p)!=min(path[x],path[y])
                assert mismatch==(piece[x]==piece[y])
                bad += mismatch
            assert bad==sum(v*v for v in Counter(piece.values()).values())
            assert bad<3*size
            failures += bad
    assert chain and branching
    print("trees",chain,"chains,",branching,"branching",
          witness_pairs,"digit witnesses,",failures,"same-piece pairs")


def overlap():
    """Use general success threshold gamma in place of eta/10."""
    random = Random(604)
    gamma = Fraction(1,5)
    checks = 0
    largest = 0
    for _ in range(40):
        weights = [random.randint(1,7) for _ in range(20)]
        total = sum(weights)
        def mass(indices):
            return Fraction(sum(weights[j] for j in indices),total)

        supports = []
        while len(supports)<12:
            s = set(random.sample(range(len(weights)),random.randint(3,7)))
            if mass(s)>=gamma:
                supports.append(s)
        # Indices 2r and 2r+1 are allowed to be opposite arms.
        edges = [(a,b) for a,b in combinations(range(12),2)
                 if a//2!=b//2 and mass(supports[a]&supports[b])>=gamma**2/2]
        masks = [(1<<a)|(1<<b) for a,b in edges]
        deg = Counter(x for e in edges for x in e)
        alpha = 0
        for mask in range(1,1<<12):
            if any(mask&e==e for e in masks):
                continue
            indices = [r for r in range(12) if mask>>r & 1]
            reps = list({r//2:r for r in indices}.values())
            s = len(reps)
            assert 2*s>=len(indices)
            f = [sum(j in supports[r] for r in reps) for j in range(len(weights))]
            m1 = Fraction(sum(a*b for a,b in zip(f,weights)),total)
            m2 = Fraction(sum(a*a*b for a,b in zip(f,weights)),total)
            assert (s*gamma)**2<=m1*m1<=m2<=s+s*(s-1)*gamma**2/2
            assert len(indices)<=4/gamma**2
            alpha = max(alpha,len(indices))
            checks += 1
        assert 12<=(max(deg.values(),default=0)+1)*alpha
        largest = max(largest,alpha)
    print("overlap graphs",40,"independent sets",checks,"max size",largest)


if __name__=="__main__":
    trees()
    overlap()
    print("PASS")

