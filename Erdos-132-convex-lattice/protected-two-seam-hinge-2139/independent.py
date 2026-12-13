"""Standalone checks of the two hinge radial signs. No author diagnostics used."""
from fractions import Fraction as F
from math import isqrt
G=10**112
def sq(a):
    i=isqrt(G*G*a.numerator//a.denominator)
    return F(i,G), F(i+1,G)
def m2(D,z):
    # m^2=D^2+1−z/2−2 sqrt((D^2−z/4)(1−z/4))
    l,h=sq((D*D-z/4)*(1-z/4))
    return D*D+1-z/2-2*h, D*D+1-z/2-2*l
def run(D):
    L=D-1;p=D*D-1
    # unit diagonal; strict inequalities tested including small p
    z=D*L
    a,b=m2(D,z)
    assert L*L<a<=b<F(4,3)*L*L
    assert (p-L*b)/D>p-2*a
    c=1-z/(2*D*D)
    # direct cosine law on P−X(beta)
    assert 1+L*L-2*L*c>1-p+2*b
    assert 1+b-2*sq(a*(1-z/(4*D*D)))[0]<1-p+2*a
    # d diagonal, z=x^2 determined by (D−z/D)^2=1−p+2m^2.
    def side(z):
        a,b=m2(D,z)
        t=(D-z/D)**2-1+p
        if t>2*b:return 1
        if t<2*a:return -1
        return 0
    u,v=F(0),2*p
    assert side(u)>0>side(v)
    for i in range(100 if L<F(1,10000) else 70):
        z=(u+v)/2
        s=side(z)
        assert s
        if s>0:u=z
        else:v=z
    a=m2(D,u)[0];b=m2(D,v)[1]
    assert (p-L*b)/D>p-2*a
    # sign change for t in (beta/2,beta): x sin beta = z/D cos(beta/2)
    # and x sin(3 beta/2)=z/(2D) (3−z/D^2)
    assert 1+u-2*v/D*sq(1-u/(4*D*D))[1]>1-p+2*b
    assert 1+v-u/D*(3-v/D**2)<1-p+2*a
samples=[1+F(i,10000) for i in range(1,450)]
samples.extend(1+F(1,10**j) for j in range(5,25))
for D in samples:run(D)
print('distinct parameter tests',len(samples))
print('PV=1 strict paired signs, PV=d interval bisections, both endpoint brackets: PASS')
