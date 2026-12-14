"""Integer certificate for the rank-eight exclusion; Python 3.9+, no dependencies."""
from itertools import combinations
from math import gcd
from collections import Counter


def compositions(m, h):
    """All weak compositions of m into h slots."""
    if h == 1:
        yield (m,)
        return
    for a in range(m+1):
        for tail in compositions(m-a, h-1):
            yield (a,)+tail


def caterpillars(m):
    """One edge or a star, then h>=2 spine vertices, >=1 leaf per end."""
    yield (m,)
    for h in range(2, m):
        for a in compositions(m-h-1, h):
            if a <= a[::-1]:
                yield (a[0]+1,)+a[1:-1]+(a[-1]+1,)


bank = [(m, c) for m in range(1, 12) for c in caterpillars(m)]
assert len(bank) == len(set(bank))
assert all(sum(c)+len(c)-1 == m for m, c in bank)


def forests(m, n=19, lower=0):
    """Nondecreasing bank indices, fixed edge budget and vertex capacity."""
    if m == 0:
        yield ()
        return
    for i in range(lower, len(bank)):
        t, c = bank[i]
        if t > m or t+1 > n:
            break  # bank sorted by edge count
        for tail in forests(m-t, n-t-1, i):
            yield (c,)+tail


def build(forest):
    """Number active sites first. All other sites are retained as isolates."""
    edges = []
    a = 0
    for c in forest:
        j = a+len(c)
        for i, x in enumerate(c):
            if i:
                edges.append((a+i, a+i-1))
            for _ in range(x):
                edges.append((a+i, j))
                j += 1
        a = j
    return a, edges


def eigenspace(n, edges, t):
    """Integer elimination for A x - t x = c*1, 1^T x = 0. Last unknown c."""
    B = [[-t*int(i == j) for j in range(n)]+[-1] for i in range(n)]
    for u, v in edges:
        B[u][v] = B[v][u] = 1
    B.append([1]*n+[0])
    original = [row[:] for row in B]
    N = n+1
    piv = []
    for j in range(N):
        i = len(piv)
        h = next((h for h in range(i, N) if B[h][j]), None)
        if h is None:
            continue
        B[i], B[h] = B[h], B[i]
        a = B[i][j]
        for h in range(i+1, N):
            b = B[h][j]
            if b:
                B[h] = [a*x-b*y for x, y in zip(B[h], B[i])]
        piv.append(j)
    dim = N-len(piv)
    if dim not in (2, 3, 4):
        return dim, []
    basis = []
    free = [j for j in range(N) if j not in piv]
    for j in free:
        v = [0]*N
        v[j] = 1
        for i in reversed(range(len(piv))):
            a = piv[i]
            z = sum(x*y for x, y in zip(B[i], v))
            if z:
                u = B[i][a]
                # Rescale the partial vector as needed, avoiding fractions.
                if z % u:
                    v = [u*x for x in v]
                    v[a] = -z
                else:
                    v[a] = (-z)//u
        assert v[j] and all(i == j or not v[i] for i in free)
        assert all(sum(x*y for x, y in zip(row, v)) == 0 for row in original)
        g = gcd(*v)
        basis.append(tuple(x//g for x in v[:n]))
    return dim, basis


def support(v):
    return {i for i, x in enumerate(v) if x}


def supported(vectors):
    return set().union(*(support(v) for v in vectors))


def main():
    sizes, tried, dims, first, last = (Counter() for _ in range(5))
    doubles = set()
    for m in range(1, 12):
        for f in forests(m):
            sizes[m] += 1
            a, edges = build(f)
            assert a <= 19 and len(edges) == m
            assert {i for e in edges for i in e} == set(range(a))
            for t in range(-3, 4):
                if t*t > m:
                    continue
                tried[t] += 1
                d, V = eigenspace(19, edges, t)
                dims[d] += 1
                if d not in (2, 3, 4):
                    continue
                q = 2 if d == 2 else 3
                assert len(V) == d
                # d-q+1 independent vectors force some nonzero w in W.
                if any(len(supported(U)) <= 5 for U in combinations(V, d-q+1)):
                    first["basis"] += 1
                    continue
                if t == 0 and 19-a >= d-q+2:
                    # Differences among the first d-q+2 isolates.
                    first["isolates"] += 1
                    continue
                if d == 4:
                    zeros = set(range(19))-supported(V)
                    assert len(zeros) >= 4
                    assert any(len(supported(U)) <= 6 and max(supported(U)) < a
                               for U in combinations(V, 2))
                    last["q3"] += 1
                    continue
                assert d == 2 and t in (-2, 1)
                assert f in (((2, 2), (2, 2)), ((1,), (2, 2), (2, 2)))
                # Explicit double-star eigenvectors used in the proof.
                for start in (a-12, a-6):
                    w = [0]*19
                    w[start:start+6] = [t, -t, 1, 1, -1, -1]
                    u = [0]*19
                    for i, j in edges:
                        u[i] += w[j]
                        u[j] += w[i]
                    assert u == [t*x for x in w] and sum(w) == 0
                last["double"] += 1
                doubles.add((f, t))

    assert sum(sizes.values()) == 2377
    assert last == Counter(q3=41, double=4) and len(doubles) == 4
    assert sum(dims.values()) == sum(tried.values())
    assert sum(dims[j] for j in (2, 3, 4)) == sum(first.values())+sum(last.values())
    print("Forests by edge count:", sorted(sizes.items()))
    print("Forests:", sum(sizes.values()), "integer eigenvalue tests:", sum(tried.values()))
    print("Compressed nullity counts:", sorted(dims.items()))
    print("Small support exclusions:", sorted(first.items()))
    print("Geometric exclusions:", sorted(last.items()))
    print("Double-star cases:", sorted(doubles))


if __name__ == "__main__":
    main()
