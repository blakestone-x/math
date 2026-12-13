"""Exact diagnostics for the fixed-point proof, Python 3.10 or later."""
from itertools import permutations, product


# OEIS A369303, lines S,T,U and the fixed points in the comment.
PUBLISHED = (
    1, 2, 12, 21, 22, 112, 121, 210, 120, 10, 11, 13, 110, 31, 3, 113, 131,
    231, 122, 111, 211, 123, 114, 310, 43, 4, 34, 143, 41, 134, 115, 141, 51,
    15, 116, 151, 61, 16, 117, 161, 71, 17, 118, 171, 81, 18, 119, 181, 91,
    19, 311, 93, 190, 312, 23, 220, 32, 30, 223, 20, 132, 14, 212, 42, 24, 221,
)
FIXED = [1, 2, 10, 11, 2863, 3164, 3545, 3947, 6835, 6947, 7052]
DIGITS = "0123456789abcdefghijklmnopqrstuvwxyz"


def numeral(x, b):
    if b == 10:
        return str(x)
    result = ""
    while x:
        x, r = divmod(x, b)
        result = DIGITS[r] + result
    return result


def generate(b, seed, limit):
    """Text search with a monotone candidate pointer for each request."""
    assert 2 <= b <= len(DIGITS) and 2 <= len(seed) <= limit
    assert min(seed) > 0 and len(set(seed)) == len(seed)
    used, cursor = set(seed), {}
    yield from seed
    x, y = seed[-2:]
    for _ in range(len(seed), limit):
        pattern = (DIGITS[x % b] + numeral(y, b)[0]).lstrip("0")
        z = cursor.get(pattern, 1)
        while z in used or pattern not in numeral(z, b):
            z += 1
        cursor[pattern] = z + 1
        used.add(z)
        yield z
        x, y = y, z


def direct(b, seed, limit):
    """No cursors, strings or word table. Check divisional remainders."""
    a, used = list(seed), set(seed)
    while len(a) < limit:
        d = a[-1]
        while d >= b:
            d //= b
        request = b * (a[-2] % b) + d
        modulus = b if request < b else b * b
        v = 1
        while True:
            if v not in used:
                x = v
                while x and x % modulus != request:
                    x //= b
                if x:
                    break
            v += 1
        a.append(v)
        used.add(v)
    return a


def counts(b, m):
    """f_m avoids 11, g_m avoids 12 when b >= 3."""
    B = b - 1
    f, ff, g, gg = 1, b, 1, b
    for _ in range(m):
        f, ff, g, gg = ff, B * (f + ff), gg, b * gg - g
    return f, g


def first_bound(b, seed):
    """First k satisfying the sufficient size conditions in the paper."""
    B = b - 1
    k, T, m = 0, 1, 2
    f, ff, g, gg = b*b-1, B*(b*b+b-1), b*b-1, b*(b*b-2)
    while True:
        F = B * f + B * (B - 1) * g + B ** (m + 1)
        M = max(seed) - len(seed) + F
        L = 1 + M + (b + 2) * (2 * M + 1)
        if len(seed) < T and b * T + M < b*b*T and b * L < T:
            assert (f, g) == counts(b, k + 2)
            return k
        f, ff, g, gg = ff, B * (f + ff), gg, b * gg - g
        k, T, m = k + 1, b * T, m + 1


def diagnostics(b, seed, k):
    """Check skipped words, record bookkeeping and lower-bound witnesses."""
    B, T = b - 1, b**k
    N, s = b*T - 1, len(seed)
    start = B*T
    requests = [numeral(b*r+d, b) for r in range(b) for d in range(1, b)]
    last = max(seed)
    holes = set(range(1, last+1)) - set(seed)
    skipped = len(holes)
    bad = fixed = 0
    good_with_holes = 0
    old_holes = {}
    triples = 0
    recent = []
    for n, v in enumerate(generate(b, seed, N), 1):
        if n <= s:
            continue
        if v > last + 1:
            for z in range(last+1, v):
                word = numeral(z, b)
                assert any(q not in word for q in requests)
                holes.add(z)
            skipped += v-last-1
        elif v < last + 1:
            holes.remove(v)
        good = (v == last + 1)
        bad += not good
        last = max(last, v)
        assert last - n == len(holes) and bad <= 2*skipped
        if n < start:
            continue
        fixed += (v == n)
        recent.append(v == n)
        if len(recent) > 3:
            recent.pop(0)
        if n == start:
            # Some finite k still have older holes without B.
            old_holes = {x for x in holes if DIGITS[B] not in numeral(x, b)}
        old_holes.discard(v)
        # Once all holes contain B and the record stays in this block,
        # any run of good steps with a positive hole count is short.
        if good and holes and not old_holes and last <= N:
            good_with_holes += 1
            assert good_with_holes <= b + 1
        else:
            good_with_holes = 0
        if n >= start + 2 and n % (b*b) == 1:
            w = numeral(n, b)
            if w[1] == "0" and DIGITS[B]*2 not in w:
                triples += 1
                assert not all(recent)
    assert triples == counts(b, k-3)[0]-1
    assert triples <= T-fixed
    return fixed, triples, bad, skipped


def main():
    decimal = list(generate(10, (1, 2), 10000))
    assert decimal == direct(10, (1, 2), 10000)
    assert tuple(decimal[:len(PUBLISHED)]) == PUBLISHED
    assert [i for i,v in enumerate(decimal[:7052], 1) if i == v] == FIXED
    print(f"Decimal: {len(PUBLISHED)} OEIS terms, {len(FIXED)} fixed points through 7052")
    print("Direct arithmetic and cursor implementations agree through 10000")
    cases = 0
    for b in range(2, 13):
        for seed in [*permutations(range(1, 6), 2), (2001, 7, 3, 1), (19, 2, 257)]:
            assert list(generate(b, seed, 300)) == direct(b, seed, 300)
            cases += 1
    print(f"Seed and base comparisons through 300: {cases}")
    checks = 0
    for b in range(2, 8):
        for m in range(7):
            f = g = 0
            for word in product(DIGITS[:b], repeat=m):
                text = "".join(word)
                f += "11" not in text
                g += "12" not in text
            x, y = counts(b, m)
            assert x == f and (b == 2 or g == y)
            checks += 1
    print(f"Exhaustive word counts: {checks} base/length pairs")
    print("base k fixed_in_final_block block_size witness_triples bad_steps initial_and_new_holes")
    for b,k in ((2,16),(3,9),(4,7),(5,6),(10,3),(10,4),(10,5)):
        fixed, triples, bad, skipped = diagnostics(b, (1,2), k)
        print(b, k, fixed, b**k, triples, bad, skipped)
    for b in (2,3,4,5,10):
        print(f"First k satisfying sufficient inequalities for b={b}: {first_bound(b, (1,2))}")


if __name__ == "__main__":
    main()
