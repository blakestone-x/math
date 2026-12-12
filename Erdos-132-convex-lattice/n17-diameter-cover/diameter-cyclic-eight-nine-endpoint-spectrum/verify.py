#!/usr/bin/env python3
"""Check only cyclic diameter graphs on eight or nine endpoints.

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
    "certificates/L8.json": "809cfc07fe0d00eb76d8014f479d848981466b1a",
    "fourteen/solutions8.json": "b5fe35e99b15c041b1b843955c3cca9b3de252a2",
    "certificates/L9.json": "1af9e30a2612fa9bbd7264b56d7a6e232ee03d31",
    "fifteen/solutions9.json": "5ce4dbc4d289fea9be3faa707068c88035da2a5d",
    "fewdist.py": "0beea0805d687670e8ecae5c9e04b10ac6771131",
}
EXPECT = {
    8: ((4, 4), {(6, False): 2}, {
        (149, 0, 4, 3): (1, 0, 1, 2),
        (1452, 0, 2, 4): (4, 0, 1, 5),
    }),
    9: ((9, 11), {(4, True): 3, (6, False): 3}, {
        (98, 1, 0, 1): (7, 3, 3, 12),
        (113, 0, 1, 3): (2, 0, 1, 3),
        (351, 0, 0, 0): (1, 0, 1, 2),
    }),
}

def git_id(raw):
    return hashlib.sha1(("blob %d\0" % len(raw)).encode() + raw).hexdigest()

def cyclic_eligible(n, E):
    if len(E) != n:
        return False
    neighbors = [set() for _ in range(n)]
    for i, j in E:
        neighbors[i].add(j)
        neighbors[j].add(i)
    visited, todo = {0}, [0]
    while todo:
        for j in neighbors[todo.pop()] - visited:
            visited.add(j)
            todo.append(j)
    if len(visited) != n:
        return False
    body = {i for i, N in enumerate(neighbors) if len(N) > 1}
    if len(body) < 3 or len(body) % 2 == 0:
        return False
    if any(len(neighbors[i] & body) != 2 for i in body):
        return False
    if any(all(i in T or j in T for i, j in E)
           for T in itertools.combinations(range(n), 3)):
        return False
    return True

def extensions(fd, C, D, old, sign):
    n = len(C.points)
    assert n in (8, 9) and len(old) == 5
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
    for T in itertools.combinations(range(n), 3):
        consider(fd._locate(C, T, 0, 0, 0))
    # Every (n-4)-subset of the anchors contains a selected triple.
    triples = fd.anchor_triples(C, n-4)
    assert all(any(set(T) <= set(U) for T in triples)
               for U in itertools.combinations(range(n), n-4))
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
    for name, h in FILES.items():
        assert git_id(blobs[name]) == h, (name, git_id(blobs[name]))
    fd = types.ModuleType("fewdist")
    exec(compile(blobs["fewdist.py"], "fewdist.py", "exec"), fd.__dict__)
    for n, pf, sf in [(8, "certificates/L8.json", "fourteen/solutions8.json"),
                      (9, "certificates/L9.json", "fifteen/solutions9.json")]:
        pairs = list(itertools.combinations(range(n), 2))
        patterns = json.loads(blobs[pf])["patterns"]
        data = json.loads(blobs[sf])["by_pattern"]
        assert len(patterns) == len(data) == {8: 1565, 9: 635}[n]
        fields = {}
        pcount = ccount = 0
        recovered, residues = collections.Counter(), {}
        for i, (p, row) in enumerate(zip(patterns, data)):
            assert len(p) == len(pairs)
            eligible = [c for c in range(max(p)+1)
                        if cyclic_eligible(n, [e for e, col in zip(pairs, p) if col == c])]
            if not eligible:
                continue
            pcount += 1
            ccount += len(eligible)
            assert not row.get("flexible")
            for j, r in enumerate(row["solutions"]):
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
                        assert not C.collinear(*C.points[:3])
                        y = fd._locate(C, (0, 1, 2), 0, 0, 0)
                        cocyclic = len({C.d2(y, p0) for p0 in C.points}) == 1
                        key = (i, j, k, c)
                        recovered[len(D), cocyclic] += 1
                        print(n, "rigid", *key, "lengths", len(D),
                              "cocyclic" if cocyclic else "noncocyclic")
                        if not cocyclic:
                            assert len(D) == 6
                            residues[key] = extensions(fd, C, D[c], set(D)-{D[c]}, sign)
                            print(n, "extensions", *key, "candidates/edges/maximum/states",
                                  *residues[key])
                            assert residues[key][2] < 17-n
        assert ((pcount, ccount), recovered, residues) == EXPECT[n]
        print(n, "eligible patterns", pcount, "eligible colors", ccount,
              "no flexible; exact embeddings", sorted(recovered.items()))

if __name__ == "__main__":
    base = pathlib.Path(sys.argv[1])
    run({name: (base / name).read_bytes() for name in FILES})
