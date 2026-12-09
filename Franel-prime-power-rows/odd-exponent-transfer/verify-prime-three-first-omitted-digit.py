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



count=0
for q in range(1,8):
    p=3; digits=3*q; mod=p**digits; scale=mod//3
    R=pow(2,2*p**(q-1),mod)
    old=block_poly(p,1,q-1,log_unit(R,p,mod,digits),digits,2*digits)[0][0]
    new=block_poly(p,1,q,0,digits,2*digits)[0][0]
    for j,(x,y) in enumerate(zip(new,old)):
        expected=1 if j==1 else -1 if j==(2 if q==1 else 4) else 0
        assert (x-y)%mod==(expected%3)*scale,(q,j)
        count+=1
print(f"PASS: {count} first-omitted-digit coefficient checks at three, depths 1 through 7.")
