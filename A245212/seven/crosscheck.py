"""Direct polynomial evaluation and binary search, independent of the modular filters."""
from math import isqrt


def primes(bound):
    sieve = bytearray(b'\x01') * (bound + 1)
    sieve[:2] = b'\x00\x00'
    for p in range(2,isqrt(bound)+1):
        if sieve[p]:
            sieve[p*p::p] = b'\x00' * (1 + (bound-p*p)//p)
    return [p for p in range(11,bound+1) if sieve[p]]


def moments(p,e):
    powers = [p**i for i in range(e+1)]
    return (e+1)*powers[-1], sum((i+1)*v for i,v in enumerate(powers)), sum(powers)


def product(u,v):
    return tuple(a*b for a,b in zip(u,v))


def check():
    patterns = checked = 0
    for b in range(49,56):
        U,H,S = product(moments(2,6),moments(7,b))
        for c in range(1,4):
            for d in range(1,4):
                patterns += 1
                k = (c+1)*(d+1)
                g = (2*U-H)*k-S
                if g <= 0:
                    continue
                for q in primes(4*U*k//g):
                    u,x,y = product((U,H,S),moments(q,c))
                    if (d+1)*(2*u-x)-y <= 0:
                        continue
                    def sign_at(r):
                        w,h,s = moments(r,d)
                        return x*h + y*s - 2*u*w
                    checked += 1
                    lo,hi = q+1,q+1
                    if sign_at(lo) < 0:
                        continue
                    while sign_at(hi)>0:
                        hi *= 2
                    while lo<hi:
                        middle=(lo+hi)//2
                        if sign_at(middle)<=0:
                            hi=middle
                        else:
                            lo=middle+1
                    if sign_at(lo)==0:
                        raise ValueError((b,c,d,q,lo))
    print(f'{patterns} patterns, {checked} prime prefixes below the limiting value, 0 integer solutions')


if __name__ == '__main__':
    check()
