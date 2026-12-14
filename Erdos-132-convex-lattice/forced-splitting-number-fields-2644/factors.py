"""Alternative real-quadratic census: negative fundamental pairs only.

Does not import the norm sieve or its output.  Run from any directory.
"""
from collections import Counter
from hashlib import sha256
from math import gcd, isqrt

LIMIT = 100000


def fundamental(D):
    """For signed |D|>1 both fundamental discriminant forms."""
    if D % 4 == 1:
        rad = D
    elif D % 4 == 0 and (D // 4) % 4 in (2, 3):
        rad = D // 4
    else:
        return False
    return all(rad % (k*k) for k in range(2, isqrt(abs(rad)) + 1))


def character(D, p):
    if D % p == 0:
        return 0
    if p == 2:
        assert D % 8 in (1, 5)
        return 1 if D % 8 == 1 else -1
    return 1 if any((x*x - D) % p == 0 for x in range(p)) else -1


def passes(A, B):
    for p in (2, 3, 7):
        a, b = character(A, p), character(B, p)
        if a*b == -1:
            continue
        if a == -1 or b == -1:
            return False
    return True


def census():
    negative_abs = [a for a in range(3, LIMIT//3 + 1) if fundamental(-a)]
    pairs = {}
    for i, a in enumerate(negative_abs):
        if a*a > LIMIT:
            break
        for b in negative_abs[i+1:]:
            if a*b > LIMIT:
                break
            if gcd(a, b) != 1:
                continue
            assert fundamental(a*b)
            if passes(-a, -b):
                pairs.setdefault(a*b, []).append((-a, -b))
    hist = Counter(len(L) for L in pairs.values())
    print('residual', len(pairs), 'admissible pairs', sum(map(len, pairs.values())))
    print('multiplicities', sorted(hist.items()))
    print('first three', [(D, pairs[D]) for D in sorted(pairs)[:3]])
    print('first maximal', min((D, L) for D, L in pairs.items() if len(L) == max(hist)))
    print('residual set SHA256', sha256(''.join(f'{D}\n' for D in sorted(pairs)).encode('ascii')).hexdigest())
    return sorted(pairs)


if __name__ == '__main__':
    census()
