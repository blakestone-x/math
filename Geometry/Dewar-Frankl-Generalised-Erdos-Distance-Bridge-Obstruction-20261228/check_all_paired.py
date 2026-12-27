"""Exact finite diagnostics for all-paired.md. Use Python 3.10+ with assertions."""
from collections import Counter, defaultdict
from fractions import Fraction as Fr
from itertools import product
from random import Random


def verify(mask, p, l, cosets, stats):
    # Coordinates are (partner label, split component 0, split component 1).
    # Partner label is a pair, represented as one integer in [0,l*l).
    s = len(mask)
    f = Counter(a for a, _, _ in mask)
    rows = Counter((a, i) for a, i, _ in mask)
    cols = Counter((a, j) for a, _, j in mask)
    predicted = sum(rows[b, i]*cols[b, j] for a, i, j in mask for b in f)
    extreme = sum(f[a]*f[b] for a, b in product(f, repeat=2) if f[b]**2 >= p*f[a]**2)
    D = Fr(extreme, s*s)
    Z = Fr(2*predicted, s*s*p)
    assert 2*D <= 1 and Z*p <= 2*l*l
    assert max(Z - Fr(p+1, p)*D, 0)**2 * p <= 4
    stats['masks'] += 1
    stats['positive_discrepancy'] += int(D > 0)

    # For each sign enumerate all first output digits on the expanding side.
    # A size j change tests j-1 additional zero digits before that output.
    for reverse in (False, True):
        # Index the allowed output digits instead of storing successful triples.
        targets = defaultdict(list)
        for z in mask:
            targets[z[0], z[2-reverse]].append(z)
        hist = [Counter() for H in cosets]
        actual = 0
        for x, y in product(mask, repeat=2):
            stats['raw_input_pairs'] += 1
            if y[1+reverse] != x[1+reverse]:
                continue
            for z in targets[y[0], x[2-reverse]]:
                actual += 1
                for H, counts in zip(cosets, hist):
                    counts[x not in H, y not in H, z not in H] += 1
        assert actual == predicted
        for H, counts in zip(cosets, hist):
            out = len(mask - H)
            inside = len(H)
            stats['outlier_partitions'] += 1
            assert counts[False, False, False] <= inside**2
            for pos in range(3):
                key = tuple(i == pos for i in range(3))
                assert counts[key] <= out * inside
            for j in (1, 2):
                xy = sum(v for k, v in counts.items() if k[0] and k[j])
                assert xy <= min(p*out*out, l*l*out*s)
            yz = sum(v for k, v in counts.items() if k[1] and k[2])
            assert yz <= min(p*out*s, l*l*out*out)

    # A generic action at both primes. The companion multiplier -1
    # works over both a split and an inert odd prime.
    if p > 30:
        return Z
    for u in range(2, p):
        v = pow(u, -1, p)
        hit = [0, 0, 0]
        for (a, i, j), (b, k, h) in product(mask, repeat=2):
            c = ((2*(a//l)-b//l)%l)*l + (2*a-b)%l
            z = (c, (i+u*(k-i))%p, (j+v*(h-j))%p)
            if z in mask:
                hit[0] += 1
                hit[1] += f[b]**2 >= p*f[a]**2
                hit[2] += f[a]**2 >= p*f[b]**2
        assert hit[0]-hit[1]-hit[2] <= s*s-2*extreme
        assert all(Fr(h, s*s)**4 * p <= 16 for h in hit[1:])
        stats['generic_actions'] += 1
    return Z


def main():
    rng = Random(19237)
    stats = Counter()
    # Every nonempty subset on two partner labels with four split cells each.
    universe = list(product(range(2), range(2), range(2)))
    axes = [{(a, i, 0) for a in range(9) for i in range(5)},
            {(0, i, i) for i in range(5)}]
    for m in range(1, 2**len(universe)):
        verify({w for i,w in enumerate(universe) if (m>>i)&1}, 5, 3, axes, stats)
    for p,l in [(5,3), (13,3), (13,5), (5,13), (17,5), (29,5)]:
        cosets = [{(a,i,0) for a in range(l*l) for i in range(p)},
                  {(a,0,j) for a in range(l) for j in range(p)},
                  {(0,i,i) for i in range(p)}, {(0,0,0)},
                  {(1,i,j) for i,j in product(range(p), repeat=2)}]
        for H in cosets:
            mask = set(sorted(H)[:60])
            for _ in range(13):
                mask.add((rng.randrange(l*l), rng.randrange(p), rng.randrange(p)))
            verify(mask,p,l,cosets,stats)
        for _ in range(8):
            mask = {(rng.randrange(3),rng.randrange(p),rng.randrange(p)) for _ in range(20)}
            mask |= {(a,0,0) for a in range(2,10) if a<l*l}
            verify(mask,p,l,cosets,stats)

    # Large fibers at exactly one partner label, singleton centers elsewhere.
    # The naive per-prime O(1/p) estimate fails as l^2 and p grow together.
    for p,l in [(13,5), (53,11), (61,11), (101,13)]:
        center = {(a,0,0) for a in range(1,l*l)}
        arms = {(0,i,0) for i in range(p)} | {(0,0,i) for i in range(p)}
        z = verify(center | arms,p,l,[center | {(0,0,0)}],stats)
        assert z > Fr(1,5)
        print("cross",p,l,"signed sum",z)
    for k,v in sorted(stats.items()):
        print(k,v)
    print("All exact checks passed.")


if __name__ == "__main__":
    main()
