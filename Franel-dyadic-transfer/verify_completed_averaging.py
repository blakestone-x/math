#!/usr/bin/env python3
"""Independent modular replay with genuinely nonintegral rational 2-adic coefficients."""
from math import comb


def weight(d):
    return (d + 1) // 2


def mod(k):
    return 1 << k


def coefficient(d, k, h):
    # Odd denominator defines a 2-adic coefficient, not generally an integer.
    m = mod(k)
    return ((1 << (weight(d)+h)) * (d*d+1) * pow(2*d+3,-1,m)) % m


def poly(k, h):
    return [coefficient(d,k,h) for d in range(2*k)]


def translate(p, c, k):
    m = mod(k)
    return [sum(comb(i,d)*p[i]*c**(i-d) for i in range(d,len(p))) % m
            for d in range(len(p))]


def numerator(p, k):
    m = mod(k)
    return [((1 << d)*(p[d]+b)) % m for d,b in enumerate(translate(p,1,k))]


def evaluate(p, t, k):
    m = mod(k)
    return sum(a*pow(t,d,m) for d,a in enumerate(p)) % m


def pad(p,n):
    return p+[0]*(n-len(p))


def main():
    tests = 0
    for h in range(4):
        for k in range(18):
            l = k+3
            p,q = poly(k,h),poly(l,h)
            for c in (-7,-1,0,1,6):
                low,high = translate(p,c,k),translate(q,c,l)
                assert [a % mod(k) for a in high] == pad(low,len(high))
                assert all(a % mod(min(weight(d)+h,k)) == 0 for d,a in enumerate(low))
                for t in (-11,-1,0,4):
                    assert evaluate(low,t,k) == evaluate(p,t+c,k)
                tests += 1
            low,high = numerator(p,k),numerator(q,l)
            assert [a % mod(k) for a in high] == pad(low,len(high))
            for t in (-9,-1,0,3):
                assert evaluate(low,t,k) == (evaluate(p,2*t,k)+evaluate(p,2*t+1,k)) % mod(k)
            tests += 1
    print(f"{tests} completed translation/numerator precision cases passed.")


if __name__ == "__main__":
    main()
