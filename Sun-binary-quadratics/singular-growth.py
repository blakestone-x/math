"""Check the extended nilpotent lift and cycle-merging examples. Python 3.9+."""
from check import check_circle, columns, dot, forms, linear, list_cycle, require
from counting import complete


def lift(s, polys):
    cols = [1 << i for i in range(1, s)] + [0]
    cols += [c << s for c in columns(polys)]
    h = len(cols)
    H = set(range(0, 1 << h, 2))
    B = linear(cols)
    rc = [0, 0] + [1 << (j-1) for j in range(2, h)]
    adjusted = 0

    def image(i):
        return set(linear([a ^ b for a, b in zip(cols[1:i], rc[1:i])]))

    j = s
    for p in polys:
        a = p.bit_length()-1
        if len(image(j+a)) * 2 < (1 << (j+a-1)):
            require(a >= 2, "unit block adjustment")
            rc[j+a-1] ^= min(set(range(0, 1 << j, 2)) - image(j))
            adjusted += 1
        j += a
        require(2*len(image(j)) >= 1 << (j-1), "partial rank")
    RH = set(linear(rc))
    BH = image(h)
    rc[0] = min(x for x in H-RH if BH == H or (x ^ 2) not in BH)
    R = linear(rc)
    require(H == set(R) == set(B) == {b ^ r for b, r in zip(B, R)}, "images")
    for x in range(1 << h):
        y = x
        for _ in range(h):
            y = R[y]
        require(y == 0, "nilpotence")
    inverse = {v: x for x, v in enumerate(B) if not (x & (1 << (s-1)))}
    D = [inverse[v] for v in R]
    u, = [x for x in range(1, len(R)) if R[x] == 0]
    w, = [x for x in range(1, len(R)) if R[x] == B[x]]
    k = 1 << (s-1)
    mask = next(a for a in range(len(R)) if
                (D[u] ^ dot(u, a)*k) == k and (D[w] ^ w ^ dot(w, a)*k) == k)
    F = [v ^ dot(x, mask)*k for x, v in enumerate(D)]
    require(complete(F) and [B[x] for x in F] == R, "complete lift")
    return B, F, adjusted


def product_map(A, B):
    return [x + len(A)*y for y in B for x in A]


def example(chains, polys, n):
    # W has size n and zero operator. E is built by extending the chains of
    # B by one bit each. In E = Y + K, L_E(y,c) = B(y) + linear(defects)(c).
    B, F = [0], [0]
    defects = []
    for i, s in enumerate(chains):
        defects.append(len(B))
        b, f, _ = lift(s, polys if i == 0 else ())
        B, F = product_map(B, b), product_map(F, f)
    m = len(B)
    k = len(linear(defects))
    require(complete(F), "direct sum")
    groups = [[] for _ in range(n*m)]
    L = []
    for e in linear(defects):
        for b in B:
            for w in range(n):
                y = e ^ b
                groups[w+n*y].append(len(L))
                L.append(n*y)
    S = [0]*len(L)
    copies = []
    for i, g in enumerate(groups):
        w, y = i % n, i // n
        require(len(g) == k, "group size")
        for c, x in enumerate(g):
            delta = ((1+w)*c) % m
            S[x] = (w+1) % n + n*((F[y] ^ delta) + c*m)
        copies.append({S[x] for x in g})

    parent = list(range(len(L)))

    def root(a):
        while a != parent[a]:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a

    for i, j in enumerate(S):
        parent[root(i)] = root(j)
    merged = 0
    for i, g in enumerate(groups):
        x = g[0]
        for y in g[1:]:
            u, v = root(x), root(y)
            if u != v:
                parent[u] = v
                S[x], S[y] = S[y], S[x]
                merged += 1
        require({S[x] for x in g} == copies[i], "output recovery")
    check_circle(list_cycle(S), L, "combined lift")
    return len(S), merged


def main():
    count = adjusted = 0
    for h in range(3, 11):
        for s in range(3, h+1):
            for polys in forms(h-s, h-s):
                _, _, a = lift(s, polys)
                count += 1
                adjusted += a
    print("Lifts checked for chain plus rational canonical complement", count)
    print("Companion columns adjusted", adjusted)
    for chains, polys, n in [((3,), (7,), 1), ((4,), (7,), 4),
                             ((3, 4), (7,), 2), ((3, 3), (), 8),
                             ((3, 3, 3), (3,), 1)]:
        length, merged = example(chains, polys, n)
        print("Kernel size", 2**len(chains)*n, "vertices", length, "swaps", merged)


if __name__ == "__main__":
    main()
