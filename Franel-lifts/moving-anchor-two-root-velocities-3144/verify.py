#!/usr/bin/env python3
"""Exact rational obstructions, weighted short rows and literal Hensel checks."""
from functools import lru_cache
from fractions import Fraction as Q
from math import comb, factorial, prod, isqrt

if not __debug__:
    raise RuntimeError("Do not disable assertions")


def mod(x, p):
    r = Q(x)
    return r.numerator * pow(r.denominator, -1, p) % p


@lru_cache(None)
def bern(n):
    return Q(1) if not n else -sum(comb(n + 1, k) * bern(k) for k in range(n)) / (n+1)


def weighted(b, e, j=0):
    # (b!)^e G, omitting one X+j when j>0. Also multiply by y^2.
    v = [1]
    for i in range(1, b + 1):
        for _ in range(e - (i == j)):
            v = [i * a + z for a, z in zip(v + [0], [0] + v)]
    c = Q(b + 1, 2)
    v2 = [a * c*c + 2*c*z + t for a, z, t in
          zip(v + [0, 0], [0] + v + [0], [0, 0] + v)]
    return v, v2


@lru_cache(None)
def data(b, e):
    scale = factorial(b)**e
    v, v2 = weighted(b, e)
    u, a2 = (sum(x*bern(k) for k, x in enumerate(z))/scale for z in (v, v2))
    c = Q(0)
    iv = Q(0)
    for j in range(1, b + 1):
        v, v2 = weighted(b, e, j)
        # Evaluate E by I(sum R_j)-A/e, not via the centered contour.
        c += sum(Q(x, k) * ((-1)**k - (-j)**k) for k, x in enumerate(v, 1))
        iv += sum(x*(bern(k) - (-j)**k)/k for k, x in enumerate(v2, 1))
    c /= scale
    m = iv / scale - a2/e
    lam = Q(e-1, e)
    delta = Q(b*b-1, 24)
    j1 = c - lam*u
    d1 = j1 + b*e*c
    k1 = (b*e+1)*(m-delta*c)-lam*(a2-delta*u)
    w = m*u-a2*c
    t = 3*j1+b*e*c
    assert all((u, c, j1, d1, k1, w, t))
    return u, c, j1, d1, a2, m, k1, w, t


def signs():
    for e, bs in [(2, range(2, 7)), (4, range(2, 24)), (6, range(2, 7))]:
        rows = [data(b, e)[6:] for b in bs]
        out = ["".join("+" if x > 0 else "-" for x in vals) for vals in zip(*rows)]
        exp = (["+"*5, "+"*5, "+"*5] if e == 2 else
               ["+-+-+" + "+"*17, "+-"*11, "-+-" + "+"*19]
               if e == 4 else ["+"*5, "+"*5, "-"*5])
        assert out == exp, (e, out, exp)
        print("signs e", e, "Z W T:", *out)
    assert 4**24 > 11200*24**7 and 4*24**7 > 25**7
    assert 8*comb(16, 8) > 2*5*972*9
    assert Q(1, 8) <= Q((24-3)**2*(24-2), 4*24**2*(24+2))


def prime(p):
    return p > 1 and all(p % j for j in range(2, isqrt(p)+1))


def factors():
    for b, e, expected in [
        (2, 2, [1, 1, 7, 125, 11, 23]),
        (2, 4, [1, 3, 1, 9*61, 1, 37]),
        (3, 2, [13, 8, 61, 443, 887, 41]),
        (3, 4, [41, 17*41*61, 23*41*79, 73*131, 41*103, 41*1297]),
    ]:
        vals = data(b, e)
        nums = [abs(vals[i].numerator) for i in (1, 2, 3, 6, 7, 8)]
        assert nums == expected
        print("numerators b e", b, e, "C J D Z W T", *nums)
    assert all(prime(q) for q in (5, 7, 11, 13, 17, 23, 37, 41, 61, 73,
                                  79, 103, 131, 443, 887, 1297))


def power_index(e, p, m, r):
    # Lift p-adic r to a nonnegative integer in the right Teichmuller class.
    return e + (p-1) * ((r-e)*pow(p-1, -1, m) % m)


def binoms(n):
    c = 1
    for j in range(n):
        yield c
        c, rem = divmod(c*(n-1-j), j+1)
        assert rem == 0


def short(p, b, e, r, h):
    a = p-b
    m = p**h
    t = power_index(e, p, m, r)
    w = [pow(c, t, m) for c in binoms(a)]
    return sum(w) % m, sum((2*j-a+1)**2 * v for j, v in enumerate(w))*pow(4,-1,m) % m


def eta(p):
    x = sum(pow(j, -2, p*p) for j in range(1, p)) % (p*p)
    assert x % p == 0
    return x//p


def weighted_checks():
    count = 0
    for p in (11, 13, 17, 19, 23, 29, 31, 37, 41, 43):
        for e in range(2, (p-4)//2+1, 2):
            for b in range(2, (p-4)//e+1):
                u, c, j, d, a2, m, z, w, t = data(b, e)
                for r in (0, 1, 2, e, 1-b):
                    s, v = short(p, b, e, r, 2)
                    assert s == p*mod(-e*c+j*r, p)
                    assert v == p*mod(-e*m+r*(m-Q(e-1,e)*a2), p)
                    count += 1
    print("literal weighted short rows", count)


def shape(p, b, e, r, h):
    a = p-b
    s, v = short(p, b, e, r, h)
    x = a*r
    return mod(Q(x*(3-x), 2)*v + Q(x*(3*x**3-2*x*x-3*x+3-a*a), 24)*s, p**h)


def digit(p, x):
    assert x
    d = 0
    while x % p == 0:
        d += 1
        x //= p
    return d, x % p


def exceptions():
    assert [eta(p) for p in (11, 13, 17)] == [10, 12, 14]
    # Unscaled exponent with S(r)=0 mod p^h, located independently by
    # finite differences in the literal short row.
    for p, b, e, want in [
        (11, 2, 2, [(0, 4), (2, 9)]),
        (23, 2, 2, [(0, 8), (1, 4)]),
        (37, 2, 4, [(0, 5), (1, 18)]),
        (61, 2, 4, [(1, 46), (0, 53)]),
        (41, 3, 2, [(0, 39), (1, 26)]),
        (443, 3, 2, [(1, 229), (0, 193)]),
        (887, 3, 2, [(0, 304), (1, 832)]),
        (73, 3, 4, [(1, 11), (0, 16)]),
        (103, 3, 4, [(0, 99), (1, 40)]),
        (131, 3, 4, [(1, 30), (0, 109)]),
        (1297, 3, 4, [(0, 1269), (1, 874)]),
    ]:
        assert p > b*e+5 and eta(p)
        h = 4 if p == 11 else 3
        rho = pow(p-b, -1, p**(h-1))
        sec = 0
        for k in range(1, h):
            step = p**(k-1)
            y = short(p, b, e, sec, k+1)[0]
            dy = short(p, b, e, sec + step, k+1)[0] - y
            assert y % p**k == dy % p**k == 0
            sec += step * (-y//p**k * pow(dy//p**k, -1, p) % p)
        assert short(p,b,e,sec,h)[0] == 0 and (rho-sec) % p
        d = mod(data(b,e)[3], p)
        vv = [shape(p,b,e,x,h) for x in (rho,sec)]
        pairs = [digit(p, v) for v in vv]
        got = [(k-1, -eta(p)*x*pow(der,-1,p) % p)
               for (k, x), der in zip(pairs, (-d,d))]
        assert got == want
        print("special p b e", p, b, e, "h", h, "roots", rho, sec,
              "H", *vv, "eta D", eta(p), d, "extra digits", got)
    for p, b, e, beta, want in [
        (61,3,2,53,[7,54]), (23,3,4,7,[14,9]), (79,3,4,56,[5,74]),
    ]:
        a = p-b
        rho = pow(a, -1, p*p)
        assert short(p,b,e,rho,3)[0] == beta*p*p
        r0 = shape(p,b,e,rho,2)//p
        j = mod(data(b,e)[2], p)
        zz = [0, -beta*pow(j,-1,p) % p]
        got = [eta(p)*r0*pow(a*(beta+2*j*z), -1, p) % p for z in zz]
        assert got == want
        print("split p e",p,e,"beta J eta H/p",beta,j,eta(p),r0,"z",zz,"digits",got)
    for p, e, want in [(13, 2, 12), (17,4,5), (61,4,47)]:
        r0 = pow(p-3,-1,p)
        d = mod(data(3,e)[3],p)
        assert eta(p)*(shape(p,3,e,r0,2)//p)*pow(d,-1,p) % p == want
    for p,e,g,counts in [(13,2,2,[2,0,4,0,2,2]), (41,4,6,[6,2,8,2,2,4,4,6,4,0])]:
        assert len({pow(g,i,p) for i in range(p-1)}) == p-1
        w = [pow(c,e,p) for c in binoms(p-3)]
        assert [w.count(pow(g,e*j,p)) for j in range((p-1)//e)] == counts
        diffs = [x-y for x,y in zip(counts, counts[len(counts)//2:])]
        assert diffs == [diffs[0]*(-1)**k for k in range(len(diffs))]
    p = 41
    for r, expected in [(1,35),(27,13)]:
        t = 4-r
        der = (3*(28*t*t+9*t+8)-(1+3*r)*(56*t+9)) % p
        h = shape(p,3,4,r,2)//p
        assert -eta(p)*h*pow(der,-1,p) % p == expected
    print("fixed roots, one-root cases, and collapsed nonzero velocities: pass")


def roots(p, b, e, q, h, kind):
    # Raw positive-integer exponents chosen to full input precision.
    # Root location by direct values and finite differences, independent of
    # rational invariants, Bernoulli formulas, and increment approximations.
    a = p-b
    n = a*p**q
    norm = dict(simple=1, split=3, collapsed=2)[kind]
    den = p**(q+norm)
    modulus = den*p**h
    coeff = [c % modulus for c in binoms(n)]
    assert coeff == coeff[::-1]
    middle = coeff[n//2] if n % 2 else 0
    coeff = coeff[:n//2]
    mul = p if kind == "split" else 1
    off = pow(a, -1, modulus) if kind == "split" else 0

    def value(z):
        r = (off + mul*z) % modulus
        idx = power_index(e,p,modulus,r)
        total = 2*sum(pow(u,idx,modulus) for u in coeff)
        if n % 2:
            total += pow(middle,idx,modulus)
        raw = (1 - n*r) * total % modulus
        assert raw % den == 0
        return raw//den

    current = [z for z in range(p) if value(z) % p == 0]
    for k in range(1,h):
        step = p**k
        new = []
        for z in current:
            v = value(z)
            dv = value(z+step)-v
            assert v % step == dv % step == 0
            t = -v//step*pow(dv//step,-1,p) % p
            y = z+t*step
            assert value(y) % (step*p) == 0
            new.append(y)
        current = new
    if kind == "simple":
        current.sort(key=lambda r:(a*r-1) % p)
    return current


def direct():
    for p,b,e,h,kind,steps in [
        (11,3,2,7,"simple",[[(3,4),(3,6)],[(6,4),(6,6)]]),
        (13,2,4,7,"simple",[[(3,7),(3,3)],[(6,7),(6,3)]]),
        (17,2,6,4,"simple",[[(3,5),(3,3)]]),
        (19,3,4,4,"simple",[[(3,15),(3,15)]]),
        (11,2,2,9,"simple",[[(3,4),(5,8)],[(6,4),(8,9)]]),
        (23,2,2,5,"simple",[[(3,8),(4,4)]]),
        (23,3,4,5,"split",[[(2,14),(2,9)],[(5,14),(5,9)]]),
        (41,3,4,3,"collapsed",[[None,(2,35),(2,13)]]),
    ]:
        old = roots(p,b,e,0,h,kind)
        print("literal", p,b,e,kind,"h",h,"level 0",old)
        for q,expected in enumerate(steps,1):
            new = roots(p,b,e,q,h,kind)
            assert len(new) == len(old) == len(expected)
            got = []
            for z,w in zip(new,old):
                diff = (z-w) % p**h
                got.append(digit(p,diff*p) if kind == "split" else
                           (digit(p,diff) if diff else None))
            assert got == expected, (p,b,e,q,new,old,got,expected)
            print("level",q,new,"(order,digit)",got)
            if kind == "simple" and b*e+3<p and q == 1:
                u,c,j,d,a2,m,z,w,t = data(b,e)
                expected0 = [-eta(p)*z/(b*d), eta(p)*b*e*c*t*(e-1)*w/(2*j**3*d)]
                assert [mod(x,p) for x in expected0] == [
                    y if k == 3 else 0 for k,y in got]
            old = new


if __name__ == "__main__":
    signs()
    factors()
    weighted_checks()
    exceptions()
    direct()
    print("PASS: exact finite checks only; infinite statements require proof")
