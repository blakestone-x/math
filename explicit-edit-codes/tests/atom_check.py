#!/usr/bin/env python3
"""Finite regression tests for local spectrum increments, using the standard library.

For b in {1,2}, exhaust all binary starts x of lengths 0 through 4, all
histories of exactly s in {0,1,2} nonidentity b-edits x -> ... -> y and
every further one-step record y=P U Q -> z=P V Q. No spacing, length
balance or substring uniqueness is imposed. Test L in {1,2,3,4}.

Two factorizations keep this small. History multiplicities are retained
but a reachability test only depends on (x,y,s,a,c), and a spectrum test
only depends on (y,z,L,a,c). Neither depends on intermediate states.
All distance tests use independently computed full edit balls.
"""
from collections import Counter
from functools import lru_cache
from itertools import product

MAX_START = 4
LENGTHS = (1, 2, 3, 4)


def binary_words(maxlen):
    return tuple(''.join(w) for n in range(maxlen+1)
                 for w in product('01', repeat=n))


@lru_cache(None)
def records(y, b):
    """All legal records, keeping duplicate outputs from different records."""
    return tuple((i, j, v, y[:i]+v+y[j:])
                 for i in range(len(y)+1)
                 for j in range(i, min(i+b, len(y))+1)
                 for v in REPLACEMENTS[b] if y[i:j] != v)


@lru_cache(None)
def ball(x, b, s):
    """BFS to radius s. Does not use the trimming or spectrum formulas."""
    seen = {x}
    layer = {x}
    for _ in range(s):
        nxt = set()
        for w in layer:
            for old_len in range(min(len(w), b)+1):
                for pos in range(len(w)-old_len+1):
                    left, right = w[:pos], w[pos+old_len:]
                    for new in REPLACEMENTS[b]:
                        nxt.add(left+new+right)
        layer = nxt - seen
        seen.update(layer)
    return frozenset(seen)


def trim(w, a, c):
    # Saturating on both sides, including c=0 and a+c > len(w).
    return w[a:max(a, len(w)-c)]


@lru_cache(None)
def spectrum(w, L):
    return Counter(w[j:j+L] for j in range(len(w)-L+1))


def difference(w, z, L):
    # Counter.__sub__ would drop negative components.
    d = spectrum(z, L).copy()
    d.subtract(spectrum(w, L))
    return {g: count for g, count in d.items() if count}


@lru_cache(None)
def check_steps(y, b):
    """Check each final record, returning the distinct cuts it induces."""
    cuts = set()
    steps = records(y, b)
    for i, j, v, z in steps:
        for L in LENGTHS:
            m = L-1
            a, c = max(0, i-m), max(0, len(y)-j-m)
            cuts.add((a, c))
            ty, tz = trim(y, a, c), trim(z, a, c)
            full = difference(y, z, L)
            local = difference(ty, tz, L)
            if local != full:
                raise AssertionError(('signed spectrum', b, L, y, i, j,
                                      v, z, a, c, ty, tz, full, local))
    return tuple(sorted(cuts)), len(steps)


REPLACEMENTS = {b: binary_words(b) for b in (1, 2)}


def run(b):
    histories = [(x, Counter({x: 1})) for x in binary_words(MAX_START)]
    total = saturated = both = 0
    for s in range(3):
        count = pairs = extended = distances = 0
        for x, ends in histories:
            pairs += len(ends)
            for y, multiplicity in ends.items():
                count += multiplicity
                cuts, steps = check_steps(y, b)
                extended += multiplicity*steps
                for a, c in cuts:
                    tx, ty = trim(x, a, c), trim(y, a, c)
                    distances += 1
                    saturated += int(a+c > len(x))
                    both += int(a > 0 and c > 0)
                    if ty not in ball(tx, b, s):
                        raise AssertionError(('distance', b, s, x, y,
                                              a, c, tx, ty))
        print(f'b={b} s={s}  histories={count}  endpoint_pairs={pairs}  '
              f'extended_histories={extended}  distinct_distance_tests={distances}')
        total += extended*len(LENGTHS)
        if s < 2:
            advanced = []
            for x, ends in histories:
                next_ends = Counter()
                for y, multiplicity in ends.items():
                    for _, _, _, z in records(y, b):
                        next_ends[z] += multiplicity
                advanced.append((x, next_ends))
            histories = advanced
    if not saturated or not both:
        raise AssertionError('boundary coverage missing')
    print(f'  represented_history_L_cases={total}  '
          f'oversaturated_x_tests={saturated}  two_sided_cut_tests={both}')


def main():
    print('Binary x lengths 0..4, exact history lengths s=0,1,2, all final edits.')
    print('L=1,2,3,4. Both removed and inserted lengths are in 0..b, U != V.')
    print('No exclusions for overlap, repeated grams, endpoints or empty words.')
    for b in (1, 2):
        run(b)
    tested = sum(len(records(y, b)) for b in (1, 2)
                 for y in binary_words(MAX_START+2*b))*len(LENGTHS)
    # Every listed endpoint occurs: append its last <=2b bits to a short x.
    if check_steps.cache_info().currsize != sum(
            len(binary_words(MAX_START+2*b)) for b in (1, 2)):
        raise AssertionError('endpoint coverage incomplete')
    print(f'Final-record signed spectrum tests evaluated directly={tested}')
    print('PASS. Every trimmed target was in the exact radius-s edit ball.')
    print('PASS. All full and trimmed signed L-gram differences agreed.')


if __name__ == '__main__':
    main()
