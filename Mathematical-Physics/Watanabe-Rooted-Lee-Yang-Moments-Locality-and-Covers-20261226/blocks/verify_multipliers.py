"""Exact checks of multipliers.md with integer fields and rational bonds.
Run with python3 verify_multipliers.py (SymPy 1.14). No floating-point root estimates.
"""
from collections import defaultdict
from functools import cache
from itertools import combinations, product
from math import comb, prod
from sympy import Symbol, intervals


def projected_mask(n, edges, y, mask):
    # Enumerate all simple paths between marked sites, then collapse every
    # remaining component to its unique contact with the path union.
    nbrs = [set() for i in range(n)]
    for i, j in edges:
        nbrs[i].add(j)
        nbrs[j].add(i)
    core = {i for i in range(n) if y[i]}

    def include_paths(i, end, seen):
        if i == end:
            core.update(seen)
            return
        for j in nbrs[i]-seen:
            include_paths(j, end, seen|{j})

    for i, j in combinations(sorted(core), 2):
        include_paths(i, j, {i})

    def contact(i):
        if i in core:
            return i
        seen, frontier = {i}, {i}
        while frontier:
            frontier = set().union(*(nbrs[j] for j in frontier)) - seen
            if frontier & core:
                assert len(frontier & core) == 1
                return min(frontier & core)
            seen.update(frontier)
        raise RuntimeError("Disconnected graph")

    parity = 0
    for i in range(n):
        if mask & (1 << i):
            parity ^= 1 << contact(i)
    return parity


def check_graph(name, n, edges, directions):
    # exp(-2J_i) = p_i/q_i, with a common positive scaling of all weights.
    bonds = [(u, v, k+1, 2*k+5) for k, (u, v) in enumerate(edges)]
    atoms = []
    for sigma in product((1, -1), repeat=n):
        minus = sum(1 << i for i in range(n) if sigma[i] == -1)
        w = prod(q if sigma[i] == sigma[j] else p for i, j, p, q in bonds)
        atoms.append((minus, w))
    def multiplier(b, kind, mask):
        sign = (-1)**((mask & b).bit_count())
        if kind == 0:
            return sign
        if kind == 1:
            # Four-leg star integrated at a hidden site without external field.
            return sign*sum(prod(k+2 if (b >> k) & 1 == t else 1 for k in range(4))
                            for t in [0, 1])
        if kind == 2:
            # Identify sites 1,2 and sites 2,3. This is the infinite-bond limit.
            return sign*int(((b >> 1) & 7) in (0, 7))
        # 3 + sum_{0<=i<j<4} sigma_i sigma_j is the Lee-Yang weight
        # corresponding to the polynomial 3 + e_2(x_0,x_1,x_2,x_3).
        # For Re(x)>0, e_2(x) lies outside the negative real axis by
        # Grace-Walsh-Szego coincidence, so the polynomial is zero-free.
        m = 4-2*(b & 15).bit_count()
        return sign*(3+(m*m-4)//2)

    def effective_support(kind, mask):
        return [idx for idx in range(1 << n) if sum(
            (-1)**((idx & b).bit_count())*multiplier(b, kind, mask)
            for b, _ in atoms) != 0]

    weights = [(kind, mask) for kind in range(4)
               for mask in range(1 << n) if mask.bit_count() % 2 == 0]
    support = [effective_support(*z) for z in weights]
    x = Symbol("x")
    earlier = ties = 0

    @cache
    def term(n_pos, n_neg):
        # Re((1+i tan t)^n_pos (1-i tan t)^n_neg), as a polynomial in tan^2 t.
        return sum((-x)**k*sum((-1)**d*comb(n_neg, d)*comb(n_pos, 2*k-d)
                                for d in range(2*k+1))
                   for k in range((n_pos+n_neg)//2+1))

    for y in directions:
        total = sum(y)
        assert len(y) == n and min(y) >= 0 and total >= 2
        h = [(b, w, sum(y[i] for i in range(n) if b & (1 << i))) for b, w in atoms]
        polys, masks = [], []
        for kind, mask in weights:
            by_minus = defaultdict(int)
            for b, w, k in h:
                by_minus[k] += multiplier(b, kind, mask)*w
            assert sum(by_minus.values()) > 0
            polys.append(sum(w*term(total-k, k) for k, w in by_minus.items()))
            masks.append(mask)
        first = {}
        # SymPy isolates roots jointly over Q and records exactly which
        # polynomials vanish on each rational isolating interval.
        for rank, ((lo, hi), vanishes) in enumerate(intervals(polys, strict=True)):
            if hi <= 0:
                continue
            assert lo >= 0
            for j in vanishes:
                first.setdefault(j, rank)
        assert len(first) == len(masks)
        for j, m in enumerate(masks[1:], 1):
            expected = all(projected_mask(n, edges, y, i) == 0 for i in support[j])
            assert first[j] <= first[0]
            assert (first[j] == first[0]) == expected
            earlier += int(not expected)
            ties += int(expected)
    print(f"{name}, {len(directions)} directions, {earlier} strict, {ties} equal")
    return earlier, ties


def rays(n):
    return [[1]*n, [1+(k % 3) for k in range(n)], [2]+[0]*(n-1)] + [
        [int(k in (i, j)) for k in range(n)] for i, j in combinations(range(n), 2)]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    results = [
        check_graph("complete K5", 5, list(combinations(range(5), 2)), rays(5)),
        check_graph("bipartite K3,3", 6, list(product(range(3), range(3, 6))), rays(6)),
        check_graph("triangles with pendant", 6,
                    [(0,1),(1,2),(2,0),(2,3),(3,4),(4,2),(4,5)], rays(6)),
        check_graph("parallel edges and bridge", 5,
                    [(0,1),(1,2),(2,0),(2,3),(3,4),(3,4)], rays(5)),
    ]
    a, b = map(sum, zip(*results))
    print(f"Verified {a+b} multipliers, {a} strict and {b} equal.")
