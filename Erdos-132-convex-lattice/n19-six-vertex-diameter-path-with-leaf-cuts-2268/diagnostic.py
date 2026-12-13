"""Independent checks for 2268. Exact rational and quadratic arithmetic."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb

if not __debug__:
    raise RuntimeError("Assertions required")


def pair(a, b):
    return tuple(sorted((a, b)))


def crosses(order, edge, other):
    u, v = sorted(order.index(t) for t in edge)
    return sum(u < order.index(t) < v for t in other) == 1


for pivot in (2, 3):
    diameter = {(k, k + 1) for k in range(1, 6)} | {(pivot, 7)}
    first = {1, 3, 5} | ({7} if pivot == 2 else set())
    second = set(range(1, 8)) - first
    total = canonical = 0
    for left in permutations(first):
        for right in permutations(second):
            cyc = left + right
            if any(not crosses(cyc, e, f) for e, f in combinations(diameter, 2)
                   if set(e).isdisjoint(f)):
                continue
            total += 1
            fan = sorted((pivot - 1, 7, pivot + 1), key=cyc.index)
            if fan[1] != 7:
                assert pivot == 2 and fan[1] == 1
                continue
            canonical += 1
            marks = set()
            for a in first:
                for b in second:
                    e = pair(a, b)
                    if e in diameter:
                        continue
                    for f in diameter:
                        if not set(e).isdisjoint(f) or crosses(cyc, e, f):
                            continue
                        x, y, z, w = sorted(e + f, key=cyc.index)
                        if pair(x, z) not in diameter or pair(y, w) not in diameter:
                            break
                    else:
                        marks.add(e)
            expected = ({(4, 7), (2, 5), (3, 6)} if pivot == 2
                        else {(1, 7), (5, 7), (3, 6)})
            assert marks == expected
    assert canonical == 2 and total == (4 if pivot == 2 else 2)
    print("Fan pivot, orders, canonical, mark candidates:", pivot, total, canonical, sorted(expected))


def orders(n):
    """All weak orders by inserting the last coordinate at or between old levels."""
    if n == 1:
        yield (0,)
        return
    for old in orders(n - 1):
        for t in range(max(old) + 1):
            yield old + (t,)
        for t in range(max(old) + 2):
            yield tuple(x + (x >= t) for x in old) + (t,)


for pivot in (2, 3):
    counts = {}
    for s, u, v, a, b, c in orders(6):
        if min(s-u, s-v) <= 0:
            continue
        if pivot == 2:
            T = (s, a, b, c)
            hinges = ((v, a), (a, b), (b, c))
        else:
            T = (a, s, b, c)
            hinges = ((a, u), (v, b), (b, c))
        # Every marked pair must be minimal, and a tie in both
        # coordinates forces the same mark status.
        pairs = [pair(i,j) for i,j in hinges]
        minima = [(i,j) for i,j in pairs
                  if not any(x <= i and y <= j and x+y < i+j for x,y in pairs)]
        for sel in [*combinations(range(4), 3), (0,1,2,3)]:
            if len({T[k] for k in sel}) != 1:
                continue
            x = T[sel[0]]
            if pivot == 3 and len(sel) == 3 and max(T) > x:
                continue
            if len(minima) < 6 - len(sel):
                continue
            if pivot == 2:
                assert T[1] == T[3] == x and T[2] == v and len(sel) == 3
                assert (v == x and sel == (1,2,3)) or (v < x and sel == (0,1,3))
                key = "equal" if v == x else "unequal"
            else:
                assert T[:3] == (x,x,x) and u == v
                assert len(sel) == 4 or (sel == (0,1,2) and T[-1] < x)
                key = "bisected"
            counts[key] = counts.get(key, 0) + 1
    assert set(counts) == ({"equal","unequal"} if pivot == 2 else {"bisected"})
    print("Minimal hinge classes:", pivot, sorted(counts.items()))


# Diameter-scaled coordinates. Points are (constant, coefficient) in
# M = m/D, with two rational vector coefficients. M^2 = 2*C*M - h.
Z = F(0), F(0)
E = F(1), F(0)


def sub(u,v):
    return u[0]-v[0], u[1]-v[1]


def mul(u,v):
    return u[0]*v[0]-u[1]*v[1], u[0]*v[1]+u[1]*v[0]


def dot(u,v):
    return u[0]*v[0]+u[1]*v[1]


def ray(k):
    t = F(k, 512)
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)


def sign(a,b):
    # a+b*M = a+b*C - b*sqrt(C^2-h)
    d = a + b*C
    if b == 0:
        return (d > 0) - (d < 0)
    if b < 0:
        return -sign(-a,-b)
    if d <= 0:
        return -1
    t = d*d-b*b*(C*C-h)
    return (t > 0) - (t < 0)


def square(P,Q):
    a,b = sub(P[0],Q[0]), sub(P[1],Q[1])
    return dot(a,a)-h*dot(b,b), 2*(dot(a,b)+C*dot(b,b))


def below(P,Q):
    return sign(Q[0]-P[0],Q[1]-P[1]) == 1


checks = [0,0,0]
for k in range(1,37):
    X4 = ray(k)                         # angle x/4
    X2 = mul(X4,X4)
    X = mul(X2,X2)
    C = X2[0]
    for ell in range(k+1):
        central = ell == 0
        Y2 = X2 if central else mul(ray(ell),ray(ell))
        Y = mul(Y2,Y2)
        XY = mul(X,Y)
        XXY = mul(X,XY)
        V = [None,(Z,Z),(E,Z)]
        for a in (X, sub(Z,XY), XXY, sub(Z,mul(XY,XY))):
            V.append((sub(V[-1][0],a),Z))
        if central:
            L = sub(V[3][0],sub(Z,mul(X,X2))),Z
            A = sub(V[1][0],L[0])
        else:
            A = sub(V[1][0],V[4][0])
        h = 1-dot(A,A)
        cap = F('1.14') if central else F('1.156')
        if not (0 < h < 1-1/cap**2 and C*C > h):
            continue
        unit = 1-h, F(0)
        if not below(square(V[1],V[5]),unit):
            continue
        B2 = V[2][0],sub(Z,X2)
        B3 = V[3][0],mul(X,Y2)
        B4 = V[4][0],sub(Z,mul(X2,XY))
        M2 = square(B2,V[2])
        if not below(M2, (unit[0]/36, F(0))):
            continue
        for B,j in ((B2,2),(B4,4)):
            assert square(B,V[j]) == M2
            assert square(B,V[j-1]) == square(B,V[j+1]) == unit
        if central:
            assert square(B3,V[2]) == square(B3,V[4]) == unit
            assert square(L,V[5]) == unit
            P = [(L,V[2]),(B2,B4),(B2,V[4]),(V[2],V[4]),
                 (B4,V[1]),(B2,B3),(V[1],V[4])]
            typ = 0
        else:
            P = [(B2,B4),(B2,V[4]),(V[2],V[4]),(B2,V[6]),(V[2],V[6])]
            if k == ell:
                assert square(B3,V[2]) == square(B3,V[4]) == unit
                P.extend([(B2,B3),(B2,V[5])])
                typ = 1
            else:
                # Pivot V5 represents the original P2. The missing
                # extreme P1 is beyond L=V6 in its fan.
                P1 = sub(V[5][0],sub(Z,mul(XXY,X))),Z
                B5 = V[5][0],mul(XXY,X2)
                assert square(B5,P1) == square(B5,V[4]) == unit
                P.extend([(B2,V[5]),(B5,V[6])])
                typ = 2
        chain = [M2] + [square(a,b) for a,b in P] + [unit]
        assert len(chain) == 9
        assert all(below(a,b) for a,b in zip(chain,chain[1:])), (k,ell)
        checks[typ] += 1
assert min(checks) > 0
print("Exact local witness samples, central / terminal equal / terminal unequal:", checks)


# Keep the possible terminal sibling through every short-pair budget.
profiles=0
for sibling in (0,1):
    for j,g,i,kA,kC in product(range(2,5),range(1,5),range(5),range(4),range(5)):
        if j < 1+g+i+kA+kC:
            continue
        profiles += 1
        assert i <= 2
        b = 12-i
        assert sibling+b+3*i+comb(i,2) <= 18
        assert 33-b+14+sibling < 40
        budget = b-1+7+sibling+3*i+comb(i,2)
        if i==0:
            assert budget <= 19
            continue
        assert j >= 3
        if not sibling and i==1:
            assert budget == 20
        if j==3:
            assert (g,i,kA,kC)==(1,1,0,0)
        assert kA <= 1
print("Relaxed ledger profiles, both splits:", profiles)
