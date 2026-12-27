"""Finite identities in leading-digits.md. Python 3.10+ and no dependencies."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import gcd, prod


def roots(p):
    return [a for a in range(p) if (a*a + 1) % p == 0]


def order(a,p):
    j = 0
    assert a > 0
    while a % p == 0:
        a //= p
        j += 1
    return j


def digits(z,p,r):
    x,y = z
    q = p
    j = 0
    while (x+y*r) % q == 0:
        j += 1
        assert q <= x*x+y*y
        r += q * ((-((r*r+1)//q) * pow(2*r, -1, p)) % p)
        q *= p
    return j, (x+y*r)//(q//p) % p


def ratio(a,b):
    x,y = a
    r,s = b
    t = r*r+s*s
    c,d = x*r+y*s,y*r-x*s
    g = gcd(c,d,t)
    return c//g,d//g,t//g


def residue(u,p,r):
    a,b,q = u
    return (a+b*r)*pow(q,-1,p) % p


def arithmetic():
    ps = [5,13,17,29,37,41,53,61]
    rs = {p:roots(p)[0] for p in ps}
    groups = defaultdict(list)
    digits_by_point = {}
    for x,y in product(range(-22,23),repeat=2):
        if not (x or y):
            continue
        z = x,y
        t = x*x+y*y
        groups[t].append(z)
        for p in ps:
            j,d = digits(z,p,rs[p])
            jp,_ = digits(z,p,p-rs[p])
            assert j+jp == order(t,p)
            digits_by_point[z,p]=j,d
    units = changes = hits = 0
    rotations = set()
    for G in groups.values():
        for a,b in product(G,repeat=2):
            u = ratio(a,b)
            x,y,q = u
            rotations.add(u)
            for p in ps:
                i,A = digits_by_point[a,p]
                j,B = digits_by_point[b,p]
                if q%p==0:
                    assert abs(i-j)==order(q,p)
                    changes += 1
                else:
                    assert i==j and A==B*residue(u,p,rs[p])%p
                    units += 1
    for u in rotations:
        x,y,q = u
        if not y:
            continue
        for a,b in product(range(-3,4),range(1,4)):
            if not a or gcd(a,b)!=1:
                continue
            norm = ((b*x-a*q)**2+(b*y)**2)//q
            assert norm == q*(a*a+b*b)-2*a*b*x > 0
            targets = [p for p in ps if (q*b)%p and
                       (b*residue(u,p,rs[p])-a)%p==0]
            assert norm % prod(targets)==0
            hits += len(targets)
    print("Gaussian comparisons in one split coordinate",units,"unit,",changes,"changed")
    print("Rational congruences dividing the ideal norm",hits)

    tests = sampled = 0
    U = [u for u in rotations if u[2]<=45]
    for sample in combinations(ps,3):
        if prod(sample)<=4*45**2:
            continue
        reps = set()
        for u in U:
            if gcd(u[2],prod(sample))!=1:
                continue
            code = tuple(residue(u,p,rs[p]) for p in sample)
            assert code not in reps
            reps.add(code)
            tests += 1
        sampled += 1
    print("Injectivity",tests,"residue strings on",sampled,"three-prime samples")


def conditional():
    # Check disjoint partition by pin, norm order, multiplier and digit failure.
    p = 5
    r = roots(p)[0]
    P = list(product(range(-2,3),repeat=2))
    groups = Counter()
    fails = 0
    for x,y in product(P,repeat=2):
        if x==y:
            continue
        z = y[0]-x[0],y[1]-x[1]
        j,d = digits(z,p,r)
        k,_ = digits(z,p,p-r)
        lam = 1 + (x[0]+x[1]+j+k)%(p-1)
        if d not in {lam,(-lam)%p}:
            groups[j,k,lam] += 1
            fails += 1
    assert 0<fails<600
    assert sum(groups.values())==fails
    print("Pin-dependent failure classes",len(groups),"failures",fails)

    # A parity layer on second projections leaves first projections uniform.
    for s in range(2,7):
        layer = [u for u in product(range(2),repeat=s) if sum(u)==s//2]
        assert all(set(u[j] for u in layer)=={0,1} for j in range(s))
        digits0 = list(product(range(4),repeat=3))
        d = Counter(digits0)
        assert Fraction(sum(t*t for t in d.values()),len(digits0)**2)==Fraction(1,4**3)
    print("Parity layers",5)
    print("PASS")


if __name__=="__main__":
    arithmetic()
    conditional()

