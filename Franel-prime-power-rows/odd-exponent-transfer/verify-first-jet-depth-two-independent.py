#!/usr/bin/env python3
"""Independent coefficient check; integer unit recurrence, no transfer identity used."""
from math import factorial


def strip(n, p):
    while n % p == 0:
        n //= p
    return n


def divided(n, d, p, mod):
    unit = strip(d, p)
    scale = d // unit
    assert n % scale == 0
    return (n // scale * pow(unit, -1, mod)) % mod


def log_unit(b, p, mod, digits):
    x = pow(b, p - 1, mod) - 1
    return (sum((-1) ** (j + 1) * divided(x**j, j, p, mod)
                for j in range(1, 2 * digits + 1)) * pow(p - 1, -1, mod)) % mod


def block_poly(p, a, q, extra_log, digits, degree):
    mod, size = p**digits, p**q
    n = a * size - 1
    es = list(range(1, p-1, 2))
    teich = {r: pow(r, p**(digits-1), mod) for r in range(1, p)}
    powers = {r: [pow(teich[r], e, mod) for e in es] for r in teich}
    rows = [[[0] * (degree + 1) for _ in es] for _ in range(a)]
    b = 1
    for k in range(n+1):
        l = (log_unit(b, p, mod, digits) + extra_log) % mod
        coeffs = [divided(l**j, factorial(j), p, mod) for j in range(degree+1)]
        top = rows[k // size]
        for row, w in zip(top, powers[b % p]):
            for j, c in enumerate(coeffs):
                row[j] = (row[j] + w*c) % mod
        if k < n:
            b = b * strip(n-k, p) * pow(strip(k+1, p), -1, mod) % mod
    return rows


def compare(p, q, degree, avals):
    digits, count = 3*q, 0
    mod = p**digits
    for a in avals:
        ratio = pow(2, a*(p-1)*p**(q-1), mod)
        l = log_unit(ratio, p, mod, digits)
        a0 = block_poly(p,a,q-1,l,digits,degree)
        a1 = block_poly(p,a,q,0,digits,degree)
        assert a0 == a1, (p, q, a)
        count += a*((p-1)//2)*(degree+1)
    return count


full = sum(compare(p, q, 6*q, range(1,p)) for p in (5,7,11,13) for q in (1,2))
jet = sum(compare(p,q,1,a) for p,q,a in [
    (5,3,range(1,5)), (5,4,range(1,5)), (5,5,(1,4)),
    (7,3,range(1,7)), (7,4,(1,6)), (11,3,(1,10)), (13,3,(1,12))])
print(f"PASS: {full} full-depth-one/two block coefficient comparisons; "
      f"{jet} deeper block first-jet coefficient comparisons.")
