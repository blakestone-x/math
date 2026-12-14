#!/usr/bin/env python3
"""Rational guards, concentration and the single-budget component sums."""
from fractions import Fraction as F
from math import isqrt, comb
from itertools import combinations_with_replacement as cw

Q=10**14
D=10**6
PI=F(314159265,10**8)
PIM=F(3141592654,10**9)
A=F(1,9)
P=F(29,4)
E=F(33,10000)
TAU=F(32,10000)
GAMMA=F(315,100000)
Z=F(67,1000)
B=F(573,10000)
T=F(3901,1000)
TABLE={2:(590800,0),3:(1121000,910000),4:(1560000,1410000),
       5:(2000000,1860000),6:(2460000,2300000),7:(2930000,2730000),8:(3464000,3270000)}

def lo(x):
    x=F(x)
    return F(isqrt((x.numerator*Q*Q)//x.denominator),Q)
def hi(x):return lo(x)+F(1,Q)
def root_sum(z):
    return lo(min(z,B))+lo(max(z-B,0))
def guards():
    def at(q):
        return sum(F((-1)**i,(2*i+1)*q**(2*i+1))for i in range(14))
    h=16*at(5)-4*at(239)
    assert PI<h-F(20,5**29)<h+F(20,5**29)<PIM
    assert 0<GAMMA<TAU<E<A
    t=F(59,100)
    r=sum(F(comb(2*j,j),4**j*(2*j+1))*t**(2*j+1)for j in range(32))
    flo=r+t*lo(1-t*t)
    fhi=r+t**65/(1-t*t)+t*hi(1-t*t)
    wl=2*lo(PI/2+flo);wh=2*hi(PIM/2+fhi)
    cl=2*lo(PI/4+flo+t*t);ch=2*hi(PIM/4+fhi+t*t)
    w=F(327305,10**5);gap=F(27912,10**5)
    assert 2*t*t<1 and 0<cl<ch<wl<wh<2*lo(PI)
    assert wl>w and wh-cl<gap<(1-hi(2)*t)*lo(PI)
    assert 1+t>wh*hi(A+E) and lo(2)*(1-A-E)>1
    p=F(1,3);Xi=F(219,1000)
    assert 1/(p+lo(A-E))<F(153,100)
    for e in (0,E):
        rhs=(w*(3-F(153,100)*e+(1-9*e)*Xi)-4*gap*(p+F(3,2)*e)-4*t)/2+P*e
        assert rhs>T
        print('concentration exclusion at e',e,'floor 1e-9',rhs*10**9//1)
    s=F(65,1000);H=A/2
    assert H<s<2*A/3
    def excess(y):return lo(A-y)+lo(y)-p
    assert excess(H)+excess(s-H)>Xi
    assert 2*lo(A-s)+lo(2*s-A)-p>Xi
    assert s*(1+9*E)<Z and (A+E)/2<B<Z<2*B
    p=lo(PI*A);q=lo(PI*(A-E-Z))
    assert 6*p+q>T and 2*q>hi(PIM*A)
    assert p>F(590800,D)
    assert 1<P*lo(A-E-Z)
    assert hi(PIM/(A-E-Z))<F(44,5)<2*P
    assert lo(PI)/9>6*hi(F(1,1000))
    assert lo(2*PI)/6>P*hi(TAU)
    assert E+TAU<F(4,100)
    assert F(3883298,D)+(P-F(8,5))*GAMMA>T
    print('many-component lower floor 1e-9',(6*p+q)*10**9//1)

def components():
    def cost(m,z):
        if m==2:return lo(PI*(A-z))
        a,b=TABLE[m]
        return (a+(b-a)*z/Z)/D
    for m in range(3,6):
        for h in range(m-2,min(3,m-1)+1):
            for z in (F(0),Z):
                assert (m+h-2)*lo(PI*A)/2+lo(PI*(A-z))>cost(m,z)
    for t in range(2,6):
        rows=[r for r in cw(range(2,9),t)if sum(r)==8+t]
        for z in (F(0),B,Z):
            candidates=[]
            for r in rows:
                for m in set(r):
                    nominal=sum(F(TABLE[k][0],D)for k in r)-F(TABLE[m][0],D)
                    value=nominal+cost(m,z)+lo(PI)*root_sum(z)/9
                    if m!=2:value-=(F(44,5)-P)*E
                    candidates.append((value,r,m))
            v,r,m=min(candidates)
            print('components',t,len(rows),'z',z,'floor 1e-9',v*10**9//1,'at',r,m)
            assert v>T

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    guards();components()
