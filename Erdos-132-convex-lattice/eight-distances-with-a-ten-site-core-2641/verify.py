#!/usr/bin/env python3
"""Exact ten-core extension, unit-pair atlas, and degree tests. See theorem.md."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cmp_to_key
from hashlib import sha256
from itertools import combinations, combinations_with_replacement, product
import json
from math import isqrt
from pathlib import Path
import sys
import types

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

BASE = (1, 3, 4, 7, 9, 12, 13)
PALETTES = tuple(BASE + a for a in ((), (16,), (19,), (21,)))
HASHES = (
    "39a9595682162a7e9e5ec48d65c6a1f42210856668349bd4ced5fadf8cd6cc3f",
    "0009b7ebf3dce76c4d57d6e4f11688f239736307eed1a6a7b57964b41139b3b6",
    "ad122f1e69dadfbb78c4994f9e45a005a0d088c1f14bc9f3696579d571e4feff",
)


def det(a, b, c, x, y, z):
    """Half the determinant of twice a three-vector Gram matrix."""
    s, t, u = a+b-x, a+c-y, b+c-z
    return 4*a*b*c + s*t*u - a*u*u - b*t*t - c*s*s


def residue(fd, sol):
    """A reduction for old distances only. Nonzero image disproves equality."""
    field = sol.field
    for p in range(5003, 10000):
        if any(p % i == 0 for i in range(2, isqrt(p)+1)):
            continue

        def q(x):
            return x.numerator * pow(x.denominator, -1, p) % p

        def value(coefs, t):
            w = 0
            for c in reversed(coefs):
                w = (w*t+c) % p
            return w

        try:
            if not field:
                return p, q
            f = tuple(q(x) for x in field.f)
            for t in range(p):
                if value(f, t) == 0:
                    def image(a):
                        return value(tuple(q(x) for x in a.c), t) if isinstance(a, fd.Alg) else q(a)
                    if len({image(x) for x in sol.lengths}) == len(sol.lengths):
                        return p, image
        except ValueError:  # bad denominator
            pass
    raise ValueError("No test prime")


def candidates(fd, K, sol, weight, counters):
    pts = K.points
    old = K.distances()
    budget = 8-len(old)
    assert len(pts) == 10 and budget in (2, 3)
    assert set(sol.lengths) == old
    p, image = residue(fd, sol)
    red = {x: image(x) for x in old}
    triples = list(combinations(range(10), 3))
    triangles = [T for T in triples if not K.collinear(*(pts[i] for i in T))]
    newsite = {}
    seen = set(pts)

    def accept(Y):
        if Y in seen:
            return
        seen.add(Y)
        new = set()
        for U in pts:
            x = K.d2(Y, U)
            if x not in old:
                new.add(x)
                if len(new) > budget:
                    return
        newsite[Y] = frozenset(new)

    # Some incident distance occurs at least three times.
    for T in triangles:
        accept(fd._locate(K, T, F(0), F(0), F(0)))

    # Otherwise each new distance occurs at most twice.
    size = 10-2*budget
    todo = set(combinations(range(10), size))
    assignments = [(red[a], red[b], red[c], a, b, c) for a, b, c in product(old, repeat=3)]
    for T in triangles:
        covered = {S for S in todo if set(T) <= set(S)}
        if not covered:
            continue
        todo -= covered
        x, y, z = (red[K.d2(pts[i], pts[j])] for i, j in combinations(T, 2))
        for A, B, C, a, b, c in assignments:
            if det(A, B, C, x, y, z) % p:
                continue
            accept(fd._locate(K, T, a, b, c))

    # Handle even the collinear four-site anchor sets.
    if todo:
        counters["boards with lines"] += weight
        counters["lines"] += weight*len(todo)
        assert size == 4
        assert all(any(T in triangles for T in combinations(S, 3))
                   for S in combinations(range(10), 5))
    for S in sorted(todo):
        assert all(T not in triangles for T in combinations(S, 3))
        U, V, W, X = [pts[i] for i in S]
        L = K.d2(U, V)
        dx, dy = V[0]-U[0], V[1]-U[1]
        N = (K.C*dx+K.B*dy, -K.A*dx-K.C*dy)
        NN = K.dot(N, N)
        assert NN and not K.dot(N, (dx, dy))
        for a, b in product(old, repeat=2):
            s = (L+a-b)/(2*L)
            P = (U[0]+s*dx, U[1]+s*dy)
            H = a-s*s*L
            if any(K.d2(P, Q)+H not in old for Q in (W, X)):
                continue
            if not H:
                accept(P)
                continue
            fixed = 0
            for i, j in combinations((i for i in range(10) if i not in S), 2):
                A, B = pts[i], pts[j]
                num = K.d2(P, B)-K.d2(P, A)
                den = 2*K.dot(N, (B[0]-A[0], B[1]-A[1]))
                if not den:
                    if not num:
                        fixed += 1
                    continue
                t = num/den
                if t*t*NN == H:
                    accept((P[0]+t*N[0], P[1]+t*N[1]))
            if fixed >= 3:
                counters["fully parallel trials"] += weight
                options = [t for t in (F(1, 9), F(1, 3)) if t*t*NN == H]
                assert len(options) == 1
                for t in (options[0], -options[0]):
                    accept((P[0]+t*N[0], P[1]+t*N[1]))
    return newsite


def extensions(fd, K, sol, weight, counters):
    old = frozenset(K.distances())
    add = candidates(fd, K, sol, weight, counters)
    counters[len(old), "sites"] += weight*len(add)
    board = K.points + list(add)
    edges = {(i, j): K.d2(board[i], board[j])
             for i, j in combinations(range(10, len(board)), 2)}

    def search(chosen, palette, pos):
        if len(chosen) == 6:
            yield palette
            return
        for i in range(pos, len(board)-(6-len(chosen))+1):
            new = palette | add[board[i]]
            if len(new) > 8:
                continue
            new = new.union(edges[j, i] for j in chosen)
            if len(new) <= 8:
                yield from search(chosen+(i,), new, i+1)

    yield from search((), old, 10)


def primary(raw):
    assert tuple(sha256(b).hexdigest() for b in raw) == HASHES
    pats, sols = json.loads(raw[0])["patterns"], json.loads(raw[1])
    assert len(pats) == len(sols) == 228
    fd = types.ModuleType("pinned_primary_fewdist")
    sys.modules[fd.__name__] = fd
    exec(compile(raw[2], "fewdist.py", "exec"), fd.__dict__)
    fields, counters = {}, Counter()
    for pattern, rows in zip(pats, sols):
        for data in rows:
            sol = fd.LengthSolution.from_json(pattern, data, fields)
            K = fd.place(sol.pattern, sol.lengths)
            m = len(K.distances())
            roots = sol.embeddings
            assert roots
            weight = len(roots)
            counters[m, "boards"] += weight
            counts = Counter(extensions(fd, K, sol, weight, counters))
            for root in roots:
                field = sol.field
                sign = (lambda a: field.sign(a, root)) if field else (lambda a: (a > 0)-(a < 0))
                for palette, count in counts.items():
                    L = sorted(palette, key=cmp_to_key(lambda a, b: sign(a-b)))
                    norm = tuple(x/L[0] for x in L)
                    assert norm in PALETTES
                    counters[m, PALETTES.index(norm)] += count
    for m, expected in ((5, (27, 342, 124, 5146, 515, 17)),
                        (6, (255, 3541, 702, 24796, 2230, 145))):
        row = tuple(counters[m, k] for k in ("boards", "sites", 0, 1, 2, 3))
        assert row == expected
        print("core", m, "boards, sites, extension incidences", *row)
    lines = tuple(counters[k] for k in ("boards with lines", "lines", "fully parallel trials"))
    assert lines == (15, 31, 2)
    print("collinear fallback: boards, lines, fully parallel trials", *lines)


def normalized(points):
    """Quotient the triangular lattice by translation and its twelve symmetries."""
    assert all((x-y) % 2 == 0 for x, y in points)
    keys = []
    for _ in range(6):
        for sign in (1, -1):
            A = [(x, sign*y) for x, y in points]
            a, b = min(A)
            keys.append(tuple(sorted((x-a, y-b) for x, y in A)))
        points = [((x-3*y)//2, (x+y)//2) for x, y in points]
    return min(keys)


def norm(P, Q, d=3):
    """Four times the squared distance."""
    return (P[0]-Q[0])**2 + d*(P[1]-Q[1])**2


def core_witness(S):
    """Return ten indices witnessing at most six labels."""
    E = defaultdict(list)
    for i, j in combinations(range(len(S)), 2):
        E[norm(S[i], S[j])].append((i, j))

    def cover(edges, rest):
        if not edges:
            return ()
        if rest:
            for i in edges[0]:
                answer = cover([e for e in edges if i not in e], rest-1)
                if answer is not None:
                    return (i,)+answer
        return None

    for T in combinations(sorted(E, key=lambda k: (len(E[k]), k)), len(E)-6):
        omitted = cover([e for k in T for e in E[k]], len(S)-10)
        if omitted is not None:
            W = tuple(i for i in range(len(S)) if i not in omitted)[:10]
            assert len(W) == 10 and len({norm(S[i], S[j]) for i, j in combinations(W, 2)}) <= 6
            return W
    raise AssertionError("Missing ten-site core")


def boards(L):
    line = {(0, 0), (2, 0)}
    candidates = defaultdict(set)
    for a, b in product(L, repeat=2):
        x = 1+a-b
        h = 4*a-x*x
        if h < 0:
            continue
        if h == 0:
            line.add((x, 0))
            continue
        y = max(v for v in range(1, isqrt(h)+1) if h % (v*v) == 0)
        d = h//(y*y)
        candidates[d].update(((x, y), (x, -y)))
    assert len(line) < 16
    for d, points in sorted(candidates.items()):
        yield d, [(0, 0), (2, 0)] + sorted(points | (line-{(0, 0), (2, 0)}))


def cliques(B, L):
    allowed = {4*a for a in L}
    later = [sum(1 << j for j in range(i+1, len(B)) if norm(P, B[j]) in allowed)
             for i, P in enumerate(B)]
    assert (later[0] == (1 << len(B))-2 and later[1] == (1 << len(B))-4)

    def dfs(mask, chosen):
        if len(chosen) >= 16:
            yield tuple(B[i] for i in chosen)
        while mask and len(chosen)+mask.bit_count() >= 16:
            low = mask & -mask
            mask ^= low
            i = low.bit_length()-1
            yield from dfs(mask & later[i], chosen+(i,))

    yield from dfs(later[1], (0, 1))


def atlas(models_only):
    records = []
    checks = (
        (46, (88, 0, 0, 0), (2, 0, 0, 0)),
        (52, (12484, 2320, 264, 14), (127, 26, 5, 1)),
        (56, (578, 0, 0, 0), (6, 0, 0, 0)),
        (50, (58, 0, 0, 0), (1, 0, 0, 0)),
    )
    for index, L in enumerate(PALETTES):
        board_size, expected_raw, expected_counts = checks[index]
        large = [(d, B) for d, B in boards(L) if len(B) >= 16]
        assert len(large) == 1
        d, B = large[0]
        assert d == 3 and len(B) == board_size
        raw = Counter()
        seen = set()
        for S in cliques(B, L):
            assert len(S) <= 19
            if {norm(P, Q) for P, Q in combinations(S, 2)} != {4*a for a in L}:
                continue
            raw[len(S)] += 1
            seen.add(normalized(S))
        counts = Counter(map(len, seen))
        for S in sorted(seen, key=lambda S: (len(S), S)):
            assert {norm(P, Q) for P, Q in combinations(S, 2)} == {4*a for a in L}
            W = core_witness(S)
            records.append(dict(labels=L, points=S, core=W))
            if len(S) == 19:
                hexagon = [(x, y) for x in range(-4, 5) for y in range(-2, 3)
                           if (x-y) % 2 == 0 and x*x+3*y*y <= 16]
                assert S == normalized(hexagon)
        assert tuple(raw[k] for k in range(16, 20)) == expected_raw
        assert tuple(counts[k] for k in range(16, 20)) == expected_counts
        if not models_only:
            print("palette", index, "board", board_size, "rooted", *expected_raw,
                  "shapes", *expected_counts)

    # One-site extensions. Deletion preserves the unit scale for all these parents.
    ids = {q["points"]: i for i, q in enumerate(records)}
    assert len(ids) == len(records) == 168
    parents = defaultdict(set)
    for S, i in ids.items():
        if len(S) == 16:
            continue
        for j in range(len(S)):
            T = S[:j]+S[j+1:]
            assert min(norm(P, Q) for P, Q in combinations(T, 2)) == 4
            parents[ids[normalized(T)]].add(i)
    maximal = []
    for i, q in enumerate(records):
        q["extensions"] = sorted(parents[i])
        if not parents[i]:
            maximal.append(i)
    counts = Counter((len(q["points"]), len(q["extensions"])) for q in records)
    assert counts == {(16, 0): 7, (16, 1): 12, (16, 2): 47, (16, 3): 70,
                      (17, 1): 13, (17, 2): 13, (18, 0): 1, (18, 1): 4, (19, 0): 1}
    if not models_only:
        print("maximal model indices", *maximal)

    data = json.dumps(records, separators=(",", ":")) + "\n"
    if models_only:
        sys.stdout.write(data)
        return
    assert len(records) == 168
    digest = sha256(data.encode("ascii")).hexdigest()
    assert digest == "d5ce63d8292c06bb99b51f8dc177e2ef7b5f17365246225a123a83576ab9c413"
    print("models", len(records), "sha256", digest)


def guards():
    tests = 0
    for L in PALETTES:
        for R in (9, 12):
            for x, y, z in combinations_with_replacement(L, 3):
                assert det(R, R, R, x, y, z)
                tests += 1
    assert tests == 888
    print("nonzero three-ray determinants", tests)


if __name__ == "__main__":
    args = sys.argv[1:]
    models = args == ["--models"]
    if not models:
        if len(args) == 3:
            primary([Path(a).read_bytes() for a in args])
        elif args:
            raise SystemExit("usage: verify.py [--models | L10.json solutions.json fewdist.py]")
        guards()
    atlas(models)
