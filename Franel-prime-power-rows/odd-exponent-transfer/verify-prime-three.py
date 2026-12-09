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



def exact_power(P,r,mod):
    b, total = 1, 1
    for k in range(1, P):
        b = b*(P-k)//k
        total = (total + pow(b,r,mod)) % mod
    return total


full=sharp=0
for q in range(1,8):
    p=3; digits=3*q; mod=3**digits; P=3**q; U=P//3
    # Direct block coefficient comparison verifies the one-digit loss uniformly
    # at finite depth, without assuming the harmonic transfer.
    for a in (1,2):
        L=log_unit(pow(2,a*(P-U),mod),p,mod,digits)
        old=block_poly(p,a,q-1,L,digits,2*digits)
        new=block_poly(p,a,q,0,digits,2*digits)
        for x,y in zip(old,new):
            assert all((b-c)%(mod//3)==0 for b,c in zip(x[0],y[0]))
            assert any((b-c)%mod for b,c in zip(x[0],y[0]))
            full+=len(x[0])
    # Literal odd powers use exact integer binomial coefficients, rather than
    # the unit recurrence from the Taylor checker above.
    for r in (5,11,17):
        val=(exact_power(P,r,mod)-pow(2,r*(P-U),mod)*exact_power(U,r,mod))%mod
        assert val==mod//3,(q,r,val)
        sharp+=1
print(f"PASS: {full} block coefficient comparisons and {sharp} sharp literal power cases for p=3.")
