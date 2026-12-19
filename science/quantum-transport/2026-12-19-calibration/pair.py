"""Exact arithmetic checks for the sharp-count pair and the equal-trace pair."""
from fractions import Fraction as F
from itertools import product
from math import prod, pi, sqrt

# Eight exact direct samples. Polynomials are in u=x^2, constant term first.
P=[F(45,32),F(-30,32),F(45,32)]
Q=[F(72704,405),F(-2816,135),F(32,45)]
R=[F(2912,9),F(-16804,27),F(0)]
N=[q/2000+int(j==0) for j,q in enumerate(Q)]
D=[p-r/2000 for p,r in zip(P,R)]

def val(coeffs,u):
    return sum(c*u**i for i,c in enumerate(coeffs))

def positive(v):
    return v[2]>0 and 4*v[0]*v[2]>v[1]**2

def through_pair():
    assert positive(N) and positive([a-b for a,b in zip(D,N)])
    assert positive([P[0]-1,*P[1:]])
    for i in range(1,5):
        u=i*i
        assert val(N,u)*val(P,u)==val(D,u)
    gap=N[0]/D[0]-1/P[0]
    assert gap>F(16,100)
    print('Eight powers match. Center difference',gap,'floor',N[2]/D[2])
    # Integral of reciprocal P by unit-variance identity or residue calculus.
    assert 16*F(3,1)>45

def mass(weights):
    # Fourier transform of W divided by pi is sum c_r exp(-r|w|).
    return sum(weights.values())

def vector(roots):
    # The distinct partial fractions have numerators c_r*r.
    out={}
    for r in roots:
        out[r]=F(9216,r*prod(s*s-r*r for s in roots if s!=r))
    assert sum(c*r for r,c in out.items())==0
    return out

def variance(w):
    return -sum(c*r*r for r,c in w.items())/mass(w)

def broadened_center(w,a,n=128):
    # a=pi*T, bounds by integrals for omitted positive series
    total=2*a*sum(c*sum(F(1,(r+(2*i+1)*a)**2) for i in range(n))
                  for r,c in w.items())
    low=total+sum(c/(r+(2*n+(1 if c>0 else -1))*a) for r,c in w.items())
    high=total+sum(c/(r+(2*n+(-1 if c>0 else 1))*a) for r,c in w.items())
    return low,high

def broad_pair():
    a,b=(3,5,7),(2,6,8)
    U,V=vector(a),vector(b)
    assert mass(U)==mass(V)==F(48,35)
    assert variance(U)==7 and variance(V)==6
    # Multiplication by cosh(w) shifts r to r +/- 1 on the positive half-line.
    shifted={}
    for r,sign in product(a,(-1,1)):
        j=r+sign
        shifted[j]=shifted.get(j,0)+U[r]/2
    assert {r:c for r,c in shifted.items() if c}==V
    assert variance(U)+F(1,3)==variance(V)+F(4,3)
    # Classical Archimedean 223/71 < pi < 22/7.
    assert (mass(U)*F(22,7))**2<3*variance(U)
    assert (mass(V)*F(223,71))**2>3*variance(V)
    centers=[F(9216,prod(roots)**2) for roots in (a,b)]
    assert centers==[F(1024,1225),F(1)]
    lb,_=broadened_center(U,F(11,5))
    _,ub=broadened_center(V,F(18,5))
    _,max_one=broadened_center(U,F(9,5))
    min_two,_=broadened_center(V,F(22,5))
    assert max_one<F(729,1000) and min_two>F(554,1000)
    assert lb>F(693,1000) and ub<F(621,1000)
    centering=(F(1,20)*F(22,7)/F(9,5))**2/2
    assert centering<F(4,1000)
    assert ub+centering+F(3,100)<F(657,1000)<lb-centering-F(3,100)
    print('Reheated center, worst-case lower and upper bounds',float(lb),float(ub))
    print('Identical broadened spectra. Center powers',*centers)
    for w in (U,V):
        print('Variance',variance(w),'shape gain',float(mass(w))*pi/sqrt(3*variance(w)))

if __name__=='__main__':
    through_pair()
    broad_pair()
