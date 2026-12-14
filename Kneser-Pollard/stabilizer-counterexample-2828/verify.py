"""Exact finite diagnostics. No nonstandard modules."""
from itertools import product
from collections import Counter


def six():
    a, b = (0, 1, 3, 4), (0, 2, 3, 5)
    mat = [[(i+j) % 6 for j in b] for i in a]
    assert mat == [[0, 2, 3, 5], [1, 3, 4, 0], [3, 5, 0, 2], [4, 0, 1, 3]]
    conv = Counter(x for row in mat for x in row)
    nu = [conv[i] for i in range(6)]
    assert nu == [4, 2, 2, 4, 2, 2]
    pop = [{x for x in range(6) if nu[x] >= i} for i in (1, 2, 3)]

    def stab(s):
        return {g for g in range(6) if {(g+x) % 6 for x in s} == s}

    assert pop[:2] == [set(range(6)), set(range(6))]
    assert pop[2] == {0, 3}
    h = len(stab(pop[2]))
    u = (3-1) % h + 1
    assert u == 1 and stab(pop[u-1]) != stab(pop[2])
    assert sum(map(len, pop)) == 14 < 15
    print("Z/6: multiplicities", nu, "T=14 target=15 h=2 u=1")


def families():
    cases = [0, 0]
    for h in range(2, 11):
        for r in range(2, 10):
            n = (r+1)*h
            H = set(range(0, n, r+1))
            C = set(range(n))-H
            for extra in (0, 1):
                # Ambient group K x C3 (when extra=0, evaluate in layer zero).
                A = {(x, 0) for x in C}
                B = A | ({(0, 1)} if extra else set())
                nu = Counter(((x+y) % n, (i+j) % 3) for x, i in A for y, j in B)

                def stab(S):
                    # Every period takes the chosen point to another member.
                    x, i = next(iter(S))
                    shifts = {((y-x) % n, (j-i) % 3) for y, j in S}
                    return {(z, k) for z, k in shifts
                            if all(((a+z) % n, (b+k) % 3) in S for a, b in S)}

                H0 = {(z, 0) for z in H}
                K0 = {(z, 0) for z in range(n)}
                assert stab(set(nu)) == (H0 if extra else K0)
                for u in range(extra+1, h):
                    t = (r-1)*h+u
                    assert t <= min(len(A), len(B))
                    top = {z for z, v in nu.items() if v >= t}
                    low = {z for z, v in nu.items() if v >= u}
                    assert top == H0 == stab(top)
                    assert low == K0 == stab(low)
                    D = t*(len(A)+len(B)-t)-sum(min(t, v) for v in nu.values())
                    assert D == (u-extra)*(h-u) > 0
                    cases[extra] += 1
    print("cyclic and layered family parameter checks:", cases)


def endpoint(shape):
    G = list(product(*(range(r) for r in shape)))
    n = len(G)
    idx = {x:i for i, x in enumerate(G)}

    def op(x, y, sign=1):
        return idx[tuple((a+sign*b) % m for a, b, m in zip(x, y, shape))]

    plus = [[op(x, y) for y in G] for x in G]
    minus = [[op(x, y, -1) for y in G] for x in G]
    subs = [frozenset(i for i in range(n) if mask >> i & 1) for mask in range(1 << n)]
    stabs = {X:frozenset(i for i in range(n) if all(plus[i][j] in X for j in X))
             for X in subs}
    total = strict = obstruction = 0
    for A in subs:
        a = len(A)
        if a < 2:
            continue
        t = a-1
        for B in subs:
            b = len(B)
            if a > b:
                continue
            total += 1
            nu = [0]*n
            for i in A:
                for j in B:
                    nu[plus[i][j]] += 1
            D = t*(a+b-t)-sum(min(t, v) for v in nu)
            if D <= 0:
                continue
            strict += 1
            F = frozenset(i for i in range(n) if all(minus[i][j] in B for j in A))
            assert F and D == len(F)-(b-a+1)
            top = frozenset(i for i, v in enumerate(nu) if v >= t)
            H = stabs[top]
            h = len(H)
            u = (t-1) % h + 1
            B0 = frozenset(minus[i][j] for i in F for j in A)
            assert top == F and B0 <= B and stabs[B0] == H
            e = len({plus[i][j] for i in A for j in H})-a
            removed = b-len(B0)
            assert u == h-e-1 and removed < u
            assert D == u-removed == (u-removed)*(h-e-u) <= u*(h-u)
            low = frozenset(i for i, v in enumerate(nu) if v >= u)
            reduced = Counter(plus[i][j] for i in A for j in B0)
            assert low == set(reduced) == {x for x,v in reduced.items() if v >= u}
            obstruction += (stabs[low] != H)
    print("endpoint", shape, "pairs/strict/period-obstructions:", total, strict, obstruction)


if __name__ == "__main__":
    six()
    families()
    for shape in [(k,) for k in range(1,9)] + [(2,2), (2,4), (2,2,2)]:
        endpoint(shape)
