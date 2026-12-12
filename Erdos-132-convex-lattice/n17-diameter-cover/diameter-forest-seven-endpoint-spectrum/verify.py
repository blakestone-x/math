#!/usr/bin/env python3
"""Scope: nine diameter endpoints with forest, or a strictly convex ten-point core.

Usage: python verify.py /path/to/planar-distance-sets/seven-distances
Revision c2b14bc8c617fbcb1ef8eea993b1185acc4d5642.
"""
import collections
import hashlib
import itertools
import json
import pathlib
import sys
import types

FILES = {
    "certificates/L9.json": "1af9e30a2612fa9bbd7264b56d7a6e232ee03d31",
    "fifteen/solutions9.json": "5ce4dbc4d289fea9be3faa707068c88035da2a5d",
    "data/L10.json": "b49a49d183e5d6a8187af99674c472ea651765d8",
    "data/solutions.json": "1846a0723a220a7f1db69ff42a62055ca57402cb",
    "fewdist.py": "0beea0805d687670e8ecae5c9e04b10ac6771131",
}

def git_id(raw):
    return hashlib.sha1(("blob %d\0" % len(raw)).encode() + raw).hexdigest()

def spanning_forest_with_four_matching_edges(n, E):
    if len({v for edge in E for v in edge}) != n:
        return False
    parents = list(range(n))
    def find(x):
        while x != parents[x]:
            x = parents[x]
        return x
    for u, v in E:
        a, b = find(u), find(v)
        if a == b:
            return False
        parents[a] = b
    def match(remaining, k):
        if not k:
            return True
        for i, (a, b) in enumerate(remaining):
            if match([e for e in remaining[i+1:] if a not in e and b not in e], k-1):
                return True
        return False
    return match(E, 4)

def strictly_convex(C, sign):
    P = C.points
    if any(C.collinear(*T) for T in itertools.combinations(P, 3)):
        return False
    def sided(A, B, C):
        return sign((B[0]-A[0])*(C[1]-A[1]) - (B[1]-A[1])*(C[0]-A[0]))
    for p in P:
        if not any(len({sided(p, q, r) for r in P if r not in (p, q)}) == 1
                   for q in P if q != p):
            return False
    return True

def ten_extensions(fd, C, old, sign):
    assert len(old) == 6 and len(C.points) == 10
    pool, seen = set(), set(C.points)
    def consider(P):
        if P in seen:
            return
        seen.add(P)
        radii = {C.d2(P, Q) for Q in C.points}
        if all(sign(r) > 0 for r in radii) and len(radii-old) <= 2:
            pool.add(P)
    for T in itertools.combinations(range(10), 3):
        consider(fd._locate(C, T, 0, 0, 0))
    triples = fd.anchor_triples(C, 6)
    assert all(any(set(T) <= set(U) for T in triples)
               for U in itertools.combinations(range(10), 6))
    for T in triples:
        for r, s, t in itertools.product(old, repeat=3):
            P = fd._locate(C, T, r, s, t)
            if C.d2(P, C.points[T[0]]) == r:
                consider(P)
    return len(pool)

def run(blobs):
    for f, h in FILES.items():
        assert git_id(blobs[f]) == h, (f, git_id(blobs[f]))
    fd = types.ModuleType("fewdist")
    exec(compile(blobs["fewdist.py"], "fewdist.py", "exec"), fd.__dict__)
    for n, pf, sf in [(9, "certificates/L9.json", "fifteen/solutions9.json"),
                      (10, "data/L10.json", "data/solutions.json")]:
        pairs = list(itertools.combinations(range(n), 2))
        pats, saved = json.loads(blobs[pf])["patterns"], json.loads(blobs[sf])
        data = saved["by_pattern"] if n == 9 else [{"solutions": r} for r in saved]
        assert len(pats) == len(data) == {9: 635, 10: 228}[n]
        assert sum(bool(r.get("flexible")) for r in data) == (2 if n == 9 else 0)
        fields = {}
        eligible_patterns = eligible_colors = 0
        recovered = collections.Counter()
        residue = {}
        for i, (p, d) in enumerate(zip(pats, data)):
            assert len(p) == len(pairs)
            eligible = [c for c in range(max(p)+1)
                        if n == 10 or spanning_forest_with_four_matching_edges(
                             n, [e for e, color in zip(pairs, p) if color == c])]
            if not eligible:
                continue
            eligible_patterns += 1
            eligible_colors += len(eligible)
            assert not d.get("flexible")
            for j, r in enumerate(d["solutions"]):
                sol = fd.LengthSolution.from_json(p, r, fields)
                D, F = sol.lengths, sol.field
                assert len(D) == len(set(D))
                for k in sol.embeddings:
                    def sign(x):
                        return F.sign(x, k) if F else (x > 0) - (x < 0)
                    for c in eligible:
                        if any(l != c and sign(D[c]-x) <= 0 for l, x in enumerate(D)):
                            continue
                        C = sol.realisation(k)
                        if n == 10 and not strictly_convex(C, sign):
                            continue
                        assert not C.collinear(*C.points[:3])
                        y = fd._locate(C, (0, 1, 2), 0, 0, 0)
                        cocyclic = len({C.d2(y, p0) for p0 in C.points}) == 1
                        key = (i, j, k, c)
                        recovered[len(D), cocyclic] += 1
                        print(n, "rigid", *key, "lengths", len(D),
                              "cocyclic" if cocyclic else "noncocyclic")
                        if not cocyclic:
                            assert n == 10 and len(D) == 6
                            residue[key] = ten_extensions(fd, C, set(D), sign)
                            print(n, "extension pool", *key, residue[key])
                            assert residue[key] < 7
        if n == 9:
            assert (eligible_patterns, eligible_colors) == (91, 116)
            assert recovered == {(5, True): 4, (6, True): 14}
            assert not residue
        else:
            assert (eligible_patterns, eligible_colors) == (228, 1349)
            assert recovered == {(5, True): 7, (6, True): 28, (6, False): 1}
            assert residue == {(4, 0, 2, 1): 1}
        print(n, "patterns", len(pats), "eligible patterns", eligible_patterns,
              "eligible colors", eligible_colors)
        print(n, "exact embedding occurrences", sorted(recovered.items()))

if __name__ == "__main__":
    base = pathlib.Path(sys.argv[1])
    run({name: (base / name).read_bytes() for name in FILES})
