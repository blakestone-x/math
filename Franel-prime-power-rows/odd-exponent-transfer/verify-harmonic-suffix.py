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



def check(p, s, blocks):
    P, precision = p**s, p**(2*s)
    wide = p*precision
    l = log_unit(2, p, wide, 2*s+1)
    # c=(p−1)/p*log<2>; lift before dividing the p.
    assert l % p == 0
    c = ((p-1)*(l//p)) % precision
    h = [(-c) % precision]
    for u in range(1, blocks*P):
        h.append((h[-1] - (pow(u,-1,precision) if u%p else 0)) % precision)
    n_suffix = 0
    for b in range(blocks):
        B = b*P
        suff = [0]*(P+1)
        psi = 0
        for j in range(P-1,-1,-1):
            x = h[B+j]
            eps = (-1)**j
            psi += eps*x*x*pow(2,-1,P)
            suff[j] = (suff[j+1]+eps*x) % precision
            if j and j % p == 0:
                unit = strip(B+j,p)
                scale = (B+j)//unit
                assert suff[j] % (scale*scale) == 0, (p,s,b,j)
                psi -= divided(suff[j], B+j, p, P)
                n_suffix += 1
        assert suff[0] == 0, (p,s,b)
        assert psi % P == 0, (p,s,b,psi%P)
    return n_suffix


scopes = [(p,s,5) for p in (5,7,11,13,17,19) for s in (1,2,3)]
scopes += [(5,4,8),(5,5,4),(7,4,4)]
count = sum(check(p,s,b) for p,s,b in scopes)
print(f"PASS: {sum(b for _,_,b in scopes)} harmonic variance blocks, "
      f"{count} aligned suffix divisibilities.")
