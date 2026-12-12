#!/usr/bin/env python3
"""Exact finite minimality and modular certificates for OEIS A327892."""
from argparse import ArgumentParser
from functools import lru_cache
from hashlib import sha256
from math import isqrt, prod

M = 224895
K = 720
P_STAR = (3, 5, 11, 29, 47)
PREFIX = (
    2,2,4,2,2,4,2,2,4,4,6,2,2,2,6,2,6,4,4,2,4,2,6,4,2,6,2,4,2,6,4,6,4,8,
    2,6,2,6,4,2,6,2,2,8,4,10,12,4,2,2,4,0,2,4,4,14,6,4,6,2,2,2,4,4,6,4,2,2,
    10,14,6,2,4,2,6,2,6,6,8,6,4,2,6,4,4,6,6,2,2,10,10,6,2,4,2,4,0,2,12,4,
)


def spf_table(n):
    """s[x] is the least prime divisor of x, for 2 <= x <= n."""
    s = list(range(n + 1))
    for p in range(2, isqrt(n) + 1):
        if s[p] == p:
            for x in range(p*p, n + 1, p):
                if s[x] == x:
                    s[x] = p
    return s


def sieve_oracles():
    s = spf_table(M + K)
    def factors(m):
        ans = []
        while m > 1:
            p = s[m]
            ans.append(p)
            while m % p == 0:
                m //= p
        return tuple(ans)
    return factors, lambda p: 2 <= p < len(s) and s[p] == p


def trial_factors(m):
    assert m > 1 and m % 2
    ans = []
    p = 3
    while p*p <= m:
        if m % p == 0:
            ans.append(p)
            while m % p == 0:
                m //= p
        p += 2
    if m > 1:
        ans.append(m)
    return tuple(ans)


@lru_cache(maxsize=100000)
def trial_prime(p):
    return p == 2 or (
        p > 2 and p % 2 == 1 and
        all(p % d for d in range(3, isqrt(p) + 1, 2))
    )


def covers(P, q):
    return q <= len(P) and len({p % q for p in P}) == q


def covering_primes(P):
    return tuple(q for q in P if covers(P, q))


def prime_shift(P, k, isprime):
    return all(isprime(p + k) for p in P)


def modular_shifts(P):
    """Return the finite allowed shift set if there is a covering modulus."""
    C = covering_primes(P)
    assert C
    return set.intersection(*({q-p for p in P if p<q and (q-p)%2 == 0}
                              for q in C))


def first_shift(P, isprime):
    """Require and return a witness. Search failure proves nothing."""
    for k in range(2, K + 1, 2):
        if prime_shift(P, k, isprime):
            return k
    raise AssertionError(f"no witnessed shift through {K} for {P}")


def main():
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("--trial", action="store_true",
                     help="independent factoring and primality by trial division")
    if cli.parse_args().trial:
        factors, isprime = trial_factors, trial_prime
    else:
        factors, isprime = sieve_oracles()
    assert prod(P_STAR) == M and factors(M) == P_STAR
    assert {p % 3 for p in P_STAR} == {0, 2}
    assert {p % 5 for p in P_STAR} == set(range(5))
    assert covering_primes(P_STAR) == (5,)
    mod = modular_shifts(P_STAR)
    assert mod == {2} and 47 + 2 == 7**2
    assert not prime_shift(P_STAR, 2, isprime)
    print("counterexample: n=112447 m=224895 factors=3,5,11,29,47")
    print("covering modulus 5 permits just k=2; 47+k=49")

    # Larger shifts are excluded by the covering modulus, not by cutoff.
    # The larger source example uses trial primality independently of the
    # finite-range sieve; its prime factors and moduli are read from its m.
    for m, k in ((81345, 2), (552918639, 4)):
        P = trial_factors(m)
        assert [j for j in sorted(modular_shifts(P))
                if prime_shift(P, j, trial_prime)] == [k]
    print("both source examples have the stated unique positive shifts")

    count_cover = count_witness = 0
    witnesses = []
    cover_other = []
    digest = sha256()
    max_k, max_m = 0, []
    for m in range(3, M, 2):
        P = factors(m)
        if covers(P, P[0]):
            k = 0
            count_cover += 1
        else:
            k = first_shift(P, isprime)
            count_witness += 1
            if k > max_k:
                max_k, max_m = k, []
            if k == max_k:
                max_m.append(m)
            if covering_primes(P):
                cover_other.append((m, k))
        if len(witnesses) < len(PREFIX):
            witnesses.append(k)
        # Each odd m, increasing; ASCII decimal, colon, witness (0 for
        # covering the least prime), followed by one newline.
        digest.update(f"{m}:{k}\n".encode("ascii"))

    assert len(PREFIX) == 100 and tuple(witnesses) == PREFIX
    assert count_cover == 14783 and count_witness == 97663
    assert count_cover + count_witness == (M - 3) // 2 == 112446
    assert max_k == 720 and max_m == [94829]
    assert cover_other == [(81345, 2), (165495, 2)]
    print("first 100 published terms reproduced")
    print("112446 earlier indices: 14783 least-prime covers + 97663 prime witnesses")
    print("max first prime shift 720 attained only at m=94829")
    print("earlier larger-cover/least-not-cover cases: m=81345,165495, both k=2")
    print("witness ledger sha256:", digest.hexdigest())


if __name__ == "__main__":
    main()
