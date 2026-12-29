"""Exact rational checks of the likelihood-deficit integration sign and factor M.
Use spherical dimension three, where t=M(1-s)/2, and polynomial monotone tilts.
These algebraic tests are not numerical evidence for the Gaussian asymptotic theorem.
"""
from fractions import Fraction as F
from math import comb

def add(a,b):
    return [ (a[i] if i<len(a) else F(0))+(b[i] if i<len(b) else F(0)) for i in range(max(len(a),len(b))) ]
def scale(a,c): return [c*x for x in a]
def mul(a,b):
    x=[F(0)]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b): x[i+j]+=v*w
    return x
def derivative(a): return [i*a[i] for i in range(1,len(a))] or [F(0)]
def integ(a,x,y):
    return sum(v*(F(y)**(i+1)-F(x)**(i+1))/F(i+1) for i,v in enumerate(a))
def power(a,k):
    v=[F(1)]
    for j in range(k): v=mul(v,a)
    return v
checks=0
for M in range(2,22):
    # On dimension three t=M(1-s)/2. h(t)=g(1-2t/M)/M here chosen polynomial.
    for k in range(1,10):
        h=scale(power([F(2),-F(1,M)],k),F(1,M))
        dh=derivative(h)
        profiles=([F(0),F(1,M)],add([F(1)],scale(power([F(1),-F(1,M)],M),F(-1))))
        for A in profiles:
            # Expected ideal and actual monotone tilt, integrated in t by density dA/dt.
            ideal=integ(h,F(0),F(1))
            actual=integ(mul(h,derivative(A)),F(0),F(M))
            deficit1=add([F(0),F(1)],scale(A,F(-1)))
            deficit2=add([F(1)],scale(A,F(-1)))
            rhs=-integ(mul(deficit1,dh),F(0),F(1))-integ(mul(deficit2,dh),F(1),F(M))
            assert ideal-actual==rhs and rhs>=0,(M,k)
            checks+=1
print('Exact polynomial likelihood-deficit identities:',checks)
