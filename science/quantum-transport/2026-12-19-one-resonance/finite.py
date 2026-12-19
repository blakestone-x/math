"""Quantitative two-reservoir bound. Run with Python 3, assertions enabled."""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from pathlib import Path
import os
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

base = Path(os.environ.get("TRANSPORT_ROOT",Path(__file__).resolve().parents[1]))
sys.path.insert(0,str(base / "2026-12-19-jeffreys"))
sys.path.insert(0,str(base / "2026-12-19-corner"))
import bypass as B
import continuation as C

S = B.S
pi_lo = 16*sum(F((-1)**k, (2*k+1)*5**(2*k+1)) for k in range(8))-F(4,239)
pi_hi = pi_lo+F(16,17*5**17)+F(4,3*239**3)
M1,M2 = F("3.289867"),F("3.289869")
assert M1 < pi_lo**2/3 < pi_hi**2/3 < M2
ERR = F(".00045")
THRESHOLD = F(".4")


def sqrt(x,up=False):
    n = 10**11
    return F(isqrt(int(x*n*n))+int(up), n)


def slopes():
    # Bound ratios at the affine reference power. Use factored formulas including q=0.
    def D(z,up=False):
        return (z+sqrt(1-z+z*z,up))/(2*(1-z))
    def tc(z,denom):
        k = 1/z
        return denom*(k*k+k+2)/(2*z*(1+z))
    n = 10000
    for i in range(3*n//4):
        l,h = F(i,n),F(i+1,n)
        u,v = l/(2*M2),h/(2*M1)
        near,far = D(u),D(v,True)
        assert 1-far > B.P
        r,R = sqrt(1-v), sqrt(1-u,True)
        a0,a1 = tc(R,1/(2*M2)),tc(r,1/(2*M1))
        r,R = sqrt(1+4*u*near),sqrt(1+4*v*far,True)
        c0,c1 = tc(R,2*near/M2),tc(r,2*far/M1)
        assert F(".15") < a0 <= a1 < B.A and a1*h < F(".132")
        assert F(".27") < c0 <= c1 < F(B.cold_slope(int(l*S)),S) and c1*h < F(".21")
    print("Verified affine ratios on",3*n//4,"cells",flush=True)


@lru_cache(maxsize=None)
def normalized(t):
    if t == 0:
        return M2/4
    return C.whole(C.scaled(t,C.P),0)[1]/t**2


def trial(t,theta):
    k = theta*t
    return M1*theta*(1-theta)*(1+k/2)/(1+k)**2


def errors():
    # Fixed trial at a slope near the optimizer at the middle of each panel.
    a,b = F(0),F(0)
    step = F(1,200)
    for j in range(-42,27):
        u,v = j*step,(j+1)*step
        m = (u+v)/2
        low,high = F(0),F(1)
        for _ in range(20):
            theta = (low+high)/2
            r = 1+m*theta
            if (r**3+r-2)/(2*m) < 1:
                low = theta
            else:
                high = theta
        err = max(normalized(t)-trial(t,theta) for t in (u,v))+F(11,8)*step**2
        if j<0:
            b = max(b,err)
        else:
            a = max(a,err)
    val = 2*B.A**2*a+B.C**2*b
    print("Upper bounds on normalized losses",float(a),float(b),"total",float(val),flush=True)
    assert val < ERR


def cell(lo, hi, qmin, qmax, dy, depth=0):
    # Same cell rule as bypass.py, adding the cost of using affine returns.
    l,h = F(lo,S), F(hi,S)
    b = B.price(l,F(qmin,S))*h/(1+h) + h*(1+h)*(ERR+B.integrate(lo,hi,qmin,qmax,dy))/B.BETA
    if b < THRESHOLD:
        return 1,b
    if depth==6:
        raise ValueError(tuple(float(F(u,S)) for u in (lo,hi,qmin,qmax)),float(b))
    mid = (lo+hi)//2
    z = (qmin+qmax)//2
    rows = ((qmin,z),(z,qmax)) if qmax-qmin > dy//2 else ((qmin,qmax),)
    res = [cell(l,r,p,q,dy//2,depth+1) for l,r in ((lo,mid),(mid,hi)) for p,q in rows]
    return sum(t for t,_ in res),max(u for _,u in res)


def compact():
    panels = []
    for i in range(10):
        for j in range(10):
            for lo,hi in [(0,30),(30,45),(45,55),(55,60),(60,65),(65,70),(70,75)]:
                panels.append(cell((10*i+j)*S//10, (10*i+j+1)*S//10,
                                   lo*S//100, hi*S//100, S//20))
        print(i+1,"panels",sum(n for n,_ in panels),"max",float(max(b for _,b in panels)),
              "<",float(THRESHOLD),flush=True)


if __name__=="__main__":
    slopes()
    errors()
    compact()
