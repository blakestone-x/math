"""Integer support proof and attainment check. Run python3 -I verify.py."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import isqrt

O = (0, 0, 0)
x, y = (4, 0, 0), (0, 4, 0)


def add(a, b):
    return (a[0]+b[0], a[1]+b[1], a[2]+b[2])


def neg(a):
    return (-a[0], -a[1], -a[2])


def sub(a, b):
    return add(a, neg(b))


def n2(a):
    return sum(i*i for i in a)


def shell(m):
    T = set()
    B = isqrt(m)
    for i, j in product(range(-B, B+1), repeat=2):
        k = m-i*i-j*j
        if k >= 0 and isqrt(k)**2 == k:
            T.add((i, j, isqrt(k)))
            T.add((i, j, -isqrt(k)))
    return T


S = shell(2466)
W = sorted(w for w in shell(2450) if w[0] == 0)  # Y centers
V = sorted(v for v in shell(2450) if v[1] == 0)  # X centers
assert (len(S), len(W), len(V)) == (720, 12, 12)
assert all(all(i % 7 == 0 for i in w) for w in W + V)
assert all(w[1] and w[2] for w in W) and all(v[0] and v[2] for v in V)
assert {abs(w[2]) for w in W} == {abs(v[2]) for v in V} == {7, 35, 49}
U = {add(w, d) for w in W for d in (x, neg(x))}
U.update(add(v, d) for v in V for d in (y, neg(y)))
assert len(U) == 48 and U <= S
B = (x, neg(x), y, neg(y))
residues = {tuple(i % 7 for i in add(u, v)) for u, v in product(B, B)}
assert len(residues) == 9
PP = defaultdict(list)
for a, b in combinations(sorted(S), 2):
    PP[add(a, b)].append((a, b))


def mixed(w, v):
    return sub(add(w, v), add(x, y)), add(sub(w, v), sub(x, y))


def counts(G, H):
    # Counts of terms, before possible cancellation. O is inserted separately.
    keys = Counter()
    for T in (G, H):
        for u, v in combinations(T, 2):
            keys.update((sub(u, v), sub(v, u)))
    for w, v in product(G, H):
        for t in mixed(w, v):
            keys.update((t, neg(t)))
    assert O not in keys
    return keys


all_keys = counts(W, V)
assert len(all_keys) == 666
print("shell, Y centers, X centers, axial sites:", len(S), len(W), len(V), len(U))
print("sum residues, nonconstant possible defect keys:", len(residues), len(all_keys))


def prune(T, a, b, D):
    # One hypothesized nonzero product of residual coefficients, plus its conjugate.
    anchors = ((a, b), (neg(a), neg(b)))

    def possible(u, v):
        if u == v:
            return False
        z = add(u, v)
        if z in D:
            return True
        # Another unordered decomposition, necessarily disjoint from {u,v}.
        return any(c in T and d in T and u not in (c, d) for c, d in PP[z])

    while True:
        new = {u for u in T if all(possible(u, v) or possible(u, w) for v, w in anchors)}
        if any(q not in new for pair in anchors for q in pair):
            return set()
        if new == T:
            return T
        T = new


def confine(keys, required):
    assert required and all(keys[t] == 1 for t in required)
    D = set(keys) | {O}
    T = S
    used = 0
    for t in sorted(required, key=lambda t: (len(PP[t]), t)):
        upper = set()
        for a, b in PP[t]:
            if a in T and b in T:
                upper.update(prune(T, a, b, D))
        assert upper <= T
        T = upper
        used += 1
        if T <= U:
            break
    assert T <= U, (required, T-U)
    return (len(T), used)


diameter = Counter()
for q in W + V:
    t = add(q, q)
    assert len(PP[t]) == 1
    diameter[confine(all_keys, [t])] += 1

unequal = Counter()
for w, v in product(W, V):
    if abs(w[2]) != abs(v[2]):
        unequal[confine(all_keys, mixed(w, v))] += 1


def choices(A, k):
    Z = [w for w in A if abs(w[2]) == k]
    assert len(Z) == 4 and {neg(w) for w in Z} == set(Z)
    return [(w,) for w in Z] + [(w, u) for w, u in combinations(Z, 2) if u != neg(w)]


equal = Counter()
for k in (7, 35, 49):
    for G, H in product(choices(W, k), choices(V, k)):
        keys = counts(G, H)
        required = [t for t in keys if t < neg(t) and keys[t] == 1]
        equal[confine(keys, required)] += 1

for name, rows, number in (("antipodes", diameter, 24), ("unequal", unequal, 96),
                           ("equal nonantipodal", equal, 192)):
    assert sum(rows.values()) == number
    print(name, number, "(support bound, keys used): rows", sorted(rows.items()))


# Upper witness, storing complex coordinates with real Fourier coefficients scaled by 10.
w, v = (0, 49, 7), (7, 0, 49)
assert w in W and v in V
p, r = add(x, y), sub(x, y)
P = [{p: 6}, {r: 8}, {}, {}]
Q = [{add(y, v): 4, add(x, w): 4},
     {sub(v, y): -3, sub(x, w): -3},
     {add(y, v): 4, add(x, w): -4},
     {sub(v, y): -3, sub(x, w): 3}]
assert all(n2(t) == m for F, m in [(P, 32), (Q, 2466)] for f in F for t in f)


def twice_dot(F, G):
    out = Counter()
    for f, g in zip(F, G):
        for t, c in f.items():
            for u, d in g.items():
                out[sub(t, u)] += c*d
                out[sub(u, t)] += c*d
    return {t: c for t, c in out.items() if c}


assert twice_dot(P, P) == twice_dot(Q, Q) == {O: 200}
assert not twice_dot(P, Q)
print("R8 witness: exact real Gram and shells PASS")
print("PASS")
