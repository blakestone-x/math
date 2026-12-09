#!/usr/bin/env python3
"""Audit all s=8 diameter forests with six or fewer endpoint distances.

Usage: python verify.py /path/to/planar-distance-sets/seven-distances
Use revision c2b14bc8c617fbcb1ef8eea993b1185acc4d5642 of that repository.
"""
import collections
import hashlib
import itertools
import json
import pathlib
import sys
import types

FILES = {
    "certificates/L8.json": "809cfc07fe0d00eb76d8014f479d848981466b1a",
    "fourteen/solutions8.json": "b5fe35e99b15c041b1b843955c3cca9b3de252a2",
    "fewdist.py": "0beea0805d687670e8ecae5c9e04b10ac6771131",
}
FLEX = {
    597: ([2, 3], ["x2 + x3 - x5/2 - 1/2"]),
    1081: ([1], ["x1 - x3/2 - x4/2"]),
    1156: ([3], ["x1 - 2*x3 + x4"]),
    1562: ([0, 1, 2, 3, 4], [
        "x1 - 2*x5 + 1", "x2 + x3 - 2*x5",
        "x3**2 - 2*x3*x5 + x5**2 - 2*x5 + 1", "x4 - 2*x5"]),
}

def git_id(raw):
    return hashlib.sha1(("blob %d\0" % len(raw)).encode() + raw).hexdigest()

def forest_perfect_matching(E):
    parent = list(range(8))
    neighbors = [[] for _ in parent]
    def find(x):
        while x != parent[x]:
            x = parent[x]
        return x
    for i, j in E:
        a, b = find(i), find(j)
        if a == b:
            return False
        parent[a] = b
        neighbors[i].append(j)
        neighbors[j].append(i)
    def contains_matching(S):
        if not S:
            return True
        i = min(S)
        return any(j in S and contains_matching(S - {i, j}) for j in neighbors[i])
    return contains_matching(set(range(8)))

def extensions(fd, C, D, old, sign):
    assert len(old) == 5
    assert all(not C.collinear(*T) for T in itertools.combinations(C.points, 3))
    pool, tried = {}, set(C.points)
    def consider(P):
        if P in tried:
            return
        tried.add(P)
        distances = {C.d2(P, Q) for Q in C.points}
        if any(sign(d) <= 0 or sign(D-d) <= 0 for d in distances):
            return
        new = distances - old
        if len(new) <= 2:
            pool[P] = frozenset(new)
    for T in itertools.combinations(range(8), 3):
        consider(fd._locate(C, T, 0, 0, 0))
    # Every 4-subset of the anchors contains a selected triple.
    triples = fd.anchor_triples(C, 4)
    assert all(any(set(T) <= set(U) for T in triples)
               for U in itertools.combinations(range(8), 4))
    for T in triples:
        for r, s, t in itertools.product(old, repeat=3):
            P = fd._locate(C, T, r, s, t)
            if C.d2(P, C.points[T[0]]) == r:
                consider(P)

    Q = list(pool)
    new = [pool[P] for P in Q]
    edge = {}
    for a, b in itertools.combinations(range(len(Q)), 2):
        d = C.d2(Q[a], Q[b])
        labels = new[a] | new[b] | ({d} if d not in old else set())
        if 0 < sign(d) and 0 < sign(D-d) and len(labels) <= 2:
            edge[a, b] = frozenset(labels)
    maximum = states = 0
    def visit(chosen, todo, labels):
        nonlocal maximum, states
        maximum = max(maximum, len(chosen))
        states += 1
        for j in todo:
            used = labels | new[j]
            for i in chosen:
                used |= edge[i, j]
            if len(used) <= 2:
                visit(chosen + [j], [k for k in todo if k > j and (j, k) in edge], used)
    visit([], list(range(len(Q))), frozenset())
    return len(Q), len(edge), maximum, states

def run(blobs):
    for x in FILES:
        assert git_id(blobs[x]) == FILES[x], (x, git_id(blobs[x]))
    fd = types.ModuleType("fewdist")
    exec(compile(blobs["fewdist.py"], "fewdist.py", "exec"), fd.__dict__)
    patterns = json.loads(blobs["certificates/L8.json"])["patterns"]
    saved = json.loads(blobs["fourteen/solutions8.json"])["by_pattern"]
    pairs = list(itertools.combinations(range(8), 2))
    assert len(patterns) == len(saved) == 1565
    assert sum(bool(x.get("flexible")) for x in saved) == 14
    assert sum(len(x.get("solutions", ())) for x in saved) == 1567
    candidate_patterns = 0
    candidate_colors = 0
    flex_seen = set()
    recovered = collections.Counter()
    residues = {}
    fields = {}
    for i, (p, data) in enumerate(zip(patterns, saved)):
        E = [[uv for uv, color in zip(pairs, p) if color == c]
             for c in range(max(p) + 1)]
        eligible = [c for c, M in enumerate(E)
                    if forest_perfect_matching(M)]
        if not eligible:
            continue
        candidate_patterns += 1
        candidate_colors += len(eligible)
        if data.get("flexible"):
            colors, equations = FLEX[i]
            assert eligible == colors
            actual = {fd.sp.expand(fd.sp.sympify(b)) for b in data["basis"]}
            assert {fd.sp.expand(fd.sp.sympify(b)) for b in equations} <= actual
            print("flexible", i, "matching colors", *eligible)
            flex_seen.add(i)
            if i == 1562:
                M = E[4]
                mate = {x: y for p0, p1 in M for x, y in [(p0, p1), (p1, p0)]}
                color = dict(zip(pairs, p))
                assert all(color[u, v] == color[tuple(sorted((mate[u], mate[v])))]
                           for u, v in pairs)
                print("flexible 1562 color-4 preserving involution", M)
            continue
        for j, row in enumerate(data["solutions"]):
            sol = fd.LengthSolution.from_json(p, row, fields)
            D, K = sol.lengths, sol.field
            assert len(set(D)) == len(D)
            for k in sol.embeddings:
                def sign(z):
                    return K.sign(z, k) if K else (z > 0) - (z < 0)
                for c in eligible:
                    if any(c != l and sign(D[c] - z) <= 0 for l, z in enumerate(D)):
                        continue
                    C = sol.realisation(k)
                    assert not C.collinear(*C.points[:3])
                    ctr = fd._locate(C, (0, 1, 2), 0, 0, 0)
                    cocyclic = len({C.d2(ctr, P) for P in C.points}) == 1
                    key = (i, j, k, c)
                    recovered[len(D), cocyclic] += 1
                    print("rigid", i, j, k, "color", c, "lengths", len(D),
                          "cocyclic" if cocyclic else "noncocyclic")
                    if not cocyclic:
                        assert len(D) == 6
                        residues[key] = extensions(fd, C, D[c], set(D) - {D[c]}, sign)
                        print("extensions", *key, "candidates/edges/maximum/states", *residues[key])
                        assert residues[key][2] < 9
    assert flex_seen == set(FLEX)
    assert (candidate_patterns, candidate_colors) == (306, 439)
    assert recovered == {(4, True): 5, (5, True): 6, (6, False): 5, (6, True): 14}
    assert residues == {
        (443, 0, 2, 2): (3, 1, 2, 5),
        (744, 0, 0, 4): (1, 0, 1, 2),
        (1300, 0, 1, 5): (7, 3, 3, 12),
        (1367, 0, 1, 4): (1, 0, 1, 2),
        (1549, 0, 1, 5): (7, 5, 3, 15),
    }
    print("patterns 1565; exact saved solution/field records 1567; flexible 14")
    print("matching-color patterns", candidate_patterns, "matching colors", candidate_colors)
    print("rigid maximum forest-perfect-matching occurrences", sorted(recovered.items()))

if __name__ == "__main__":
    base = pathlib.Path(sys.argv[1])
    run({name: (base / name).read_bytes() for name in FILES})
