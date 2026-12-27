"""Exact checks on the split quadratic form in Section 5. No packages required."""
from itertools import combinations, product
from math import gcd
from collections import Counter


def sub(u, v):
    return tuple(x-y for x, y in zip(u, v))


def dot(x, y):
    return x[0]*y[0]+x[1]*y[1]


def det(x, y):
    return x[0]*y[1]-x[1]*y[0]


def B(z, w):
    return dot(z, w)-dot(z[2:], w[2:])


def Q(z):
    return B(z, z)


def vecs(n):
    return [v for v in product(range(-n, n+1), repeat=4) if any(v)]


def lines():
    """Enumerate distinct affine lines by their normalized Pluecker minors."""
    box = vecs(2)
    cone = [z for z in box if Q(z) == 0]
    total = skew = 0
    for h in box:
        if not Q(h) or not any(h[:2]) or not any(h[2:]):
            continue
        skew += 1
        rows = [z for z in cone if Q(sub(z, h)) == 0]
        seen = set()
        for z, w in combinations(rows, 2):
            if Q(sub(z, w)):
                continue
            a, b = z+(1,), w+(1,)
            minors = [a[i]*b[j]-a[j]*b[i] for i, j in combinations(range(5), 2)]
            d = gcd(*minors)
            if next(t for t in minors if t) < 0:
                d = -d
            key = tuple(t//d for t in minors)
            if key in seen:
                continue
            seen.add(key)
            u, v, r, s = z[:2], w[:2], z[2:], w[2:]
            assert det(u, v) and det(r, s)
            assert dot(u, v) == dot(r, s)
            # Reflect the first projection of h across the line u,v and
            # apply the linear map taking u,v to r,s. Clear denominators.
            p, q = h[:2], h[2:]
            t = sub(v, u)
            f, l = dot(sub(p, u), t), dot(t, t)
            ref = tuple(l*(2*u[i]-p[i])+2*f*t[i] for i in (0, 1))
            for i in (0, 1):
                assert det(ref, v)*r[i]+det(u, ref)*s[i] == l*det(u, v)*q[i]
        total += len(seen)
    assert (skew, total) == (448, 1536)
    print("skew displacements", skew, "distinct lifted lines counted per displacement", total)


def planes():
    """Dual lines w+s*t, including the null-direction exception."""
    cone = [z for z in vecs(2) if Q(z) == 0]
    counts = Counter()
    for t in vecs(1):
        if Q(t) == 0:
            for z in cone:
                if B(z, t) == 0:
                    assert abs(det(z, t)) == abs(det(z[2:], t[2:]))
                    counts["null"] += 1
            continue
        for w in vecs(1):
            a, b, c = Q(w), B(w, t), Q(t)
            M = ((2*a, 2*b, -1), (2*b, 2*c, 0), (-1, 0, 0))
            determinant = sum(M[0][i]*(M[1][(i+1)%3]*M[2][(i+2)%3]
                                     -M[2][(i+1)%3]*M[1][(i+2)%3]) for i in range(3))
            assert determinant == -2*c
            for s in range(-3, 4):
                W = tuple(x+s*y for x, y in zip(w, t))
                if Q(W) == 0:
                    continue
                assert Q(W) == a+2*s*b+s*s*c
                if det(w, t):
                    # Recover alpha,beta of the projected h via Cramer.
                    A, B1, den = det(W, t), det(w, W), det(w, t)*Q(W)
                    assert a*A*A+2*b*A*B1+c*B1*B1 == A*den
                    counts["conic"] += 1
                else:
                    assert det(W, w) == det(W, t) == 0
                    counts["line"] += 1
    assert all(counts[t] for t in ("null", "line", "conic"))
    print("dual checks", dict(sorted(counts.items())))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable verification.")
    lines()
    planes()
