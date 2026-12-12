#!/usr/bin/env python3
"""Deterministic regression examples for witness_codec.py. Python 3.10+."""
from collections import Counter
from hashlib import shake_256
from witness_codec import (Parameters, Bubble, encode, decode, validate, require,
                           substrings, source_index)


def random_word(P, seed):
    # Fixed pseudorandom test data, not a source of randomness for the codec.
    data = shake_256(str(seed).encode()).digest(P.n-64)
    return ''.join(str(u % P.q) for u in data)


def chain_case(P, seed):
    # Four disjoint neighbourhoods. At each one, successive local edits
    # replace the previous edited word, so a supplier chain is available.
    x = random_word(P, seed)
    tracks = []
    for j, center in enumerate([190, 540, 890, 1240]):
        A, B = x[center-P.m:center], x[center+1:center+1+P.m]
        old = x[center]
        choices = sorted(set("01234567") - {old, A[-1], B[0]})
        a, b, c, d = choices[:4]
        changes = [[old, a, b, c, d],
                   [old, a, "", b, c],
                   [old, a+b, c, d+a, b],
                   [old, a, b, c, old]][j]
        tracks.append([Bubble(A, u, B, v) for u, v in zip(changes, changes[1:])])
    return x, [tracks[j][i] for i in range(4) for j in range(4)]


def overlap_case(P, seed):
    # Negative paths slide along the original source. Adjacent bubbles share
    # source vertices and designated windows, including across different rules.
    x = random_word(P, seed)
    bubbles = []
    for delta in (0, 2, P.m//2, P.m):
        for origin in (190, 540, 890, 1240):
            h = origin+delta
            A, B = x[h-P.m:h], x[h+1:h+1+P.m]
            u, v = x[h], str((int(x[h])+1) % P.q)
            if P.b > 1 and delta == 2:
                # Move a shared flank letter into both edit fields.
                A, u, v = A[:-1], A[-1]+u, A[-1]+v
            if P.b > 1 and delta == P.m//2:
                B, u, v = B[1:], u+B[0], v+B[0]
            bubbles.append(Bubble(A, u, B, v))
    return x, bubbles


def rank(P, bubbles):
    # Sparse binary rank of the actual ordered rule differences.
    pivots = {}
    for start in range(0, len(bubbles), 2*P.t):
        row = set()
        for b in bubbles[start:start+2*P.t]:
            for z in (0, 1):
                row.symmetric_difference_update(substrings(b.path(z), P.L))
        while row:
            p = min(row)
            if p in pivots:
                row ^= pivots[p]
            else:
                pivots[p] = row
                break
    return len(pivots)


def invalid(reason, fn, *args):
    try:
        fn(*args)
    except ValueError as exc:
        require(str(exc) == reason, f"unexpected rejection {exc}")
        return
    raise AssertionError("invalid fixture accepted")


def run(P, builder, count):
    stats = Counter()
    for seed in range(count):
        x, bubbles = builder(P, seed)
        description, res = encode(P, x, bubbles)
        decoded = decode(P, x, description)
        require(bubbles == decoded, "round-trip")
        require(rank(P, bubbles) == len(bubbles)//(2*P.t), "rank")
        require(res['roots'] == 4, "component count")
        designated = [b.path(0)[off:off+P.L] for b in bubbles
                      for off in b.header.windows(P.L)]
        res["reused_windows"] = len(designated)-len(set(designated))
        stats["max_depth"] = max(stats["max_depth"], res["depth"])
        stats["max_bits"] = max(stats["max_bits"], res["bits"])
        stats.update({k: v for k, v in res.items()
                      if k not in ("depth", "bits", "budget")})
        if seed == 0:
            print(builder.__name__, "first", res)
            invalid("truncated field", decode, P, x, description[:-1])
            invalid("trailing bits", decode, P, x, description+"0")
            invalid("source is not k-unique", decode, P, "0"*len(x), description)
            bad = list(bubbles)
            bad[1] = bad[0]
            invalid("intersecting bubbles in one rule", encode, P, x, bad)
            if builder == chain_case:
                invalid("missing earlier supplier", encode, P, x, bubbles[4:]+bubbles[:4])
                require(res["depth"] >= 3 and res["positive_repairs"], "nested repair")
                require(any(len(b.U) < len(b.V) for b in bubbles) and
                        any(len(b.U) > len(b.V) for b in bubbles), "length change")
            if builder == overlap_case:
                require(res["lookups"] and res["reused_windows"], "lookup coverage")
                # Each individual path must be simple. Replace the first
                # bubble by one whose all-zero path revisits a vertex.
                malformed = list(bubbles)
                malformed[0] = Bubble("0"*P.m, "0", "0"*P.m, "1")
                invalid("repeated path vertex", encode, P, x, malformed)
    print(builder.__name__, "examples", count, "totals", dict(stats))


def odd_dependency(P):
    # Each bubble begins at the unmodified source. Thus every rule is
    # initially enabled. The all-ones row kills every even-weight difference.
    x = random_word(P, 23)
    pool = []
    for pos in (190, 490, 790, 1090, 1390, 1690):
        pool.append(Bubble(x[pos-P.m:pos], x[pos], x[pos+1:pos+1+P.m],
                           str(1-int(x[pos]))))
    groups = [(0, 1, 2, 3), (0, 1, 4, 5), (2, 3, 4, 5)]
    bubbles = [pool[j] for group in groups for j in group]
    validate(P, x, bubbles)
    rows = []
    for group in groups:
        row = set()
        for j in group:
            require(pool[j].path(0) in x, "not initially enabled")
            for z in (0, 1):
                row.symmetric_difference_update(substrings(pool[j].path(z), P.L))
        require(row and len(row) % 2 == 0, "nonzero syndrome")
        rows.append(row)
    require(not (rows[0] ^ rows[1] ^ rows[2]), "missing odd dependence")
    require(rank(P, bubbles) == rank(P, bubbles[:8]) == 2, "witness rank")
    description, stats = encode(P, x, bubbles[:8])
    require(decode(P, x, description) == bubbles[:8], "certificate recovery")
    require(stats["roots"] == 2*(2*P.t-1), "wrong component count")
    print("Odd dependence", "rules", 3, "rank", 2, "components",
          stats["roots"], "bits", stats["bits"], "budget", stats["budget"])


if __name__ == '__main__':
    P = Parameters(8, 2, 2, 2048)
    print(P, "k", P.k, "L", P.L, "w", P.w, "R_limit", P.limit)
    run(P, chain_case, 20)
    run(P, overlap_case, 20)
    binary = Parameters(2, 1, 2, 2048)
    print(binary, "k", binary.k, "L", binary.L, "w", binary.w, "R_limit", binary.limit)
    run(binary, overlap_case, 10)
    odd_dependency(binary)
    print("All checks passed.")
