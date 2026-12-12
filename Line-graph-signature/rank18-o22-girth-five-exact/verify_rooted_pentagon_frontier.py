#!/usr/bin/env python3
"""Exact 22-vertex rooted frontier; no ambient graph generation."""
import argparse
from collections import Counter
from itertools import combinations, permutations, product
from math import comb
from time import monotonic

N = 22
CAP = 72_160
SECONDS = 15
START = monotonic()
RING = tuple((i, (i + 1) % 5) for i in range(5))
PORTS = tuple((i, 5 + i) for i in range(5))
ARM_VERTICES = tuple((10 + 2 * i, 11 + 2 * i) for i in range(5))
ARMS = tuple((5 + i, u) for i in range(5) for u in ARM_VERTICES[i])
BASE = RING + PORTS + ARMS
BOUND = (20 * 3200, 6 * 1360)
assert sum(BOUND) == CAP


def links(A):
    return tuple((v, w) for v, near in enumerate(A) for w in sorted(near) if v < w)


def graph(edges):
    A = [set() for _ in range(N)]
    for v, w in edges:
        assert v != w and w not in A[v] and v not in A[w]
        A[v].add(w)
        A[w].add(v)
    assert all(len(near) == 3 for near in A)
    return A


def radius_two_tree(A):
    for v, nbr in enumerate(A):
        seen = nbr | {v}
        for w in nbr:
            for z in A[w] - {v}:
                if z in seen:
                    return False
                seen.add(z)
    return True


def cycles(A, length):
    out = []
    def search(path, used, r):
        v = path[-1]
        if len(path) == length:
            if r in A[v] and path[1] < v:
                out.append(path)
            return
        for w in sorted(A[v] - used):
            if w > r:
                search(path + (w,), used | {w}, r)
    for r in range(N):
        search((r,), {r}, r)
    return out


def matchings(a, b):
    """All 7 matchings of one labelled 2 x 2 block, once each."""
    return ((),) + tuple(((u, v),) for u in a for v in b) + tuple(tuple(zip(a, x)) for x in permutations(b))


def rooted_keys(A, pentagons):
    """All labels compatible with the rooted representation."""
    for p in pentagons:
        for orientation in (p, p[::-1]):
            for i in range(5):
                order = orientation[i:] + orientation[:i]
                ext = [(A[v] - set(order)).pop() for v in order]
                assert len(set(ext)) == 5
                pairs = [tuple(sorted(A[v] - set(order))) for v in ext]
                assert all(len(x) == 2 for x in pairs)
                free = set(range(N)) - set(order) - set(ext) - {v for a in pairs for v in a}
                assert len(free) == 2
                for reflection in product((0, 1), repeat=5):
                    arms = tuple(x for p, r in zip(pairs, reflection) for x in (p[r], p[1-r]))
                    for other in permutations(sorted(free)):
                        label = order + tuple(ext) + arms + other
                        assert len(set(label)) == N
                        pos = {v: j for j, v in enumerate(label)}
                        yield tuple(sorted(tuple(sorted((pos[u], pos[v]))) for u, v in links(A)))


def audit_cuts(A):
    es = links(A)
    edge_id = {e: i for i, e in enumerate(es)}
    ng = [[(v, edge_id[tuple(sorted((u, v)))]) for v in A[u]] for u in range(N)]
    for k in (1, 2, 3):
        for omit in combinations(range(len(es)), k):
            seen = {0}
            stack = [0]
            while stack:
                u = stack.pop()
                for v, i in ng[u]:
                    if i not in omit and v not in seen:
                        seen.add(v)
                        stack.append(v)
            assert len(seen) == N or (k == 3 and len(seen) in (1, N - 1))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compare", help="Optional exact BFS dump to compare independently")
    args = parser.parse_args()
    coefficients = Counter()
    trials = [0, 0]
    passed_girth = [0, 0]
    passed_penta = [0, 0]
    passed_penta_hex = [0, 0]
    isotypes = [0, 0]
    pent_counts = Counter()
    represented = {}
    reps = []
    blocks = [matchings(ARM_VERTICES[i], ARM_VERTICES[(i + 2) % 5]) for i in range(5)]
    assert all(len(block) == len(set(block)) == 7 for block in blocks)
    for index, opts in enumerate(product(*blocks)):
        if index % 64 == 0 and monotonic() - START >= SECONDS:
            raise RuntimeError("hard time cap, no completeness claim")
        inside = sum(opts, ())
        coefficients[len(inside)] += 1
        if len(inside) not in (7, 8):
            continue
        t = len(inside) - 7
        deg = Counter(u for e in inside for u in e)
        one = [u for u in range(10, 20) if deg[u] == 1]
        two = [u for u in range(10, 20) if deg[u] == 0]
        assert len(one) + 2 * len(two) == 6 - 2*t
        x_need = 3 - t - len(two)
        assert x_need >= 0 and 2*x_need == len(one)
        optional_edge = ((20, 21),) if t else ()
        forced = tuple((u, x) for u in two for x in (20, 21))
        assert comb(len(one), x_need) <= (6 if t else 20)
        for pick in combinations(one, x_need):
            trials[t] += 1
            assert trials[t] <= BOUND[t] and sum(trials) <= CAP
            A = graph(BASE + inside + optional_edge + forced
                      + tuple((u, 20 if u in pick else 21) for u in one))
            if not radius_two_tree(A):
                continue
            passed_girth[t] += 1
            penta = cycles(A, 5)
            assert penta and tuple(range(5)) in penta
            psets = [set(p) for p in penta]
            if any(p & q for p, q in combinations(psets, 2)):
                continue
            passed_penta[t] += 1
            if any(p & set(h) for h in cycles(A, 6) for p in psets):
                continue
            passed_penta_hex[t] += 1
            key = links(A)
            if key in represented:
                continue
            id0 = len(reps)
            siblings = set(rooted_keys(A, penta))
            assert key in siblings and not siblings.intersection(represented)
            for twin in siblings:
                represented[twin] = id0
            audit_cuts(A)
            isotypes[t] += 1
            pent_counts[len(penta)] += 1
            reps.append((t, key))
            print("rooted-isotype", id0, "leftover-joined", t,
                  "pentagons", len(penta), "labelings", len(siblings), ":",
                  *(f"{u}-{v}" for u, v in key))
    assert [coefficients[i] for i in range(11)] == [1, 20, 170, 800, 2280, 4064, 4560, 3200, 1360, 320, 32]
    assert len(represented) == sum(passed_penta_hex)
    assert trials == [35840, 6880]
    assert passed_girth == [10560, 3200]
    assert passed_penta == [7360, 1920]
    assert passed_penta_hex == [640, 640]
    assert isotypes == [2, 2] and pent_counts == {1: 4}
    assert len(reps) == 4 and len(represented) == 1280
    print("arm-coefficients", *(coefficients[i] for i in range(11)))
    print("labelled-completions", *trials)
    print("girth-pass", *passed_girth)
    print("disjoint-pentagons-pass", *passed_penta)
    print("disjoint-pentagon-hexagon-pass", *passed_penta_hex)
    print("rooted-isotypes-by-leftover-edge", *isotypes)
    print("pentagons-per-isotype", sorted(pent_counts.items()))
    if args.compare:
        matched = set()
        with open(args.compare, encoding="utf-8") as f:
            for row in f:
                if not row.startswith("seed "):
                    continue
                es = [tuple(map(int, e.split("-"))) for e in row.split(":")[1].split()]
                A = graph(es)
                keys = set(rooted_keys(A, cycles(A, 5)))
                ids = {represented[k] for k in keys}
                assert len(ids) == 1 and not (ids & matched)
                matched |= ids
        assert len(matched) == len(reps)
        print("independent-BFS-isotypes-matched", len(matched))
    assert monotonic() - START < SECONDS, "time cap exceeded"


if __name__ == "__main__":
    main()
