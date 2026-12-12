"""Bounded arithmetic replay for ordinary Franel rational-exponent ingredients.

Uses literal binomial rows and exact arithmetic, not numerical p-adic or
complex approximations. The infinite Kummer/logarithmic arguments are prose proofs.
"""
from functools import lru_cache
from math import comb, gcd, isqrt, lcm


def is_prime(n):
    return n > 1 and all(n % d for d in range(2, isqrt(n) + 1))


def val(n, p):
    assert n > 0
    s = 0
    while n % p == 0:
        n //= p
        s += 1
    return s


@lru_cache(None)
def row(N):
    ans = [1]
    for k in range(1, N):
        ans.append(ans[-1] * (N - k) // k)
    assert ans == ans[::-1]
    return tuple(ans)


def weight(b, e, m, n, p, digits=3):
    """Exact interpolation mod p^digits for reduced m/n with p not dividing n."""
    mod, order = p**digits, p**(digits - 1)
    w = pow(b, order, mod)  # p^(digits-1) is 1 modulo p-1
    principal = b * pow(w, -1, mod) % mod
    root = pow(principal, pow(n, -1, order), mod)
    assert root % p == 1 and pow(root, n, mod) == principal
    return pow(w, e, mod) * pow(root, m, mod) % mod


def ramification_checks(l, p):
    checks = 0
    for n in (2, 3, 4, p - 1, l, l*l, 2*l, 3*l*l, l**3):
        s = val(lcm(n, p - 1), l)
        assert s == val(n, l)
        ram = 1 if s == 0 else (l - 1) * l**(s - 1)
        assert ram % n != 0
        low = n // gcd(n, ram)
        assert low > 1 and (s != 0 or low == n)
        assert (s == 0 or low % l == 0)
        checks += 3
    return checks


def ramification_polynomials():
    checks = 0
    for l in (3, 5, 7, 11):
        for s in (1, 2):
            a = l**(s - 1)
            degree = a*(l - 1)
            c = [sum(comb(a*j, k) for j in range(l)) for k in range(degree + 1)]
            assert c[-1] == 1 and c[0] == l and all(x % l == 0 for x in c[:-1])
            checks += len(c) + 1
    return checks


def check_row(p, a, q):
    P, N, mod = p**q, a*p**q, p**3
    assert N <= 686
    base = row(N)
    anchors = row(a)
    for k, b in enumerate(base):
        j, h = divmod(k, P)
        assert b % p == (-1)**(h & 1)*anchors[j] % p != 0
    checks = N
    primes = [l for l in range(N//2 + 1, N) if is_prime(l)]
    assert primes
    for l in sorted({primes[0], primes[-1]}):
        assert l != p and (p-1) % l != 0
        assert all(b % l for b in row(N//p))
        middle = set(range(N-l, l))
        orders = tuple(val(b, l) for b in base)
        assert all(v == (k in middle) for k, v in enumerate(orders))
        checks += N+2+ramification_checks(l, p)
        cases = ((0,1,2),(2,-1,l),(p-3,2,l),(2,1,l*l),(p-3,-7,p-1),(0,0,1))
        for e,m,n in cases:
            if gcd(m,n) != 1:
                continue
            ws = tuple(weight(b,e,m,n,p) for b in base)
            central = sum(ws[k] for k in middle) % mod
            literal_log_coefficient = sum(w*v for w,v in zip(ws,orders)) % mod
            assert literal_log_coefficient == central
            assert central % p == 2*l*pow(anchors[l//P],e,p) % p != 0
            assert sum(ws) % p == 0
            alpha = weight(l,0,m,n,p)
            # Independently strip l from the literal central entries.
            stripped = sum(pow(base[k],p*p*e,mod)*weight(base[k]//l,0,m,n,p)
                           for k in middle) % mod
            assert (alpha*stripped) % mod == central
            checks += 4
            if a == 1:
                ss = tuple(weight((-1)**(k & 1)*b,0,m,n,p) for k,b in enumerate(base))
                positive_principal = ws if e == 0 else tuple(weight(b,0,m,n,p) for b in base)
                assert ss == positive_principal
                assert sum(ss[k] for k in middle) % p == 2*l % p != 0
                checks += 2
        if a == p-1:
            for e in range(2,p-1,2):
                assert sum(weight(b,e,0,1,p) for b in base) % mod == 0
                checks += 1
    return checks


def main():
    cases = {(p,a,1) for p in (5,7,11,13,17,19) for a in range(1,p)}
    cases |= {(p,a,2) for p in (5,7,11) for a in (1,2,3,p-1) if a*p*p<=686}
    cases |= {(p,a,3) for p in (5,7) for a in (1,2)}
    checks = ramification_polynomials() + sum(check_row(*case) for case in sorted(cases))
    print(f"{checks} exact arithmetic checks over {len(cases)} literal rows (N <= 686).")


if __name__ == "__main__":
    main()
