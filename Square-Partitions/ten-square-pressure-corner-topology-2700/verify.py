#!/usr/bin/env python3
"""2700: rational pressure bootstrap and four-corner topological certificate."""
from fractions import Fraction as F
from math import isqrt
from itertools import product

a = F(1, 10)
TOTAL = F("8.46")
PI_LO, PI_HI = F("3.141592653589"), F("3.141592653590")
GRID = 10**12

def ata(x, n):
    return sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)), F(0))

# Machin and alternating sums: an even number of terms bounds atan below.
assert (PI_LO < 16*ata(F(1,5),12)-4*ata(F(1,239),11)
        < 16*ata(F(1,5),11)-4*ata(F(1,239),12) < PI_HI)

def sqrt_bounds(x):
    assert x >= 0
    k = isqrt(x.numerator*GRID**2//x.denominator)
    L, U = F(k,GRID), F(k+1,GRID)
    assert L*L <= x < U*U
    return L, U

ROOT3_LO = sqrt_bounds(F(3))[0]
C_LO = sqrt_bounds(PI_LO*2*a)[0]
C_HI = sqrt_bounds(PI_HI*2*a)[1]

def sl(x):
    return sqrt_bounds(PI_LO*x)[0]

def floor_grid(x, n):
    return F(x.numerator*n//x.denominator, n)

K_TABLE = list(map(F, "12.73 12.26 11.77 11.24 10.68 10.07 9.41 8.66 7.79 6.70 5.05".split()))
B_TABLE = list(map(F, ".00512 .00555 .00606 .00669 .00748 .00851 .00993 .01201 .01547 .02275 .0622".split()))
EXPECTED = [
    (), (), (), (),
    (2,3,4,5), (1,2,3,4,5), (0,1,2,3,4), (0,1,2,3,4),
    (0,1,2,3,4), (0,1,2,3), (0,1,2),
]

def pressure_data(N):
    J = sqrt_bounds(20*(F(10713,2000)-N*ROOT3_LO/4))[1]
    G = K_TABLE[N-2]
    assert F(13,4)+J < G
    g = floor_grid(PI_LO/(4*G*G),10**5)
    b = g
    for k in range(16):
        hlo = sl(a+b)+sl(b)
        K = min(G, F(5,2)*(F("1.86")-hlo)+J)
        assert K>0
        u = floor_grid(PI_LO/(4*K*K),10**10)
        b = max(b,u)
    target = B_TABLE[N-2]
    assert g<=target<=b
    # Confirm the target alone gives a final valid one-sided pressure cap
    # whose reciprocal square pays both the direct and the 5/3 floor.
    k_final = min(G,F(5,2)*(F("1.86")-sl(a+target)-sl(target))+J)
    assert k_final > 0 and 4*k_final*k_final*target < PI_LO
    return g,target

def corner_options(m,g,b):
    # (full distinguished chambers, lower bound on this corner's surcharge).
    opts=[]
    if m == 0:
        cases = [(False, (F(0),g/9,a))]
    else:
        cases = [(True, (b,a)),
                 (False, tuple(sorted({F(0),g/9,a} | ({5*b/3} if 5*b/3<a else set()))))]
    for direct, vs in cases:
        for v in vs:
            if direct:
                assert b<=v<=a
            else:
                assert 0<=v<=a
            d = v if direct else max(v,5*b/3)
            for k in range(m+1):
                # k full special chambers: moving zero ones earlier is best.
                amount = v+k*a
                value = sl(max(v,g/9)) + 2*(m-k)*sl(d)-C_HI*amount/a
                for j in range(k):
                    value += sl(d+j*a)+sl(d+(j+1)*a)
                opts.append((k+int(v==a),value))
    return opts

def distributions(x,n=4,lo=0):
    if n == 0:
        if x == 0:
            yield ()
        return
    for y in range(lo,x//n+1):
        for tail in distributions(x-y,n-1,y):
            yield (y,)+tail

def row(N,x,options):
    if N+x+2<10:
        return None   # too few geometric chambers
    full_needed = max(0,20-2*N-x)
    lower = []
    for ms in distributions(x):
        dp={0:F(0)}
        for m in ms:
            nd={}
            for h,v in dp.items():
                for k,z in options[m]:
                    H,V=h+k,v+z
                    if H not in nd or V<nd[H]:
                        nd[H]=V
            dp=nd
        values=[z for h,z in dp.items() if h>=full_needed]
        if values:
            lower.append(10*C_LO+min(values))
    return min(lower) if lower else None

xmax=[]
excluded=[]
for N in range(2,13):
    g,b=pressure_data(N)
    opts=[corner_options(m,g,b) for m in range(10)]
    rows=[row(N,x,opts) for x in range(10)]
    kept=tuple(x for x,v in enumerate(rows) if v is not None and v<=TOTAL)
    assert kept == EXPECTED[N-2]
    xmax.append(max(kept) if kept else -1)
    excluded += [v-TOTAL for v in rows if v is not None and v>TOTAL]
    print(f"N={N:2} g={g} b={b} x={','.join(map(str,kept)) or 'none'}")

assert xmax == [-1,-1,-1,-1,5,5,4,4,4,3,2]
assert min(excluded)>F(".0033")
stats=[(N+2*x+2,N+x+2,2*N+x+1,x+1)
       for N,x in enumerate(xmax,2) if x>=0]
assert tuple(max(r[j] for r in stats) for j in range(4))==(20,16,27,6)
print("every finite rejected perimeter row clears 8.46 by > 0.0033")
print("6 <= N <= 12; maxima W/m/e/c = 20/16/27/6")
