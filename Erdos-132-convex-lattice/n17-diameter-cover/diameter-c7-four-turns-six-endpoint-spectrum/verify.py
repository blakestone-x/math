#!/usr/bin/env python3
"""Seven diameter-cycle vertices with <=6 endpoint labels, four distinct turns.

Usage: python verify.py /path/to/planar-distance-sets/seven-distances/certificates/L7.json
Upstream pinned revision c2b14bc8c617fbcb1ef8eea993b1185acc4d5642.
"""
import collections
import hashlib
import itertools
import json
import pathlib
import sys

import sympy as sp

L7 = "ab9db2a15ace697740f3dee3af1516301d498f41"
IDS = {3352, 3538, 3541, 4343}
PAIRS = list(itertools.combinations(range(7), 2))

def cycle_walk(p, c):
    N = [[] for _ in range(7)]
    E = [e for e, col in zip(PAIRS, p) if col == c]
    if len(E) != 7:
        return None
    for i, j in E:
        N[i].append(j)
        N[j].append(i)
    if any(len(A) != 2 for A in N):
        return None
    walk = [0, min(N[0])]
    while len(walk) < 7:
        j = next(i for i in N[walk[-1]] if i != walk[-2])
        if j in walk:
            return None
        walk.append(j)
    assert walk[0] in N[walk[-1]]
    return walk

def eliminate_3352(p, c):
    assert max(p) == 5 and p[0] == 0 and c == 3
    X = sp.symbols("x1:6")
    labels = (sp.Integer(1),) + X
    M = [[sp.Integer(0) for j in range(7)] for i in range(7)]
    for (i, j), h in zip(PAIRS, p):
        M[i][j] = M[j][i] = labels[h]
    Gram2 = sp.Matrix([[M[0][i] + M[0][j] - M[i][j] for j in range(1, 7)]
                       for i in range(1, 7)])
    equations = [Gram2.extract(T, T).det()
                 for T in itertools.combinations(range(6), 3)]
    G = sp.groebner(equations, *X, order="grevlex", domain=sp.QQ)
    P = sp.Integer(1)
    for f in list(X) + [a-b for a, b in itertools.combinations(labels, 2)]:
        P = G.reduce(sp.expand(P*f))[1]
    assert P != 0
    w = sp.Symbol("w")
    H = sp.groebner([*G.exprs, w*P-1], w, *X, order="grevlex", domain=sp.QQ)
    assert H.exprs != [1]
    g = 4*labels[c]-1
    r = H.reduce(g)[1]
    assert r == 0
    print("3352 saturation forces diameter square = 1/4 versus normalized label 0 = 1")
    print("rank basis size", len(G.exprs), "saturated basis size", len(H.exprs),
          "remainder of 4*x3-1", r)

def run(raw):
    assert hashlib.sha1(("blob %d\0" % len(raw)).encode()+raw).hexdigest() == L7
    patterns = json.loads(raw)["patterns"]
    assert len(patterns) == 4667
    counts, cyclic, four = collections.Counter(), 0, {}
    for i, p in enumerate(patterns):
        assert len(p) == len(PAIRS)
        C = dict(zip(PAIRS, p))
        def label(a, b):
            return C[tuple(sorted((a, b)))]
        found = False
        for c in range(max(p)+1):
            walk = cycle_walk(p, c)
            if walk is None:
                continue
            found = True
            # Star traversal is by hull step 3; 5 is its inverse mod 7.
            A = [walk[5*j % 7] for j in range(7)]
            L = [label(A[j], A[(j+1) % 7]) for j in range(7)]
            D = [label(A[j], A[(j+2) % 7]) for j in range(7)]
            k = len(set(L))
            counts[k] += 1
            if k == 4:
                assert i not in four
                four[i] = p, c, L, D
        cyclic += int(found)
    assert cyclic == 46 and counts == {1: 3, 2: 15, 3: 26, 4: 4}
    assert set(four) == IDS
    print("L7 patterns", len(patterns), "cycle-bearing patterns", cyclic,
          "turn-label count by candidate color", sorted(counts.items()))
    for i, (p, c, L, D) in sorted(four.items()):
        print(i, "diameter color", c, "side labels", *L, "offset-two labels", *D)
        S = set(zip(L, D))
        if i == 3352:
            eliminate_3352(p, c)
        else:
            bad = sorted((a, b) for a, b in S if (b, a) in S)
            assert bad
            print(i, "contradiction from strict side/chord inequalities", bad[0])

if __name__ == "__main__":
    run(pathlib.Path(sys.argv[1]).read_bytes())
