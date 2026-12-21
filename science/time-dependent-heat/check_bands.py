"""Finite diagnostics for horizontal-bands.md. Python 3.10+, no dependencies.

Lattice checks and exponent balancing use exact arithmetic. Floating point
values evaluate cost majorants with absolute constants removed. They neither
simulate the heat equation nor prove estimates for arbitrary heights.
"""
import math
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from random import Random


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def costs(H, k0, lo, hi):
    J, K = lo*k0, hi*k0
    a, d = min(Q(1), K/H), J/H
    modes, vel, test, sign = [], 0., 0., 0.
    for i in range(H.bit_length()):
        s = 1 << i
        n = max(lo, math.ceil(a*H/(s*k0)))
        check(lo <= n <= hi, 'lattice')
        k = n*k0/H
        check(a/s <= k <= Q(1,s)+d, 'frequency bounds')
        if modes:
            check(n <= modes[-1] <= 2*n, 'adjacent wave numbers')
        modes.append(n)
        k = float(k)
        U = min(s,H/s)**(1/6)+float(d)*math.sqrt(H)*(s/H)**.25
        vel += s*U**2*(s**-2+k**-2*s**-4+k*k)
        test += s*(s**-2+k*k)/U**2
        sign += 1/U
    if J >= 1:
        q = J
    elif K <= 1:
        q = K
    else:
        q = k0*math.floor(1/k0)
    check(J <= q <= K and (q/k0).denominator == 1, 'steady lattice')
    small = min(1,K*K,J**-4)*(1+q*q+q**-2)*(1+q*q)
    check(small <= 12, 'small enhancement bound')
    return vel/float(a**-2+d**4*H**2), test, sign


def main():
    b = (1-Q(1,5))/(4+Q(2,5))
    r = 1-4*b
    check((b,r)==(Q(2,11),Q(3,11)) and (1+2*b)/5==r, 'balance')
    print('EXACT  one-mode balance K ~ P^(2/11), flux ~ P^(3/11)')
    cases=[]
    for H in [8,13,32,129,789,4096,2**24,2**48]:
        for k0 in [Q(1,1024),Q(1,3),Q(1),Q(25),Q(2**20)]:
            for lo,hi in combinations_with_replacement([1,2,3,8,91,1234,2**25],2):
                cases.append((H,k0,lo,hi))
    rng = Random(1729)
    for _ in range(700):
        H = rng.randint(8, 2**rng.randint(4,44))
        k0 = Q(rng.randint(1,256),2**rng.randint(0,24))
        lo = rng.randint(1, 2**rng.randint(1,35))
        hi = lo + rng.randint(0, 2**rng.randint(1,43))
        cases.append((H,k0,lo,hi))
    result = [costs(*p) for p in cases]
    worst = [max(a) for a in zip(*result)]
    check(max(worst)<150,'sample diagnostic ceiling')
    print(f'PASS   {len(cases)} lattice cases including {sum(x==y for _,_,x,y in cases)} single modes')
    print('FLOAT  sample maxima for normalized velocity, spatial test and sign sums')
    print('       '+'  '.join(f'{x:.5f}' for x in worst))
    print('       Failure control a=1, d=H^(-1/2), k0=1, J=sqrt(H), K=H')
    print('       log2(H)   failed cost term / budget    revised sum / budget')
    for power in [6,12,24,48,96]:
        H = 2**power
        failed = Q(2**(power//3),2)
        revised = costs(H,Q(1),2**(power//2),H)[0]
        print(f'       {power:7d}   {float(failed):26.1f}    {revised:20.5f}')
    check(failed > 10**9 and revised < 150, 'failed trial not detected')
    print('PASS   original speed choice rejected at the stated obstruction')


if __name__=='__main__':
    main()
