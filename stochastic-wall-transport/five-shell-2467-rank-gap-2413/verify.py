"""Integer support checks for the rank-five gap on shell 2467."""
from collections import Counter, defaultdict
from itertools import combinations
from math import isqrt
from hashlib import sha256
from json import dumps


def add(x, y):
    return tuple(a+b for a, b in zip(x, y))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def norm(q):
    return dot(q, q)


def neg(x):
    return tuple(-a for a in x)


def sphere(m):
    R = isqrt(m)
    S = set()
    for i in range(-R, R+1):
        for j in range(-R, R+1):
            d = m-i*i-j*j
            if d >= 0 and isqrt(d)**2 == d:
                S |= {(i, j, isqrt(d)), (i, j, -isqrt(d))}
    return S


S = sphere(2467)
sums = defaultdict(list)
for x, y in combinations(sorted(S), 2):
    if x != neg(y):
        sums[add(x, y)].append((x, y))
sums = {n: pairs for n, pairs in sums.items() if len(pairs) >= 2}


def possible(x, y, U, bound):
    # Called only for distinct, nonopposite points belonging to U.
    key = add(x, y)
    if norm(key) > bound:
        return False
    # Another pair at the same sum cannot share either signed vertex.
    return any(a != x and b != x and a in U and b in U
               for a, b in sums.get(key, ()))


def faces():
    for n, pairs in sorted(sums.items()):
        if n != tuple(sorted(map(abs, n))):
            continue
        bound = norm(n)
        strip = {z for z in S if 2*abs(dot(z, n)) < bound}
        for p, q in combinations(pairs, 2):
            A = p+q
            C = set(A) | set(map(neg, A))
            assert len(C) == 8 and C.isdisjoint(strip)
            yield n, A, C, C | strip


def sets(A, C, U, bound):
    return {x: {i for i, a in enumerate(A) if possible(x, a, U, bound)}
            for x in U-C}


def stable(A, C, U, bound):
    rounds = 0
    while True:
        M = sets(A, C, U, bound)
        V = C | {x for x in U-C if M[x] and M[neg(x)]}
        if V == U:
            return U, M, rounds
        U = V
        rounds += 1


def anchor(x, C, U, M, bound):
    def ok(y):
        if y == x or y == neg(x):
            return True
        for p in (x, neg(x)):
            for q in (y, neg(y)):
                if M[p].isdisjoint(M[q]) and not possible(p, q, U, bound):
                    return False
        return True
    return C | {y for y in U-C if ok(y)}


def check():
    assert len(S) == 168
    counts, rounds, after = Counter(), Counter(), Counter()
    direct = witnesses = 0
    rows = []
    for n, A, C, initial in faces():
        bound = norm(n)
        U, M, k = stable(A, C, initial, bound)
        rounds[k] += 1
        counts[len(U)] += 1
        for x, I in M.items():
            assert I
            assert not {0, 1} <= I and not {2, 3} <= I
            direct += 1
        trials = []
        for x in sorted(U-C):
            if x > neg(x):
                continue
            V = anchor(x, C, U, M, bound)
            assert x in V and neg(x) in V
            assert all(neg(y) in V for y in V)
            for p in (x, neg(x)):
                assert not any(possible(p, a, V, bound) for a in A)
            after[len(V)] += 1
            trials.append([x, sorted(V-C)])
            witnesses += 1
        rows.append([n, A, sorted(U-C), trials])
    print("sphere", len(S), "all pairs of decompositions",
          sum(len(p)*(len(p)-1)//2 for p in sums.values()))
    print("normalized rows", len(rows))
    print("strict deletion rounds", sorted(rounds.items()))
    print("stable signed sizes", sorted(counts.items()))
    print("signed extras tested for both diagonal exclusions", direct)
    print("anchored signed sizes", sorted(after.items()))
    print("antipodal anchors eliminated", witnesses)
    print("row digest", sha256(dumps(rows, separators=(",", ":")).encode("ascii")).hexdigest())
    assert (len(rows), direct, witnesses) == (172, 932, 466)
    print("All finite checks passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    check()
