#!/usr/bin/env python3
"""Exact rational grid and continuum-extension check. No floating point."""
from fractions import Fraction as F
from pathlib import Path
if not __debug__: raise RuntimeError("Run the verifier without optimization")

# All units are declared; no externally supplied size or coefficient is trusted.
m,k0,S = 40,5,1000000
a,g,K = F(2903,5000),F(3,4),F(10001,5000)
assert 4*g*g*F(333,106)*a > K*K and 64*a > 9*K*K
assert (2-g)**2 > F(13,9)
t = F(69,20)
assert t*a >= K and (t/2)**2 + 1 <= 4

# Cylinder scalar guards. Only 333/106 < pi < 355/113 is needed.
lo,hi = F(333,106),F(355,113)
s,u = F(1732,1000),F(17321,10000)
assert s*s<3<u*u
assert a*s>1 and 9*a*(hi/6+u/4)<5
assert 3*F(291,500)*(lo/6+s/4)+F(4,3)>3+F(1,10000)
assert 2*lo*a>F(19,10)**2 and 4*a+3*F(19,10)>8+F(1,5000)
assert 4*a>F(19,10) and 2*lo*3*a>(4*a)**2
assert g*5*a>K and g*g*2*lo*4*a>K*K
assert 2*lo*a*(2+F(14,10))**2>(6+F(1,5000))**2
print("Cylinder and rectangle guards passed.")
d={}
r={}
rows=Path(__file__).with_name('profiles.txt').read_text(encoding='ascii').splitlines()
R=list(map(int,rows.pop(0).split()))
assert m%2==0 and len(R)==m//2+1
R+=R[-2::-1]
assert len(R)==m+1 and min(R)>=0 and max(R)<=2*S
mass=2*sum(R)-R[0]-R[-1]
assert mass>=2*m*S
print("External weight integral:", F(mass,2*m*S))
assert len(rows)==m+1-k0
for i,line in enumerate(rows,k0):
    k,r[i],*d[i]=map(int,line.split())
    assert k==i and len(d[i])==i+1 and 0<=r[i]<=S*t and all(0<=u<=S for u in d[i])

Z=m*S
end=Z*Z*4
flux=[]
C=[]
D=[]
E=[]
H=[]
for k in range(m+1):
    local=[(k*r[i],m*d[i][k]) for i in range(max(k,k0),m+1)]
    far=[((m-k)*r[j],m*d[j][m-k]) for j in range(max(k0,m-k),m+1)]
    Qflux=t*(F(k,m)-F(1,2))*Z
    flux.append(end-Qflux*Qflux-(m*R[k])**2)
    for p,v in local:
        C.append(end-p*p-(v+m*R[k])**2)
        D.append(end-(p-Qflux)**2-v*v)
        # A face using the reflected wall has normal -nu_x and
        # Qflux(1-x)=-Qflux(x). Check its algebra as well.
        Qfar=t*(F(m-k,m)-F(1,2))*Z
        assert Qfar==-Qflux
        assert end-((-p)-Qfar)**2-v*v == D[-1]
        for q,w in local:
            H.append(end-(p-q)**2-(v+w)**2)
        for q,w in far:
            E.append(end-(p+q)**2-(v+w)**2)
assert min(flux)>=0 and min(C)>=0 and min(D)>=0 and min(E)>=0 and min(H)>=0
print("Single profile nodes:",len(C),"ordered same-wall and opposite-wall pairs:",len(H),len(E))
print("Squared-norm slacks in units of (mS)^-2:",min(C),min(D),min(H),min(E),min(flux))

Q={}
for i in range(k0,m+1):
    Q[i]=a*r[i]/S + F(2*sum(d[i])-d[i][0]-d[i][i],m*S)
margin=a*r[k0]/S-K
assert margin>=0 and min(Q.values())>=K
print("Small-width margin:",margin,"minimum grid margin:",min(Q.values())-K)

# Bernstein coefficients of (i+t)(Q(b)-K), b=(i+t)/m.
interior=[]
for i in range(k0,m):
    for j in (0,1):
        change=(2*i+j)*d[i][i]-(i+1)*d[i+1][i]-(i+1+j)*d[i+1][i+1]
        val=(2-j)*i*(Q[i]-K)+(1+j)*(i+1)*(Q[i+1]-K)+F(change,m*S)
        interior.append(val/3)
assert min(interior)>=0
print("Interior Bernstein coefficients:",len(interior),"minimum:",min(interior))
print("All checks passed.")
