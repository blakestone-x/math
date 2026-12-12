#!/usr/bin/env python3
"""Independent exact checks of the first omitted digit in odd Franel transfer."""
from math import comb, isqrt


def prime(p):
    return p > 1 and all(p % j for j in range(2, isqrt(p) + 1))


def bernoulli_mod(p):
    B = [1]
    for n in range(1, p-2):
        B.append(-sum(comb(n+1,j)*x for j,x in enumerate(B))*pow(n+1,-1,p)%p)
    return B[-1]


def central_unit(P, p, mod):
    # Split the signed exact central product, keeping only p-units.
    ans = 1
    for j in range(1, (P+1)//2):
        if j % p:
            ans = ans * (1-P*pow(j,-1,mod)) % mod
    return ans


def strip(x, p):
    while x % p == 0:
        x //= p
    return x


def literal(P, r, p, mod):
    b, total = 1, 1
    for k in range(1,P):
        b = b*strip(P-k,p)*pow(strip(k,p),-1,mod)%mod
        total += pow(b,r,mod)
    return total % mod


ps = [p for p in range(5,108) if prime(p)]
count = odd = 0
for p in ps:
    predicted = bernoulli_mod(p)*pow(12,-1,p)%p
    depths = 5 if p == 5 else 4 if p <= 11 else 3 if p <= 19 else 2
    for q in range(1,depths+1):
        P = p**q
        mod = p*P**3
        U = P//p
        R = pow(2,P-U,mod)
        den = R**2 % mod
        unit = central_unit(P,p,mod)
        if P<=1000:
            m = (P-1)//2
            m0 = (U-1)//2
            assert (unit*comb(U-1,m0)*(-1)**m0 - comb(P-1,m)*(-1)**m) % mod == 0
        assert (unit*pow(den,-1,mod)-1)%mod == predicted*P**3, (p,q)
        count += 1
        if P <= 1500:
            for r in (p+2, 3*p+2):
                d = (literal(P,r,p,mod)*pow(R,-r,mod)
                     *pow(literal(U,r,p,mod),-1,mod)-1)%mod
                assert d == predicted*P**3, (p,q,r,d)
                odd += 1
# First exceptional prime: use the base product directly, not Bernoulli computation.
p = 16843
mod = p**4
assert central_unit(p,p,mod) == pow(4,p-1,mod)
print(f"PASS: {count} central-quotient leading digits, {odd} literal odd-exponent digits, "
      "and exceptional prime 16843 at depth one.")
