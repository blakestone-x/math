#!/usr/bin/env python3
"""Exact checks independent of the analytic inequality, standard library only."""
from collections import Counter
from functools import cache
from math import gcd, lcm

# Independent literal traversal of the original map on ordered pairs.
def literal(n):
    visited = bytearray(n * n)
    lengths = Counter()
    for x0 in range(n):
        for y0 in range(n):
            if visited[x0 * n + y0]:
                continue
            x, y, size = x0, y0, 0
            while not visited[x * n + y]:
                visited[x * n + y] = 1
                size += 1
                x, y = y, (x + y) % n
            assert (x, y) == (x0, y0)
            lengths[size] += 1
    assert sum(j * c for j, c in lengths.items()) == n * n
    return lengths


@cache
def factor(n):
    ans = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            ans.append((p, e))
        p += 1 if p == 2 else 2
    if n > 1:
        ans.append((n, 1))
    return tuple(ans)


def fib(n, mod):
    """F_n, F_(n+1), repeated doubling in Z/mod."""
    x, y = 0, 1 % mod
    for b in bin(n)[2:]:
        a, c = x * (2*y - x) % mod, (x*x + y*y) % mod
        x, y = (a, c) if b == '0' else (c, (a+c) % mod)
    return x, y


def reduce_order(order, is_identity):
    assert is_identity(order)
    for r, e in factor(order):
        for _ in range(e):
            if not is_identity(order // r):
                break
            order //= r
    assert is_identity(order)
    assert all(not is_identity(order // p) for p, _ in factor(order))
    return order


@cache
def seed(p):
    assert p > 2 and p != 5
    # Euler criterion for split type; test roots only when needed.
    if pow(5, (p-1)//2, p) != 1:
        assert pow(5, (p-1)//2, p) == p-1
        roots = ()
        d = reduce_order(2 * (p + 1), lambda k: fib(k, p) == (0, 1))
    else:
        roots = tuple(x for x in range(p) if (x*x-x-1) % p == 0)
        assert len(roots) == 2
        d = reduce_order(p - 1, lambda k: fib(k, p) == (0, 1))
    orders = tuple(reduce_order(p-1, lambda k: pow(x,k,p) == 1) for x in roots)
    if roots:
        assert lcm(*orders) == d
    return d, orders


def quotient(n, d):
    q, r = divmod(n, d)
    assert r == 0, (n, d)
    return q


@cache
def local(p, e):
    s = Counter({1: 1})
    if p == 2:
        for j in range(1, e+1):
            u = 2**(j-1)
            s[3*u] += u
    elif p == 5:
        for j in range(1, e+1):
            u = 5**(j-1)
            s[4*u] += u
            s[20*u] += u
    else:
        d, orders = seed(p)
        for j in range(1, e+1):
            n = p**j
            D = reduce_order(d*p**(j-1), lambda k: fib(k, n) == (0, 1))
            wj = quotient(D, d)
            primitive = p**(2*j) - p**(2*j-2)
            if not orders:
                s[D] += quotient(primitive, D)
            else:
                phi = (p-1)*p**(j-1)
                s[D] += quotient(primitive-2*phi, D)
                for v in orders:
                    s[v*wj] += quotient(phi, v*wj)
    assert sum(j * c for j, c in s.items()) == p**(2*e)
    return s


def spectrum(n):
    s = Counter({1: 1})
    for p, e in factor(n):
        t = Counter()
        for i, a in s.items():
            for j, b in local(p, e).items():
                t[lcm(i, j)] += gcd(i, j) * a * b
        s = t
    assert sum(i*a for i, a in s.items()) == n*n
    return s


def predicts_equality(n):
    if n == 1:
        return True
    pp = factor(n)
    if len(pp) != 1:
        return False
    p, e = pp[0]
    if p == 5:
        return True
    if p == 2:
        return False
    d, orders = seed(p)
    if orders or d != 2*(p+1):
        return False
    if e == 1:
        return True
    return fib(d, p*p) != (0, 1)


def all_named(e):
    tests = [
        (3**e, (3**e+1)//2),
        (5**e, (5**e+1)//2),
        (7**e, (7**e+1)//2),
        (11**e, (6*11**e-1)//5+e),
        (13**e, (13**e+1)//2),
        (17**e, (17**e+1)//2),
        (19**e, (10*19**e-1)//9+e),
        (23**e, (23**e+1)//2),
        (29**e, (15*29**e-8)//7+2*e),
        (5*3**e, (3**(e+2)-3)//2),
        (2*5**e, 5**e+1),
        (3*5**e, (5**(e+1)-1)//2),
        (4*5**e, 3*5**e+1),
        (6*5**e, 5**(e+1)-1),
        (2*7**e, 7**e+1),
    ]
    if e >= 1:
        tests += [(2*3**e, 2*(3**e-1)), (10*3**e, 6*(3**(e+1)-5))]
    if e >= 3:
        tests += [(3*2**e, 9*2**e-42)]
    return tests


def main():
    # Printed A015134 terms and independently followed cycle spectra.
    prefix = (1,2,2,4,3,4,4,8,5,6,14,10,7,8,12,16,9,16,22,16,
              29,28,12,30,13,14,14,22,63,24,34,32,39,34,30,58,
              19,86,32,52,43,58,22,78,39,46,70,102,25,26,42,40,
              27,52,160,74,63,126,62,70,63,134,104,64,57,78,34,
              132,101,60,74,222)
    bound = 240
    literal_states = sum(n*n for n in range(1,bound+1))
    for n in range(1, bound+1):
        brute = literal(n)
        assert spectrum(n) == brute, n
        a = sum(brute.values())
        assert 2*a >= n+1
        assert (2*a == n+1) == predicts_equality(n), n
        if n <= len(prefix):
            assert a == prefix[n-1]
    print(f"literal/spectral agreement n=1..{bound}: {literal_states} states, "
          f"all {len(prefix)} displayed OEIS terms matched")
    upper = 4000
    equal = []
    for n in range(1, upper+1):
        a = sum(spectrum(n).values())
        assert 2*a >= n+1
        assert (2*a == n+1) == predicts_equality(n), n
        if 2*a == n+1:
            equal.append(n)
    print(f"spectral bound and equality n=1..{upper}: {len(equal)} equality moduli; "
          f"first 20 = {equal[:20]}")
    published = [(3,8,()),(7,16,()),(11,10,(5,10)),(13,28,()),
                 (17,36,()),(19,18,(9,18)),(23,48,()),(29,14,(7,14))]
    for p,d,roots in published:
        D, orders = seed(p)
        assert D == d and tuple(sorted(orders)) == roots
        state, y = fib(d, p*p)
        assert state != 0 or y != 1
        assert literal(p) == local(p,1)
        print(f"p={p:2d} d={d:2d} root_orders={str(roots):8s} "
              f"(F_d,F_(d+1)) mod p^2 = {(state,y)}")
    named = [(n,a) for e in range(13) for n,a in all_named(e)]
    for n,a in named:
        assert sum(spectrum(n).values()) == a, (n,a)
    print(f"{len(named)} named formula checks through exponent 12")
    # Verify the split correction via the independently iterated count of
    # zero first-coordinates in the canonical Fibonacci cycle.
    primes = [p for p in range(3,2000,2) if p!=5 and factor(p)==((p,1),)]
    for p in primes:
        d, orders = seed(p)
        x, y = 0, 1
        z = 0
        for _ in range(d):
            z += x == 0
            x, y = y, (x+y)%p
        assert (x,y) == (0,1)
        delta = sum(d//v for v in orders)-2 if orders else 0
        assert delta == (z == 1)
    print(f"{len(primes)} odd p!=5 below 2000: split correction agrees with A053032 definition")
    print("PASS")

if __name__ == '__main__':
    main()
