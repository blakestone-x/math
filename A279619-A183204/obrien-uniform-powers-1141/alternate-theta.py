"""Finite independent theta coefficient and constant cross-check."""
from decimal import Decimal as D, getcontext
getcontext().prec=90
N=1000
r=[0]*(N+1)
for m in range(-45,46):
    for l in range(-45,46):
        j=m*m+m*l+2*l*l
        if j<=N:r[j]+=1
s=[1]+[0]*N
ch=[0,1,1,-1,1,-1,-1]
for d in range(1,N+1):
    for j in range(d,N+1,d):s[j]+=2*ch[d%7]
assert s==r
def atan_inv(d):
    x=D(1)/d;v=x;mv=0
    for k in range(150):
        mv+=v/(2*k+1);v*=-x*x
    return mv
pi=16*atan_inv(5)-4*atan_inv(239)
q=(-2*pi/D(7).sqrt()).exp()
Z=sum(v*q**i for i,v in enumerate(s))
C=D(27).sqrt()/(8*pi*pi.sqrt()*Z)
assert str(C).startswith('0.0955223052681267146513079107870296256727946666510071798669948234917659')
print('PASS exact lattice/divisor coefficient comparison to degree 1000')
print('Independent numerical theta constant matches all 70 certified digits')
