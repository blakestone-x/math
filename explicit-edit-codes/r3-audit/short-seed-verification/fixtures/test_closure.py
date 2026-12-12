"""Run with Python 3.10+ in this directory. No external dependencies."""
from hashlib import shake_256
from itertools import combinations
from functools import reduce
from operator import xor

from extract import analyse, oriented, reverse, rule
from witness_codec import (Parameters, Bubble, encode, decode, substrings, require,
                           source_index)


def fixture(P, seed):
    x = ''.join(str(a % P.q) for a in shake_256(str(seed).encode()).digest(P.n-64))
    source_index(P, x)
    def site(i):
        p = P.m + (2*P.m+2)*i
        require(p+P.m+1 <= len(x), "fixture too short")
        return Bubble(x[p-P.m:p], x[p], x[p+1:p+P.m+1], str((int(x[p])+1)%P.q))
    return x, site


def triangle(pool):
    # Six separate sites, two appearances of every bubble. The third
    # row can never enlarge the support after the first two have fired.
    return [[pool[j] for j in group]
            for group in ((0,1,2,3), (0,1,4,5), (2,3,4,5))]


def dependence(seed=0):
    P = Parameters(8, 1, 2, 4096)
    x, site = fixture(P, seed)
    supplier = [site(i) for i in range(4)]
    b = supplier[0]
    next_edit = Bubble(b.A, b.V, b.B, str((int(b.V)+1)%P.q))
    unused = [site(i) for i in range(9, 13)]
    a, d, e = triangle([next_edit] + [site(i) for i in range(4, 9)])
    # a needs an earlier supplier. Place it first so closure must rescan.
    groups = [a, unused, supplier, d, e]
    return P, x, oriented(P, groups)


def large(seed=0, both=False):
    P = Parameters(8, 1, 2, 16384)
    x, site = fixture(P, seed)
    groups, sites = [], iter(map(site, range(72)))
    def chain(length):
        last = next(sites)
        for i in range(length):
            group = [reverse(last) if i else last] + [next(sites) for _ in range(3)]
            groups.append(group)
            last = group[-1]
        return last
    a, b, c = chain(P.h-2), chain(2), chain(1)
    # The trigger needs A. B either supplies a second path or is added
    # solely for adjacency. C is an adjacent block that can be discarded.
    groups.append([reverse(a), reverse(b) if both else b, c, next(sites)])
    groups.extend(triangle([next(sites) for _ in range(6)]))
    return P, x, oriented(P, groups)


def exhaustive(P, x, rules, column):
    active = {j for j, g in enumerate(rules)
              if reduce(xor, map(column, g.row), 0) == 0}
    seen = set(substrings(x, P.L))
    while True:
        enabled = {j for j in active if not rules[j].neg.difference(seen)}
        enlarged = seen.union(*(rules[j].pos for j in enabled))
        if enlarged == seen:
            return seen, enabled
        seen = enlarged


def independent(rows):
    # Independent check with packed rows and least-significant pivots.
    lookup, basis = {}, {}
    for row in rows:
        mask = sum(1 << lookup.setdefault(g, len(lookup)) for g in row)
        while mask and (mask & -mask) in basis:
            mask ^= basis[mask & -mask]
        if not mask:
            return False
        basis[mask & -mask] = mask
    return True


def check(P, x, rules, column=lambda edge: 0, brute=False, K=None):
    seen, strict, order, ones, odd, w = analyse(P, x, rules, column, K)
    require((seen, set(order)) == exhaustive(P, x, rules, column), "fixed point")
    if brute:
        rows = list({rules[i].row for i in order})
        bad = any(not reduce(xor, subset) for size in range(1,len(rows)+1,2)
                  for subset in combinations(rows, size))
        require(bad == bool(odd), "exhaustive odd dependence")
    if not odd:
        require(w is None and all(len(rules[i].row & ones)%2 for i in order), "color")
        return None, {}
    require(odd <= set(order) and len(odd)%2 and
            not reduce(xor, (rules[i].row for i in odd)), "odd relation")
    require(any(i not in strict for i in odd), "strict rows cannot be dependent")
    if w.relation:
        require(not reduce(xor, (rules[i].row for i in w.relation)), "relation")
        require(w.relation - {w.trigger} <= set(w.indices), "lost a summand")
    bubbles = [b for i in w.indices for b in rules[i].bubbles]
    bits, stats = encode(P, x, bubbles)
    # Recovery sees only x, parameters and packed bits.
    decoded = decode(P, x, bits)
    require(decoded == bubbles and stats["roots"] == w.components, "round trip")
    size = 2*P.t
    rows = [rule(P, decoded[j:j+size]).row for j in range(0, len(decoded), size)]
    require(independent(rows), "rank loss")
    require(all(not reduce(xor, map(column, r), 0) for r in rows), "hash")
    require(rows == [rules[i].row for i in w.indices], "recovered rows")
    return w, stats


def run():
    for seed in range(3):
        P, x, rules = dependence(seed)
        w, stats = check(P, x, rules, brute=True)
        require(w.case == "dependence" and w.indices == (2,3,4)
                and w.relation == {0,3,4} and stats['copies'] >= 3, "supplier expansion")
        print("dependence", seed, "K", P.h, "R", len(w.indices),
              "c", w.components, "copies", stats['copies'], "bits", stats['bits'])
        for both in (False, True):
            P, x, rules = large(seed, both)
            w, stats = check(P, x, rules)
            require(w.case == "large" and len(w.adjacent) == 3, "wrong trigger")
            require(len(w.indices) == P.h+1 and P.h not in w.indices
                    and w.components == 3*len(w.indices)+1, "trim or bound")
            require(len(w.suppliers) == (6 if both else 3), "missing supplier")
            print("large", seed, "K", P.h, "R", len(w.indices), "c", w.components,
                  "supplier windows", len(w.suppliers), "copies", stats['copies'],
                  "bits", stats['bits'])
            # Large blocks alone do not imply inconsistency.
            require(check(P, x, rules[:P.h+2])[0] is None, "false rejection")
    P, x, rules = dependence()
    # Choose four coordinates separating the four independent directions.
    probes = [min(rules[i].row - set().union(*(rules[j].row for j in [1,2,3,4]
                                               if i != j))) for i in [1,2,3,4]]
    counts = {None: 0, 'large': 0, 'dependence': 0}
    for mask in range(16):
        selected = {g for j,g in enumerate(probes) if mask >> j & 1}
        for K in (1, P.h):
            w, _ = check(P, x, rules, selected.__contains__, brute=True, K=K)
            counts[w.case if w else None] += 1
    print("16 one-bit maps x 2 thresholds", counts)
    require(counts == {None:28, 'large':2, 'dependence':2}, "unexpected cases")
    print("All closure checks passed.")


if __name__ == "__main__":
    run()
