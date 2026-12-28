"""Exact finite identities and inequalities for translation-packets.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

def rich():
    grid = list(product(range(3), range(3)))
    tests = sources = 0
    for mask in range(1, 1 << len(grid)):
        P = {x for i, x in enumerate(grid) if mask >> i & 1}
        n = len(P)
        translations = Counter((x-a, y-b) for x, y in P for a, b in P)
        for swap, s, t in product([0, 1], (-1, 1), (-1, 1)):
            V = {(x, y):(s*y,t*x) if swap else (s*x,t*y) for x, y in P}
            hits = {}
            for x, (u, v) in V.items():
                for a, b in P:
                    hits.setdefault((a-u,b-v),set()).add(x)
            for k in set(map(len, hits.values())):
                good = [h for h in hits if len(hits[h]) >= k]
                h = len(good)
                overlaps = 0
                at_least = set()
                for z,w in product(good,repeat=2):
                    count = len(hits[z] & hits[w])
                    delta = z[0]-w[0], z[1]-w[1]
                    assert count <= translations[delta]
                    overlaps += count
                    if 2*n*count >= k*k:
                        at_least.add(delta)
                assert n*overlaps >= k*k*h*h
                assert 2*n*n*len(at_least) >= k*k*h
                tests += 1
                sources += h*h
    print("Common-part families", tests, "map pairs", sources)

def rows():
    h = set(product(range(4),range(4)))
    shifts = [(1,0),(5,2),(3,5)]
    Y = {(i+a,j+b) for i,j in h for a,b in shifts}
    ordered = sorted(Y)
    pieces = [[] for a in shifts]
    for x in ordered:
        for i,(a,b) in enumerate(shifts):
            if (x[0]-a,x[1]-b) in h:
                pieces[i].append(x)
                break
    diff = {(a-c,b-d) for a,b in h for c,d in h}
    checks = 0
    for row in pieces:
        mult = Counter((x-a,y-b) for x,y in Y for a,b in row if (x,y)!=(a,b))
        assert len(mult) <= len(shifts)*len(diff)
        pins = sum(len({(x-a)**2+(y-b)**2 for x,y in Y if (x,y)!=(a,b)})
                   for a,b in row)
        for threshold in range(1,len(row)+1):
            keep = {x*x+y*y for (x,y),k in mult.items() if k>=threshold}
            deleted = sum(k for k in mult.values() if k<threshold)
            assert deleted <= len(mult)*(threshold-1)
            assert len(keep)*threshold <= pins
            checks += 1
    print("Row palette thresholds", checks)


def lifting():
    checks = 0
    # Evaluation (a,b,c) -> (a + rc, b + sc) has kernel (-r,-s,1).
    # The pivot is r up to sign. Eliminate a to keep two integer entries.
    for r,s in product((2,3,4),(-2,-1,0,1,2)):
        C = list(product(range(5),range(3),range(3)))
        original = [(a+r*c,b+s*c) for a,b,c in C]
        reduced = [(r*b-s*a,r*c+a) for a,b,c in C]
        forward, reverse = {}, {}
        for i, j in product(range(len(C)),repeat=2):
            lhs = tuple(a+b for a,b in zip(original[i],original[j]))
            rhs = tuple(a+b for a,b in zip(reduced[i],reduced[j]))
            assert forward.setdefault(lhs,rhs)==rhs
            assert reverse.setdefault(rhs,lhs)==lhs
            assert (rhs[1],(rhs[0]+s*rhs[1])//r)==lhs
            checks += 1
    print("Quotient map pair sums", checks)

def cover():
    cases = 0
    for H in combinations(range(-5,7),5):
        P = set(range(12))
        target_degrees = Counter(x+h for x in P for h in H if x+h in P)
        n = len(P)
        alpha = F(sum(target_degrees.values()),n*len(H))
        good = [y for y in target_degrees if 2*target_degrees[y]>=alpha*len(H)]
        assert 2*len(good) >= n*alpha
        k = int(4*n/(alpha*len(H)))+1
        missed = sum(F(n-target_degrees[y],n)**k for y in good)
        assert missed*4 <= len(good)
        cases += 1
    print("Translate covering experiments", cases)

def rates():
    checks = 0
    for j in range(1,31):
        b = F(j,20)
        for i in range(1,31):
            e = F(i,20)
            x = min(e/21,F(1,101))
            terms = (F(4,3)+5*x/3,F(3,2)-e/2+x,
                     F(3,4)+b/2-e/4+3*x/2,
                     (5*(F(3,2)+b-e/2)-12+x)/2)
            assert max(terms)<F(3,2)
            checks += 1
    assert 13*(3+36+36*30)<15000
    print("Strict exponent tests", checks)

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions are required")
    rich()
    rows()
    lifting()
    cover()
    rates()
    print("PASS")
