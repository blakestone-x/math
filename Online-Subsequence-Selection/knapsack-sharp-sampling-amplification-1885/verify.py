"""Independent of third-party packages. Exact checks for amplification formulas.
Finite tests only; no part of the limiting proof is obtained by sampling.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from itertools import product


def atan_bounds(d):
    # arctan(1/d), by the integrated geometric series.
    z = F(1,d)
    terms = [(-1)**i * z**(2*i+1)/(2*i+1) for i in range(60)]
    return sum(terms),sum(terms[:-1])


scale = 10**39
a,b = atan_bounds(5)
c,d = atan_bounds(239)
# Machin's identity pi/2 = 8 atan(1/5)-2 atan(1/239);
# tangent addition gives tan(4 atan(1/5)) = 120/119.
x = F(5*2,25-1)
assert 2*x/(1-x*x)==F(120,119)
assert (F(120,119)-F(1,239))/(1+F(120,119*239))==1
l = F(isqrt(int((8*a-2*d)*scale*scale)),scale)
h = F(isqrt(int((8*b-2*c)*scale*scale))+1,scale)
assert l*l<=8*a-2*d<8*b-2*c<=h*h
assert h-l<=F(2,scale)


@lru_cache(None)
def kernel(i):
    # Outward rational enclosure of K(i/16)/K(0) for variance one.
    # 1-sqrt(pi/2)*x + integral_0^x (x-v) exp(-v^2/2) dv.
    z=F(abs(i),16)
    approx=F(1)
    term=z*z
    for j in range(161):
        inc=term/((2*j+1)*(2*j+2))
        approx+=inc
        term*=-z*z/(2*(j+1))
    # Taylor's theorem bounds exp on the negative real ray by its
    # even and odd truncations, including before terms decrease.
    low=approx-inc-h*z
    high=approx-l*z
    L=(low*scale).__floor__()
    U=(high*scale).__ceil__()
    assert 0<L<=U<=scale and U-L<=20
    return L,U


def bracket():
    tests=equal=0
    for a,b in product(range(0,49,2),repeat=2):
        if not a+b:continue
        for x in range(-48,49,3):
            L=b*kernel(x-a)[0]+a*kernel(x+b)[0]
            U=kernel(x)[1]*kernel((a+b)//2)[1]
            if a==b and x==0:
                equal+=1
                assert kernel(x-a)==kernel(x+b)==kernel((a+b)//2)
            else:
                assert L*scale>(a+b)*U
            tests+=1
    print("two-sided kernel tests",tests,"symmetric equalities",equal)


def rank_intervals():
    # d=1, T(n)=n^(1/4), S(n)=16/sqrt(n).
    # Inverse size prices G(j)=j^2/16 on rank (v(j+1),v(j)].
    g=lambda j:F(j*j,16)
    v=lambda j:F(1,j**4)
    checked=0
    for j in range(6,600):
        m=v(j)
        prev=v(j+1)
        weight=g(j)*(m-prev)
        assert weight/g(j)+prev==m
        increment=g(j)-g(j-1)
        mass=4*increment/j
        assert mass==F(1,2)-F(1,4*j)
        for t in [F(1,10000), F(1,2), F(1)]:
            f=prev+t*weight/g(j)
            assert prev<f<=m
            # Price increment just below g(j) has weighted rank v(j).
            price=g(j)-t*increment/2
            assert g(j-1)<price<g(j)
            checked+=1
    print("atomic rank and price splits",checked)
    tests=0
    for n in (10,50,100,500,1000,5000):
        for j in range(9*n//10,11*n//10+1):
            arg=(v(j)*n**4-1)*n/4
            assert 0<=arg-(n-j)<=F(5*(n-j)**2,n)
            assert F(9,10)<=F(j,n)<=F(11,10)
            tests+=1
    print("moving-coordinate tests",tests)


def pasting():
    # Finite integration-by-parts checks, with atoms on both ramp endpoints.
    tests=0
    for start in (3,12,48):
        def theta(t):
            return max(F(0),min(F(1),F(t-start,start)))
        atoms=range(3*start+1)
        for p in range(1,10):
            delta=[F((i*i+5*i+3*p)%13-6,p) for i in atoms]
            weighted=total=correction=F(0)
            for i in atoms:
                if i:correction+=(theta(i)-theta(i-1))*total
                total+=delta[i]
                weighted+=theta(i)*delta[i]
                assert weighted==theta(i)*total-correction
                tests+=1
    print("pasting endpoint identities",tests)


if __name__=="__main__":
    if not __debug__:raise RuntimeError("enable assertions")
    bracket()
    rank_intervals()
    pasting()
