"""Exact, deterministic certificate for the finite necklace comparisons."""
from fractions import Fraction as Q
from math import factorial, isqrt
from functools import lru_cache


def atan_bounds(d):
    terms = [Q((-1)**j,(2*j+1)*d**(2*j+1)) for j in range(14)]
    return sum(terms), sum(terms[:-1])


# Machin: pi=16 atan(1/5)-4 atan(1/239).
pL, pU = Q(314159265,10**8), Q(314159266,10**8)
v, w = atan_bounds(5)
x, y = atan_bounds(239)
assert pL < 16*v-4*y < 16*w-4*x < pU
rL, rU = Q(173205080,10**8), Q(173205081,10**8)
assert rL**2 < 3 < rU**2
aL, aU = pL/3+rL/2, pU/3+rU/2
sL, sU = Q(8581374,10**7), Q(8581375,10**7)
assert sL**2 < 2*aL/(3*rU) < 2*aU/(3*rL) < sU**2
dL, dU = sL*rL, sU*rU


def poly_upper(n):
    return Q(n*n,4)/pL + 11*pU/12-n*aL/2


def rows(n):
    small = {7:(2,3,2), 8:(2,3,3), 9:(2,2,3,2),
             10:(2,3,3,2), 11:(3,3,3,2), 12:(3,4,3,2),
             13:(3,3,4,3)}
    if n in small:
        return small[n]
    k = 1+isqrt(n-1)
    l, m = divmod(n,k)
    return (k,)*l+((m,) if m else ())


@lru_cache(None)
def trig(i):
    beta = Q(i,4096)
    assert 0 < beta < pL
    # Taylor polynomials through degree 24, remainder <= beta^25/25!.
    s = sum((-1)**j*beta**(2*j+1)/factorial(2*j+1) for j in range(12))
    c = sum((-1)**j*beta**(2*j)/factorial(2*j) for j in range(13))
    err = beta**25/factorial(25)
    assert 0 < s-err < s+err
    return beta, s-err, s+err, c-err, c+err


def trial(i, wL, wU):
    beta, sl, su, cl, cu = trig(i)
    upper = max(q*z for q in (sl,su) for z in (cl,cu))
    numerator = beta-upper
    assert numerator > 0
    return wU*beta/sl, wL**2*numerator/(4*su**2)


def verify():
    margin = Q(1,100)
    worst = []
    for n in range(7,256):
        R = rows(n)
        assert sum(R)==n and min(R)>0
        h = len(R)+R[0]+R[-1]+sum(max(1,abs(l-r)) for l,r in zip(R,R[1:]))
        budget = 2*n*aL-(3*n+h)*sU-margin
        T = poly_upper(n)
        assert budget>0 and T>0
        if n==7:
            assert budget**2>4*pU*T
            print("n=7 detached disk, h =",h)
            continue
        if n==8:
            wL,wU,base=sL,sU,Q(0)
        else:
            k = R[0]-1
            wL,wU,base=k*dL,k*dU,k*aL/6
            assert k>0
        lo,hi=1,12867
        while hi-lo>1:
            i=(lo+hi)//2
            if trial(i,wL,wU)[0]<budget:
                lo=i
            else:
                hi=i
        cost,area=trial(lo,wL,wU)
        assert cost<budget and area+base>T
        worst.append((area+base-T,n,lo))
        if n<=14 or n==17 or n==255:
            print("n",n,"h",h,"angle numerator",lo)
    g,n,i=min(worst)
    print("cap trials certified:",len(worst))
    print("least area slack at n",n,"angle numerator",i,
          "lower bound in millionths",10**6*g//1)
    # For n>=256, h<=4 sqrt(n)+4, and a detached disk costs less than n.
    extra=2*aL-3*sU-1-sU*(Q(4,16)+Q(4,256))
    assert extra>0 and 256*extra>margin
    print("tail relative saving, millionths at least:",10**6*extra//1)
    print("all strict margins exceed 1/100")


if __name__=="__main__":
    assert __debug__
    verify()
