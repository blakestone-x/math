#!/usr/bin/env python3
import sympy as S
z,s,t,k=S.symbols('z s t k')
D=S.Matrix([[s,-s,0],[-s,s+t,-t],[0,-t,t+k]])
A=D-D*S.ones(3,1)*S.Matrix([[1,0,0]])
chi=S.factor(A.charpoly(z).as_expr())
assert S.expand(chi-z*(z**2-(2*s+2*t+k)*z+(3*s*t+(2*s+t)*k)))==0
disc=S.expand((2*s+2*t+k)**2-4*(3*s*t+(2*s+t)*k))
assert S.expand(disc-((k-2*s)**2+4*t*(t-s)))==0
A0=A.subs({s:2,t:1,k:4})
assert S.factor(A0.charpoly(z).as_expr())==z*(z**2-10*z+26)
assert sorted(S.solve(A0.charpoly(z).as_expr(),z),key=str)==sorted([0,5+S.I,5-S.I],key=str)
# General oriented-cycle limit, exact finite characteristic polynomial and weighted
# symmetric conjugation for each rational R with geometric chamber masses.
for N in range(3,13):
    for R in (S.Integer(2),S.Integer(10),S.Integer(100)):
        Dn=S.eye(N)
        for i in range(N-1):
            Dn[i+1,i+1]+=1/R
            Dn[i,i+1]=-1
            Dn[i+1,i]=-1/R
        e1=S.zeros(1,N);e1[0,0]=1
        An=Dn-Dn*S.ones(N,1)*e1
        assert An*S.ones(N,1)==S.zeros(N,1)
        # Square-root mass factors may be algebraic; prove the claimed matrices.
        Mhalf=S.diag(*[R**(S.Rational(i,2)) for i in range(N)])
        H=Mhalf*Dn*Mhalf.inv()
        assert S.simplify(H-H.T)==S.zeros(N)
        assert S.simplify(H[0,1]+1/S.sqrt(R))==0
    P=S.zeros(N)
    for i in range(N-1):P[i,i+1]=1
    P[-1,0]=1
    assert S.expand((S.eye(N)-P).charpoly(z).as_expr()-((z-1)**N-(-1)**N))==0
print("PASS exact three-node determinant/discriminant/spectrum; 30 weighted killed/reset networks and 10 cycle characteristic polynomials.")
