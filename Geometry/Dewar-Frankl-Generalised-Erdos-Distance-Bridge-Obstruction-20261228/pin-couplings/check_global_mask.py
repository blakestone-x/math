"""Finite calculations for global-mask.md. Assertions are required."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product, combinations
from math import gcd
from random import Random


def filtration():
    # Three descending primes. The conditional point on a line, and its
    # direction, can depend on the entire earlier history. Use the full
    # alphabet of first digits on every line.
    primes = (17, 13, 5)
    # At step j, the first axis of the line depends on the earlier sum.
    def state(history):
        return (sum(x*x for x in history) + 2*sum(history)) % 3

    words = list(product(*(range(p) for p in primes)))
    groups = defaultdict(list)
    for w in words:
        for j in range(len(w)):
            groups[w[:j]].append(w[j])
    for h, digits in groups.items():
        assert len(Counter(digits)) == primes[len(h)]
        assert len(set(Counter(digits).values())) == 1
    f = lambda w: (sum(x*x for x in w)+3*sum(w))%11
    g = lambda w: (sum(w)+w[-1]**2)%7
    sf = Counter()
    sg = Counter()
    for w in words:
        for i in range(len(w)+1):
            sf[w[:i]] += f(w)
            sg[w[:i]] += g(w)
    N = len(words)
    denom = 1
    for p in primes:
        denom *= p-1
    mass, total = 0, 0
    terms = [0]*len(primes)
    mismatches = 0
    correct = [g(w) for w in words]
    histories = [tuple(state(w[:j]) for j in range(3)) for w in words]
    for i, x in enumerate(words):
        a = f(x)
        hx = histories[i]
        for l, y in enumerate(words):
            hy = histories[l]
            # First side of pin: x-axis except for direction 1 (vertical).
            # Directions 0,1,2 are horizontal, vertical, and diagonal.
            num = 1
            prefix_denom = 1
            for j,p in enumerate(primes):
                incompatible = ((hx[j] != 1 and hy[j] == 1) or
                                (hx[j] == 1 and hy[j] == 0))
                if incompatible:
                    num_p = p-1
                    mismatches += 1
                else:
                    # The free digit of a diagonal is the same on both axes.
                    num_p = p if x[j] != y[j] else 0
                prefix_denom *= p-1
                change = num*(num_p-(p-1))
                if change:
                    terms[j] += (denom//prefix_denom)*change*sf[x[:j+1]]*sg[y[:j+1]]
                num *= num_p
            mass += num
            total += num*a*correct[l]
    assert mass == denom*N*N
    divisors = [13*5, 5, 1]
    assert total == denom*sf[()]*sg[()] + sum(
        Fraction(t,r*r) for t,r in zip(terms,divisors))
    print("History paths",N,"ordered pairs",N*N,"incompatible steps",mismatches)


def local():
    # Additive subgroup images with equal size and first projection.
    # Allow nontrivial slopes at p^2 as well as lines at p.
    tests = 0
    for p,k in ((3,2),(5,2),(7,1)):
        n = p**k
        G = list(product(range(n),repeat=2))
        groups = set()
        for x,y in G:
            groups.add(frozenset((x*t%n,y*t%n) for t in range(n)))
        groups.add(frozenset(G))
        if k==2:
            groups.add(frozenset((x,y) for x,y in G if x%p==0 and y%p==0))
        groups = sorted(groups,key=lambda v:(len(v),sorted(v)))
        for H,J in product(groups,repeat=2):
            if len(H)!=len(J) or len({x for x,y in H})!=len({x for x,y in J}):
                continue
            for r,b in product(range(1,k+1),range(1,p)):
                q = p**r
                a1 = b*pow(b-q,-1,n)%n
                a2 = q*pow(q-b,-1,n)%n
                counts = Counter(((a1*x+(1-a1)*u)%n,(a2*y+(1-a2)*v)%n)
                                 for x,y in H for u,v in J)
                assert len(set(counts.values()))==1 and len(counts)>=len(H)
                tests += 1
    print("Equal-depth subgroup images",tests)


def rotation_lists():
    tested = links = cases = 0
    rng = Random(604)
    for p,i,k in ((5,2,3),(13,5,2),(17,4,2),(41,9,2)):
        n = p**k
        for _ in range(5):
            C = rng.sample(range(n),min(n, 12))
            lis = set()
            def val(x):
                j = 0
                while x%p==0 and j<k:
                    j += 1
                    x //= p
                return j
            for a,b,c in product(C,repeat=3):
                j = val(b-a)
                if j==k or val(c-a)!=j:
                    continue
                lis.add(((c-a)//p**j)*pow((b-a)//p**j,-1,p)%p)
            assert len(lis)<=len(C)**3
            for u in range(1,n,min(7,n)):
                if u%p==0:
                    continue
                for x,y in product(C,repeat=2):
                    if x==y:
                        continue
                    z = (x+u*(y-x))%n
                    if z in C:
                        assert u%p in lis
                        links += 1
                    tested += 1
        for U in (4,8,16,32,64,128,256,512):
            counts = Counter()
            for a,b in product(range(-65,66),repeat=2):
                if gcd(a,b)!=1:
                    continue
                h = a*a+b*b
                q = h//gcd(h,2)
                if U<=q<2*U and q%p:
                    assert (a-i*b)%p
                    t = (a+i*b)*pow(a-i*b,-1,p)%p
                    assert t
                    counts[t] += 1
            assert all(v*p<=32*(U+p) for v in counts.values())
            cases += len(counts)
    print("Digit-list trials",tested,"preserved triples",links,
          "indexed angular counts",cases)


def projection_codes():
    # An image of F_3^3 on 6 split primes. All projections have equal
    # nonempty fibers, though any 3 independent digits determine the rest.
    primes = (5,13,17,29,37,41)
    C = [(a,b,c,(a+b)%3,(b+c)%3,(a+2*b+c)%3)
         for a,b,c in product(range(3),repeat=3)]
    S = [tuple(((i+i*i)%p,(i+2)%p) for i,p in zip(c,primes)) for c in C]
    assert len(set(S))==27
    tests = 0
    for j in range(7):
        for J in combinations(range(6),j):
            fib = Counter(tuple(w[i] for i in J) for w in S)
            assert len(set(fib.values()))==1
            tests += 1
    print("Coupled code projections",tests)


if __name__=="__main__":
    projection_codes()
    local()
    rotation_lists()
    filtration()
    print("PASS")

