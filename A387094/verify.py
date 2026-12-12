"""Exact diagnostics for OEIS A387094. Run with Python 3.10 or newer."""

from hashlib import sha256
from itertools import count
from math import gcd, isqrt

# Git LFS object at https://github.com/oeis/oeisdata/blob/main/files/A387/b387094.txt
NBYTES = 98418
DIGEST = "dbde4f66b7f05e0bbe03b6ee64b1c1343c77c9a64a765ee266e25bc6707bc5d8"


def check(condition, detail):
    if not condition:
        raise AssertionError(detail)


def direct(initial, steps):
    """Literal nested minimization from Sigrist's PARI program."""
    used = set(initial)
    low = 1
    current = initial[-1]
    for _ in range(steps):
        while low in used:
            low += 1
        for peak in count(current + 1):
            if peak in used or gcd(peak, current) == 1:
                continue
            valley = next((v for v in range(low, peak)
                           if v not in used and gcd(v, peak) > 1), None)
            if valley is not None:
                break
        used.update((peak, valley))
        yield peak, valley
        current = valley


def divisors(n):
    """Distinct prime divisors by trial division."""
    d = 2
    out = []
    while d <= isqrt(n):
        if n % d == 0:
            out.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        out.append(n)
    return out


def by_prime(initial, steps):
    """Merge multiples of current prime divisors and test each unused peak."""
    used = set(initial)
    first = {}
    current = initial[-1]
    for _ in range(steps):
        frontier = {p: (current // p + 1) * p for p in divisors(current)}
        while True:
            peak = min(frontier.values())
            for p, candidate in frontier.items():
                if candidate == peak:
                    frontier[p] += p
            if peak in used:
                continue
            choices = []
            for q in divisors(peak):
                v = first.get(q, q)
                while v in used:
                    v += q
                first[q] = v
                choices.append(v)
            valley = min(choices)
            if valley < peak:
                break
        used.update((peak, valley))
        yield peak, valley
        current = valley


def compare(initial, steps):
    pairs = list(by_prime(initial, steps))
    check(pairs == list(direct(initial, steps)), ("rule mismatch", initial))
    used = set(initial)
    current = initial[-1]
    # For each prime, the valleys chosen by peaks divisible by that
    # prime need not increase unless the valley too is divisible by it.
    last = {}
    for peak, valley in pairs:
        check(peak > current and peak > valley >= 2, ("order", current, peak, valley))
        check(gcd(current, peak) > 1 and gcd(peak, valley) > 1, ("gcd", peak, valley))
        check(peak not in used and valley not in used, ("repeat", peak, valley))
        for p in divisors(gcd(peak, valley)):
            check(last.get(p, 0) < valley, ("valley order", p, peak, valley))
            last[p] = valley
        current = valley
        used.update((peak, valley))
    return pairs


def main():
    start = [1, 4, 2]
    pairs = compare(start, 4999)
    seq = start + [term for pair in pairs for term in pair]
    raw = "".join(f"{i} {v}\n" for i, v in enumerate(seq, 1)).encode("ascii")
    digest = sha256(raw).hexdigest()
    check((len(raw), digest) == (NBYTES, DIGEST), ("b-file", len(raw), digest))
    print(f"Two generators agree on {len(seq)} terms. The OEIS b-file matches.")
    print(f"{len(raw)} bytes, SHA-256 {digest}")
    used = set(seq)
    low = next(k for k in count(1) if k not in used)
    print(f"Last five terms {seq[-5:]}. Maximum {max(seq)}. Least unused {low}.")
    # A check of the variant with arbitrary initial used values.
    cases = 0
    for mask in range(1 << 8):
        present = [i + 2 for i in range(8) if (mask >> i) & 1]
        for current in present:
            initial = [1] + [v for v in present if v != current] + [current]
            compare(initial, 30)
            cases += 1
    print(f"{cases} finite initial states agree for 30 peak-valley pairs each.")


if __name__ == "__main__":
    main()
