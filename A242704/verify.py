"""Exact checks for the A242704 paper.  Standard library, Python 3.10+."""

from collections import defaultdict
from hashlib import sha256
from math import isqrt


def primes_through(n):
    return [v for v in range(2, n + 1)
            if all(v % k for k in range(2, isqrt(v) + 1))]


def generate():
    """The pointer at d skips only multiples already used."""
    seen = set()
    lower = defaultdict(int)
    d = 1
    while True:
        x = lower[d] + d
        while x in seen:
            x += d
        lower[d] = x
        seen.add(x)
        yield x
        d = x.bit_count()


def check_small(primes):
    seen = set()
    digest = sha256()
    maximum = 0
    powers = 0
    prev = None
    print(" m    position  successor  maximum through power")
    for n, x in enumerate(generate(), 1):
        digest.update(f"{x}\n".encode("ascii"))
        assert x > 0 and x not in seen
        if n == 1:
            assert x == 1
        else:
            d = prev.bit_count()
            assert x % d == 0
            if n <= 2000:  # Independent check of skipping pointers.
                assert all(y in seen for y in range(d, x, d))
            if prev.bit_count() == 1:
                m = prev.bit_length() - 1
                assert m == powers - 1
                assert x == primes[m]
                print(f"{m:2}  {n - 1:10}  {x:9}  {maximum:21}")
                if m == 18:
                    print(f"SHA256, {n} decimal terms with LF: {digest.hexdigest()}")
                    return
        if x.bit_count() == 1:
            assert x == 1 << powers
            powers += 1
        maximum = max(maximum, x)
        seen.add(x)
        prev = x
        assert n < 1_000_000


def check_arithmetic(primes):
    print("L, 2L+5, prime count")
    for L in [32, 64, 128, 256]:
        N = 2 * L + 5
        c = sum(p <= N for p in primes)
        assert c <= max(19, L // 2 + 1)
        print(L, N, c)
    assert primes[32] == 137 and primes[63] == 311
    print("p_33 and p_64:", primes[32], primes[63])
    for L in [4, 8, 16]:
        for d in range(1, 2 * L + 6):
            values = set()
            for u in range(d, 1 << L, d):
                if u // d % 2 == 0:
                    continue
                for j in range(6):
                    x = (u * ((1 << L) - 1)) << j
                    assert x not in values
                    assert x % d == 0 and x < 1 << (2 * L + 5)
                    assert x.bit_count() == L
                    values.add(x)
            assert len(values) * d >= 6 * ((1 << (L - 1)) - d)
    print("Complement and shift checks passed for L = 4, 8, 16.")


if __name__ == "__main__":
    P = primes_through(517)
    check_small(P)
    check_arithmetic(P)
