"""Standard library only. Rigorous rational bounds for pole-budget.md."""
from fractions import Fraction as F
from math import comb, lcm
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Do not disable assertions")


def square(poly):
    out = [0]*(2*len(poly)-1)
    for i,x in enumerate(poly):
        for j,y in enumerate(poly):
            out[i+j] += x*y
    return out


def bernstein(degree, poly):
    """Power to Bernstein coefficients, scaled by a common integer."""
    den = [comb(degree,k) for k in range(degree+1)]
    mult = lcm(*den)
    return [sum(a*comb(i,k)*(mult//den[k])
                for k,a in enumerate(poly[:i+1])) for i in range(degree+1)]


def bisect(values):
    """Integer de Casteljau subdivision. Both children scaled by 2**degree."""
    n = len(values)-1
    left,right = [],[]
    for k in range(n+1):
        left.append(values[0] << (n-k))
        right.append(values[-1] << (n-k))
        values = [a+b for a,b in zip(values,values[1:])]
    return left,right[::-1]


SCALE = 10**15


def enclose(P,Q,depth):
    """Return floor and ceiling enclosures for the mean P/Q on [0,1]."""
    if depth:
        a,b = bisect(P)
        c,d = bisect(Q)
        lo,hi = enclose(a,c,depth-1)
        x,y = enclose(b,d,depth-1)
        return lo+x, hi+y
    assert min(Q)>0
    # Subtract the chord. Enclose the residual via Bernstein coefficients
    # at degree n+1, then add back the integral of the chord.
    N = len(Q)
    diff = P[0]*Q[-1]-P[-1]*Q[0]
    prod = Q[0]*Q[-1]
    low,high = None,None
    for k in range(N+1):
        u = (N-k)*Q[k%N]
        v = k*Q[k-1]
        num = (N-k)*P[k%N]+k*P[k-1]
        a = 2*num*prod+(v-u)*diff
        b = 2*prod*(u+v)
        q = SCALE*a//b
        low = q if low is None else min(low,q)
        high = q if high is None else max(high,q)
    return low, high+1


def moments(A,B,depth):
    """Use inversion on the outer half-line, then evenness."""
    Q = square(A)
    P = square(B)
    for k,p in enumerate(P):
        Q[k] += p
    n = len(Q)+1
    results = []
    for power in (0,2):
        inner = [0]*power+P
        outer = [0]*(len(Q)-len(P)-2-power)+P[::-1]
        lo,hi = 0,0
        for num,den in [(inner,Q),(outer,Q[::-1])]:
            assert len(num)<=n+1
            a,b = enclose(bernstein(n,num),bernstein(n,den),depth)
            lo += 2*a
            hi += 2*b
        results.append((F(lo,SCALE << depth),F(hi,SCALE << depth)))
    return results


def run():
    data = json.loads(Path(__file__).with_name("filters.json").read_text())
    for row in data:
        n,A,B = row['degree'],row['A'],row['B']
        assert len(A)==n+1 and len(B)<=n-1 and A[-1] > 0 and B[0]>0
        assert all(not a for k,a in enumerate(A) if k%2!=n%2)
        assert all(not b for k,b in enumerate(B) if k%2)
        for depth in range(7,15):
            (lo0,hi0),(lo2,hi2) = moments(A,B,depth)
            assert min(lo0,lo2)>0
            target = F(row['target'],100000)
            lower = 3*lo0**3/(4*hi2)
            upper = 3*hi0**3/(4*lo2)
            if target**2 < lower and upper < (target+F(1,100000))**2:
                break
        else:
            raise ArithmeticError((n,float(lower)**.5,float(upper)**.5))
        print(f"degree {n}, poles <= {3*n+6}, panels {2**depth}, "
              f"3R in ({float(target):.5f}, {float(target+F(1,100000)):.5f})")
    # Fixed-count cubic stage at p=16/25, pi bounded by Machin's identity.
    p = F(16,25)
    series = lambda x,n: sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n))
    pi_low = 16*series(F(1,5),10)-4*series(F(1,239),3)
    pi_high = 16*series(F(1,5),11)-4*series(F(1,239),4)
    value = 3*p*(4*p*p+10*p+1)**3/(2*(2*p+1)**6*(8*p+1))
    assert F(285261,100000)**2 < value*pi_low**2 < value*pi_high**2 < F(285262,100000)**2
    print("PASS cubic compensation: 2.85261 < 3R < 2.85262")


if __name__ == '__main__':
    run()
