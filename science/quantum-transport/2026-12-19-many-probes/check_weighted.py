"""Finite arithmetic checks of the mode-weighted two-group construction.
Python 3.11+, standard library. A finite sweep does not prove the limit theorem.
"""

from fractions import Fraction as F
from itertools import product
from random import Random


def check(hot, cold, probes):
    m = len(probes)
    assert m >= 3 and min(hot, cold, *probes) >= 1
    # Construct with the higher-mode lead in the hot position first.
    reverse = hot < cold
    high, low = max(hot, cold), min(hot, cold)
    counts = sorted(probes, reverse=True)
    hot_modes = [high] + counts[1::2]
    cold_modes = [low] + counts[::2]
    p, q = len(hot_modes)-1, len(cold_modes)-1
    H, C = list(range(p+1)), list(range(p+1,m+2))
    cap = hot_modes+cold_modes

    def weight(x, y):
        return min(cap[x], cap[y])

    target = sum(weight(x, y) for x in H for y in C)
    # Evaluate the layer formula by the distinct mode thresholds.
    thresholds = sorted(set([0]+cap))
    layers = sum((b-a)*(sum(c >= b for c in cap)**2//4)
                 for a,b in zip(thresholds, thresholds[1:]))
    assert target == layers
    if m <= 8:
        ids = H[1:]+C[1:]
        best = 0
        for bits in product([0,1], repeat=m):
            left = [H[0]]+[x for x,b in zip(ids,bits) if b]
            right = [C[0]]+[x for x,b in zip(ids,bits) if not b]
            best = max(best, sum(weight(x,y) for x in left for y in right))
        assert target == best

    bound = m * max(cap)
    e = F(1, bound**30)
    gamma = bound**8 if p > 1 else 1
    u = [sum(weight(x,y) for y in C) for x in H]
    v = [sum(weight(x,y) for x in H) for y in C]

    def offsets(load):
        ordinary = [F(i*i) for i in range(len(load)-1)]
        hub = -sum(a*b for a,b in zip(load, ordinary)) / load[-1]
        return ordinary + [hub]

    b = [gamma*t for t in offsets(v)]
    if p == 1:
        A = sum(weight(H[1],y)*t for y,t in zip(C,b))/u[1]
        a = [F(0), e*(A+e)]
    else:
        a = offsets(u)
    s = [e*i for i in range(p+1)]+[1-e*j for j in range(q+1)]
    r = [e*e*t for t in a+b]

    def z(x,y):
        return (r[x]-r[y])/(s[y]-s[x])

    flow = {(x,y): (s[y]-s[x])*weight(x,y) for x in H for y in C}

    def hot_load(x):
        return sum(flow[x,y] for y in C), sum(flow[x,y]*z(x,y) for y in C)

    if p == 1:
        _, M0 = hot_load(H[0])
        R1, M1 = hot_load(H[1])
        Z = z(H[0],H[1])
        z11 = z(H[1],C[1])
        U = (Z*R1-M1)/(z11-Z)
        flow[H[1],C[1]] += U
        flow[H[0],C[1]] -= (M0+M1+U*z11)/z(H[0],C[1])
    else:
        D = sum(weight(x,y)*(i*b[j]+j*a[i])
                for i,x in enumerate(H) for j,y in enumerate(C))
        flow[H[1],C[0]] += e*D*(1-e)/a[1]
        flow[H[0],C[1]] += e*D*(1-e)/b[1]

    def complete(group, incoming):
        def edge(x,y):
            return (y,x) if incoming else (x,y)

        def load(x):
            if not incoming:
                return hot_load(x)
            return sum(flow[y,x] for y in H), sum(flow[y,x]*z(y,x) for y in H)

        hub = group[-1]
        remaining, _ = load(hub)
        for x in group[1:-1]:
            R, M = load(x)
            contact = z(group[0],x)
            Y = (M-contact*R)/(contact-z(x,hub))
            assert -R < Y < 0
            flow[edge(x,hub)] = Y
            flow[edge(group[0],x)] = R+Y
            remaining -= Y
        flow[edge(group[0],hub)] = remaining

    complete(H, False)
    complete(C, True)
    assert all(flow[x,y] > 0 for x in H for y in C)
    assert all(abs(flow[x,y]-weight(x,y)) < F(1,100) for x in H for y in C)
    if reverse:
        s = [1-t for t in s]
        r = [-t for t in r]
        flow = {(y,x): w for (x,y), w in flow.items()}
        H,C = C,H
    assert cap[H[0]] == hot and cap[C[0]] == cold
    assert s[H[0]] == r[H[0]] == r[C[0]] == 0 and s[C[0]] == 1
    assert min(s) >= 0 and max(s) <= 1
    J = [F(0)]*(m+2)
    M = J.copy()
    centers = set()
    for (x,y), w in flow.items():
        center = z(x,y)
        assert s[x] < s[y] and w and center not in centers
        centers.add(center)
        J[x] += w
        J[y] -= w
        M[x] += w*center
        M[y] -= w*center
    assert not any(M)
    assert J[H[0]] == -J[C[0]] == sum(flow[x,y] for x in H for y in C)
    for x in H[1:]+C[1:]:
        assert J[x] == 0 and flow[H[0],x] and flow[x,C[0]]
        assert z(H[0],x) != z(x,C[0])


def main():
    if not __debug__:
        raise RuntimeError("Run without -O")
    for args in product([1,2,3], repeat=5):
        check(*args[:2], args[2:])
    print("PASS  243 three-probe mode assignments")
    for args in product([1,2], repeat=6):
        check(*args[:2], args[2:])
    print("PASS  64 four-probe mode assignments")
    rng = Random(68498153)
    for m in range(3, 21):
        for _ in range(10):
            modes = [rng.randint(1,100) for _ in range(m+2)]
            check(*modes[:2], modes[2:])
    print("PASS  180 seeded mode assignments across m=3..20")


if __name__ == "__main__":
    main()
