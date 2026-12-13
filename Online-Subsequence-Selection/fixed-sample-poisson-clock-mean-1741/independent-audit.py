"""Independent exact point, budget-grid and coefficient diagnostics.
Python 3.10+, standard library. Run with assertions enabled.
"""
from bisect import bisect_right
from fractions import Fraction as F
from math import factorial, isqrt
if not __debug__: raise RuntimeError("assertions disabled")

# Trial integral, calculated by differentiating the upper-limit integral
# at v=1/z=0 rather than evaluating at an approximate endpoint.
# After factoring sqrt(2), second coefficient on the fixed interval:
# 4 int_0^(1/sqrt(2)) [-y^2/12 + sqrt(2)y/144]dy / sqrt(2).
fixed=4*(-F(1,144)+F(1,576))
# Endpoint correction divided by sqrt(2), h1=1/12, f0'(h0)=-sqrt(2).
end=4*(F(1,12)*F(1,12)-F(1,2)*F(1,12)**2)
assert fixed==-F(1,48) and end==F(1,72) and fixed+end==-F(1,144)
assert 4*(-F(5,6)*F(1,4)+F(1,6))==-F(1,6)
assert 4*(F(5,6)*F(1,4)-F(1,6))==F(1,6)
print("second coefficient / sqrt(2), fixed and endpoint",fixed,end)

def v1(j):
    # At t<=1 the Poisson controller accepts the full interval and
    # (t exp(t) v'(t))'=exp(t).
    return sum(F((-1)**(i+1),i*factorial(i)) for i in range(1,j+1))
assert F("0.79659959929")<v1(20)<v1(19)<F("0.79659959930")
print("v(1) scaled at 10^11:",int(10**11*v1(20)),int(10**11*v1(19)))

def val(N,p,upper,L=1024):
    # Round observable *costs* either up or down to multiples of 1/L.
    # The upper relaxation also accepts zero-cost offers at empty budget.
    # The resulting exact discrete-cost Bellman recursion is rounded
    # outwards in each time step, with bisect and independent prefix sums.
    assert 0<=p<=1
    D=10**15
    num,den=p.numerator,L*p.denominator
    rnd=den-1 if upper else 0
    V=[0]*(L+1)
    for _ in range(N):
        W=[0]*(L+1)
        sums=[0]
        for a in V:sums.append(sums[-1]+a)
        for i in range(L+1):
            # Residual j ranges i-cost for affordable rounded costs.
            first=max(0,i-(L-1)) if upper else 0
            stop=i+int(upper)
            floor=V[i]-D
            cut=bisect_right(V,floor,first,stop)
            inc=sums[stop]-sums[cut]-(stop-cut)*floor
            W[i]=V[i]+(num*inc+rnd)//den
            assert (not i or W[i]>=W[i-1]) and W[i]>=V[i]
        V=W
    return F(V[L],D)

def pair(N,p):
    return val(N,p,False),val(N,p,True)
def report(x):
    return (x[0]*10**6//1,-(-x[1]*10**6//1))
fixeds={1:(F(1),F(1)),2:(F(3,2),F(3,2))}
c=F(isqrt(3*10**30),10**15)
fixeds[3]=(c+F(1,6),c+F(1,6)+F(1,10**15))
for n in range(1,4):
    lo,hi=pair(n,F(1))
    assert lo<=fixeds[n][0]<=fixeds[n][1]<=hi
lo,hi=pair(3,F(1,2))
assert lo<=3*F(1,2)-F(3,2)*F(1,2)**2+F(1,3)*F(1,2)**3<=hi
print("exact fixed V3(1) scaled at 10^6:",report(fixeds[3]))
for n in (1,3,4,16,32):
    N=1024
    a=F(n,N)
    p=a-a*a/2+a**3/6-a**4/24
    # Thin first arrivals; independent tick budget p. Euler upper.
    v=(val(N,p,False),val(N,a,True))
    if n==1: assert v[0]<v1(20)<v1(19)<v[1]
    x=fixeds[n] if n in fixeds else pair(n,F(1))
    diff=(x[0]-v[1],x[1]-v[0])
    assert diff[0]>0
    print(n,report(x),report(v),report(diff))
print("PASS")
