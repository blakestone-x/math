#!/usr/bin/env python3
"""Exact arithmetic diagnostics for Gaussian divisibility Pfaffian proof."""
import itertools
import random
import sympy as sp

def pf(M):
    n=M.rows
    if n==0: return sp.Integer(1)
    if n==2: return M[0,1]
    return sp.expand(sum((-1)**(j+1)*M[0,j]*pf(M.extract([k for k in range(1,n) if k!=j],[k for k in range(1,n) if k!=j])) for j in range(1,n)))

J=sp.Matrix([[0,1],[-1,0]])
s,t,b,c,p,q,rho,x,y=sp.symbols('s t b c p q rho x y', real=True)
G=sp.Matrix([[0,b,p,q],[-b,0,q,-p],[-p,-q,0,c],[-q,p,-c,0]])
assert sp.expand(pf(G)-b*c-p*p-q*q)==0
ratio=sp.expand(s*t*pf(sp.diag(J/s,J/t)+G))
assert sp.expand(ratio-(1+s*b)*(1+t*c)-(p*p+q*q)*s*t)==0
print("symbolic complex-column Pfaffian ratio: PASS")
Z=sp.diag(1,-1)
K=sp.BlockMatrix([[sp.zeros(2),Z],[-Z,sp.zeros(2)]]).as_explicit()
assert sp.expand(pf(sp.diag(x*J,y*J)+rho*K)-x*y-rho*rho)==0
print("symbolic degeneracy detour: PASS")
rng=random.Random(20270101)
checks=0
for n in (2,4,6):
    for _ in range(20):
        while True:
            a=sp.Matrix(n,n,[rng.randint(-3,3) for _ in range(n*n)])
            A=a-a.T
            if A.det()!=0: break
        R=sp.Matrix(n,4,[rng.randint(-3,3) for _ in range(n*4)])
        G=R.T*A.inv()*R
        S=A-R*sp.diag(s*J,t*J)*R.T
        assert sp.expand(pf(S)-pf(A)*(1+s*G[0,1]+t*G[2,3]+s*t*pf(G)))==0
        checks+=1
print(f"seeded exact rational rank-four update identities: {checks} PASS")
Omega=sp.diag(J,J)
X=sp.diag(1,-1,1,-1)
Y=2*sp.eye(4)
H=Y+sp.I*(X*Omega*X.T-Omega)
assert X.det()==1 and H.rank()==2 and H.eigenvals()=={0:2,4:2}
Apath=(1-2*t)*Omega+rho*K
assert sp.expand(pf(Apath)-((1-2*t)**2+rho**2))==0
Cplus=sp.eye(4)+sp.I*K
Cminus=sp.eye(4)-sp.I*K
assert Cplus.eigenvals()=={0:2,2:2}
assert Cminus.eigenvals()=={0:2,2:2}
assert Cplus+Cminus==2*sp.eye(4)
print("two-mode phase-conjugator and exact positive detour: PASS")
X1=sp.diag(-2,-3)
H1=5*sp.eye(2)+sp.I*(X1*J*X1.T-J)
assert H1.eigenvals()=={0:1,10:1}
assert X1.det()==6
print("one-mode positive determinant versus homogeneous logarithm fixture: PASS")
