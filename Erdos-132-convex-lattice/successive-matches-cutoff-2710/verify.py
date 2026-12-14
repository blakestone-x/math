"""Rational margins and finite charging controls. No software dependencies."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, factorial

N = 10**8
h = F(".666")
u = h*N
H = F(".006")
root = F(8160)
assert F(2,3) - F(5,N) > h
assert root**2 <= u
phi = F(".927")
assert 1-(8*H+F(24,N))/h > phi
assert sum((8-j)**2 for j in range(1,8)) == 140
assert 8*phi > 2/h
assert h*(8*phi-2/h)**2/140 > F(".092")
q = H/h
T = 180
others = (8/u + F(4,T) + 2*T*T/(3*u)
          + (T+F(32,9))/root + F(11,9)**2*q)
rem = F(".091")-others
assert rem > 0 and rem**2 > 2/u + 2*q*q + 7/root
print("cyclic edge moment: lower > .092, upper < .091")

rho = F(".00744")
assert 464**3 <= N
assert ((rho-F(2,N))*464)**3 > F(162,4)
assert 4*rho + 72/(N*H) < F(".03")
assert F(".009")**3*N > 6**3//3
delta = F(".0008996")
assert F(".03")**2 - F(40,N) == delta
assert F(".06")**2 > 2*delta
print("off-center cap, witness budgets and optimized lag constant: OK")

def radial(s, a, c, target, drop=False):
    """B_s(a,c)>target by isolating the fractional power and cubing."""
    assert 1 <= s <= 8 and a >= H and c >= F(".06")
    d = 1 - F(".06")/c - target
    if not drop:
        d += delta/c**2
    assert d > 0 and (d/F(".009"))**3 > (s/(a*c))**2

starts = list(map(F, [".006",".008",".0102",".0125",".015"]))
for s, (a,b) in enumerate(zip(starts, starts[1:]), 1):
    c = h-2*b+a
    radial(s,a,c,(b-a+F(".00007"))/(a*c))
nexts = list(map(F, [".015",".255",".295",".325",".345"]))
assert starts[-1] == nexts[0]
for s, (a,b) in enumerate(zip(nexts, nexts[1:]), 5):
    k = 1 + F(2,s)
    for v in [a,b]:
        c = h-k*v
        assert 0 < k*v/c <= 2
        radial(s,v,c,(F(1,s)+F(".001"))/c,drop=True)
assert F(".255")/5 > F(".05")
tails = [
    (2,".008",[".05",".25",".45",".55",".57",".58"]),
    (3,".01",[".15",".35",".51",".56"]),
    (4,".025",[".20",".35",".45",".47",".485"]),
    (7,".036",[".255",".31",".35",".38",".40",".41"]),
]
tail_count = 0
for s, threshold, cuts in tails:
    y = F(threshold)
    cuts = list(map(F,cuts))
    for a,b in zip(cuts,cuts[1:]):
        assert a < b
        c = h-2*y-b
        radial(s,a,c,(y+F(".0001"))/(a*c))
        tail_count += 1
print("population tests: 4 increments, 8 concavity endpoints,",tail_count,"tail intervals")

C = F(".01132")
D = F(".0032")
cap = F("1.98")
assert C**3*N > 144
assert D*N*F(".008")**2 > 20
assert F("1.99")*(F(1,2)+F(1,N)) < 1
def basic(S,Z):
    d = cap - 2/S - D
    assert d > 0 and (d/C)**3 > (Z/S)**2

S8 = 3*nexts[1] + sum(nexts[2:])
assert S8 == F("1.73")
basic(S8,36/F(".036"))
vertices = 0
for k, tau, M, q in [
    (3, ".008",".56","5.5"),
    (4, ".01",".485","6.5"),
    (5, ".025",".41","5.5"),
    (6, ".036",".41","6"),
    (7, ".036",".41","6.5"),
]:
    t,M,q = map(F,(tau,M,q))
    assert k*t < M
    for l in range(1,k+1):
        x = [(M-(k-l)*t)/l]*l + [t]*(k-l)
        S = sum((k-i)*z for i,z in enumerate(x))
        Z = sum((i+1)/z for i,z in enumerate(x))
        assert (2+C*2*Z/(3*q))/S + D + C*q*q/3 < cap
        vertices += 1
print("ordinary tags: eight-shell test and",vertices,"simplex vertices < 1.98")

def upper_root(x,p):
    """Rational upper enclosure, denominator 10^6. No floating point."""
    g = 10**6
    a,b = 0,g
    assert x > 0
    while F(b,g)**p <= x:
        b *= 2
    while b-a > 1:
        m = (a+b)//2
        if F(m,g)**p <= x:
            a = m
        else:
            b = m
    assert F(a,g)**p <= x < F(b,g)**p
    return F(b,g)

def exterior(a,b,x,r):
    return 8/(a*x*N)+5*upper_root((1/a+1/x)**4/(15*b*r*N),5)

assert 17*F(".945")/2 >= 8 + F(31,N)
for l,h1 in [(F(".55"),F(".65")), (F(".65"),F(".945"))]:
    r = F(".999") - h1
    assert 1/l + exterior(l,l,l,r)/2 < cap
assert F(".58")-F(".55") == F(".03")
assert F(".58")/2 == F(".29")
assert F(".75")-F(".55") == F(".20")
assert F(".75")*F("1.5") == F("1.125")
basic(F("1.125"),3/F(".20"))
assert 1-F(1,N) >= F(".999")
tests = 0
for full, cuts in [(True,[".29",".30",".32",".35",".38",".42"]),
                   (False,[".42",".50",".55"])]:
    cuts = list(map(F,cuts))
    for l,h1 in zip(cuts,cuts[1:]):
        y = F(".58")-h1
        r = F(".999")-min(F(".75"),2*h1)
        if full:
            a,p,w = y,y**4,F(3,8)
            S = 2*l+F(".58")
            g = h1/(2*h1+F(".58"))
        else:
            a,p,w = l,l*l*y*y,F(2,9)
            S = 3*l
            g = F(1,3)
        assert 0 < g < F(1,2)
        val = 2/S+w*(D+C*upper_root(1/p,3))+2*g*(1-g)*exterior(a,y,l,r)
        assert val < cap
        tests += 1
print("exterior tags: 2 single-shell ranges, large pair and",tests,"mixed ranges < 1.98")

# Controls only: all partial gap bijections on a six-step window.
tests = 0
for k in range(7):
    for js in combinations(range(1,7),k):
        for ks in permutations(range(1,7),k):
            for t in [3,5,8,11,12,19]:
                score = sum(max(t-a-b,0) for a,b in zip(js,ks))
                assert 4*score <= t*t
                tests += 1
print("partial gap bijections:", tests)

# Integer tent sums in two and four dimensions, distinct gap vectors.
counts = []
for d in [2,4]:
    count = 0
    for t in range(1,19):
        score = 0
        for gaps in product(range(1,t+1), repeat=d):
            score += max(0,t-sum(gaps))
            count += 1
        assert score == comb(t,d+1)
        assert factorial(d+1)*score <= t**(d+1)
    counts.append(count)
print("integer lag vectors:", counts)

# For two circular cuts and either direction of travel, an ordered
# subsequence on a linear traversal crosses the two cuts at most twice.
checks = 0
for m in range(3,10):
    for a,b in combinations(range(m),2):
        side = [a <= i < b for i in range(m)]
        for start in range(m):
            for mask in range(1<<m):
                sub = [side[(start+j)%m] for j in range(m) if mask>>j & 1]
                crossings = sum(x != y for x,y in zip(sub,sub[1:]))
                assert crossings <= 2  # reversing leaves this unchanged
                checks += 1
print("cyclic two-cut controls:",checks)
