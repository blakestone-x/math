"""Exact two-shell matching, pruning, mixed signs, and Laurent witness."""
from collections import Counter
from itertools import combinations, permutations, product
from math import isqrt

O = (0, 0, 0)
X, Y, Z = (4, 0, 0), (0, 4, 0), (0, 0, 4)


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


def scale(k, a):
    return tuple(k*x for x in a)


def sub(a, b):
    return add(a, scale(-1, b))


def N(a):
    return sum(x*x for x in a)


def sphere(m):
    r = isqrt(m)
    S = set()
    for x, y in product(range(-r, r+1), repeat=2):
        n = m-x*x-y*y
        if n >= 0 and isqrt(n)**2 == n:
            S.update(((x, y, isqrt(n)), (x, y, -isqrt(n))))
    return S


def pair_counts(S):
    return Counter(add(x, y) for x, y in combinations(sorted(S), 2))


def census():
    P, Q = sphere(32), sphere(2466)
    assert (len(P), len(Q)) == (12, 720)
    pts = (O, add(X, Y), add(X, Z), add(Y, Z))
    I = range(4)
    roots = {(i, j): sub(pts[i], pts[j]) for i, j in permutations(I, 2)}
    assert set(roots.values()) == P
    axial = set()
    for left in combinations(I, 2):
        right = [i for i in I if i not in left]
        h = sub(add(*(pts[i] for i in left)), add(*(pts[i] for i in right)))
        axial.add(h)
        hits = {(ij, kl) for ij, kl in permutations(roots, 2)
                if sub(roots[kl], roots[ij]) == h}
        assert hits == {((right[i], left[j]), (left[1-j], right[1-i]))
                        for i, j in product(range(2), repeat=2)}
    assert axial == {scale(k, a) for a in (X, Y, Z) for k in (2, -2)}
    step = {sub(x, y) for x, y in permutations(P, 2)}
    edges = [(x, y) for x, y in combinations(sorted(Q), 2) if sub(x, y) in step]
    assert len(set(z for e in edges for z in e)) == 2*len(edges)
    assert Counter(N(sub(x, y)) for x, y in edges) == {64: 36, 128: 24}
    assert all(sub(x, y) in axial or N(sub(x, y)) == 128 for x, y in edges)
    U = {z for x, y in edges if sub(x, y) in axial for z in (x, y)}
    assert U == {p for p in Q if 4 in map(abs, p)}
    assert {tuple(sorted(map(abs, p))) for p in U} == {(4, 7, 49), (4, 35, 35)}
    full = pair_counts(Q)
    assert all(full[add(x, y)] == 1 for x, y in edges if x in U)
    print("P,Q,isolates,axial edges,diameter edges:",
          len(P), len(Q), len(Q)-2*len(edges), len(U)//2, len(edges)-len(U)//2)

    # Every active signed quartet, with no symmetry reduction.
    H = Counter()
    for x, y in edges:
        if x not in U:
            continue
        core = (x, y, scale(-1, x), scale(-1, y))
        cand = {q for q in Q-set(core) if all(full[add(q, a)] > 1 for a in core)}
        C = pair_counts(U | cand)
        last = {q for q in cand if all(C[add(q, a)] > 1 for a in core)}
        H[len(cand), len(last)] += 1
    assert H == {(4, 0): 24, (0, 0): 12}
    print("axial rows by inactive candidates (initial, final):", sorted(H.items()))

    # Cross axes, with centers chosen having same-sign common transverse entry.
    C = pair_counts(U)
    count = 0
    for e, f in combinations([e for e in edges if e[0] in U], 2):
        i = next(k for k in range(3) if e[0][k] != e[1][k])
        j = next(k for k in range(3) if f[0][k] != f[1][k])
        if i == j:
            continue
        k = 3-i-j
        sign = 1 if e[0][k]*f[0][k] > 0 else -1
        for x, y in product(e, f):
            assert C[add(x, scale(sign, y))] == 1
            count += 1
    print("oriented cross-axis uniqueness tests:", count)


# Gaussian integers as pairs. Fourier fields below are scaled by 20.
def mul(a, b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def lin(*terms):
    R = {}
    for k, P in terms:
        for q, a in P.items():
            R[q] = add(R.get(q, (0, 0)), scale(k, a))
    return {q: a for q, a in R.items() if a != (0, 0)}


def prod(A, B):
    return lin(*[(1, {add(p, q): mul(a, b)}) for p, a in A.items()
                 for q, b in B.items()])


def dot(A, B):
    return lin(*[(1, prod(a, b)) for a, b in zip(A, B)])


def trig(a):
    b = scale(-1, a)
    return {a: (1, 0), b: (1, 0)}, {a: (0, -1), b: (0, 1)}


def rank(rows):
    rows = [v for v in rows if any(v)]
    if not rows:
        return 0
    b = rows.pop()
    j = next(k for k, v in enumerate(b) if v)
    return 1+rank([sub(scale(b[j], v), scale(v[j], b)) for v in rows])


def check(A, shell, size, dimension):
    support = set().union(*A)
    assert len(support) == size and all(N(p) == shell for p in support)
    for a in A:
        assert a == {scale(-1, p): (x, -y) for p, (x, y) in a.items()}
    assert rank([tuple(a.get(p, (0, 0))[k] for a in A)
                 for p in sorted(support) for k in (0, 1)]) == dimension
    assert dot(A, A) == {O: (400, 0)}


def witness():
    (cx, sx), (cy, sy), (cz, sz), (cw, sw) = map(trig, (X, Y, Z, (0, 7, 49)))
    P = [lin((4, prod(cx, cy))), lin((3, prod(sx, sy))), lin((5, prod(cx, sy))),
         lin((3, prod(cy, cz)), (-4, prod(sx, sz))),
         lin((3, prod(cy, sz)), (4, prod(sx, cz))), {}, {}, {}]
    Q = [{}, lin((5, prod(cx, cw))), lin((-3, prod(sx, cw))), {}, {},
         lin((4, prod(sx, cw))), lin((5, prod(cx, sw))), lin((5, prod(sx, sw)))]
    check(P, 32, 12, 5)
    check(Q, 2466, 4, 4)
    assert dot(P, Q) == {}
    print("witness b=3/5 c=4/5: ranks 5,4; signed sizes 12,4; Gram identity passed")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    census()
    witness()
