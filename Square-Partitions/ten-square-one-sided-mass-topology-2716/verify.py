#!/usr/bin/env python3
"""Exact arithmetic for the one-sided mass penalty and topology bounds."""
from fractions import Fraction as F
from math import comb, isqrt

def atan(x,n):
    return sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)),F(0))
PI_LO,PI_HI=F("3.141592653589"),F("3.141592653590")
assert (PI_LO < 16*atan(F(1,5),12)-4*atan(F(1,239),11)
        < 16*atan(F(1,5),11)-4*atan(F(1,239),12) < PI_HI)
R=10**12
def sqrt_bounds(x):
    k=isqrt(x.numerator*R**2//x.denominator)
    L,U=F(k,R),F(k+1,R)
    assert L*L<=x<U*U
    return L,U

t=F(3,5)
def asin_term(j):
    return F(comb(2*j,j),4**j*(2*j+1))*t**(2*j+1)
al=sum((asin_term(j) for j in range(10)),F(0))
au=al+asin_term(10)/(1-t*t)
assert F(".64350")<al<au<F(".64351")
bl=sqrt_bounds(PI_LO/4+al+t*F(4,5)+t*t)[0]*2
cl=sqrt_bounds(PI_LO/2+al+t*F(4,5))[0]*2
cu=sqrt_bounds(PI_HI/2+au+t*F(4,5))[1]*2
assert cl>F("3.282") and cu-bl<F(".271")
assert bl/(1+sqrt_bounds(F(2))[1])>cu-bl
assert 2*PI_LO>F("2.506")**2
assert sqrt_bounds(2*PI_HI)[1]-sqrt_bounds(PI_LO)[0]<F(".735")

from itertools import combinations_with_replacement

a,tau=F(".1"),F(".0018")
A,M=a+tau,a-tau
AX=F(".3191")
assert AX*AX>A
assert cu*AX<F("1.2") and sqrt_bounds(2*PI_HI)[1]*AX<1-A
single=F(".555")
assert PI_LO*M>single**2
l=list(map(F,"0 .555 1.110 1.665 2.220 2.974 3.759 4.545 5.463 6.492".split()))
for s in range(1,10):
    b0=F("2.506")*(s*a-tau)/AX-F(4)*F(".735")*AX
    b6=F("3.282")*(s*a-tau)/AX-F(4)*F(".271")*AX-F("2.4")
    assert l[s]<=max(s*single,b0,b6)
z=[l[s]-l[s-1] for s in range(1,10)]+[F("8.48")-l[-1]]
assert z==sorted(z) and z[-1]==F("1.988")
S=sum(v*v for v in z)
assert S==F("8.888346")
head=(z[-1]/M-single/A)/4
P=F("14.6")
assert P>head and (P-head)**2>F(2,M)*S/(16*M)
assert 2*PI_LO>16*P*P*tau
assert PI_LO>15*F("7.79")*P*tau
assert all(F(abs(3-n),min(9,n+1))>=F(1,5)
           for n in range(9) if n!=3)
assert F(9-3,9)>=F(1,5)  # all n>=9
print("unequal prefix envelope: total 8.48, max 1.988, square sum 8.888346")
print("cap-4.24 pressure <14.6; downward mass comparison radius .0018")
print("ordinary one-wall chamber floor >.0018 for N=10,11")

Clo=sqrt_bounds(2*PI_LO*a)[0]
Chi=sqrt_bounds(2*PI_HI*a)[1]
tl,th=sqrt_bounds(tau)
al,ah=sqrt_bounds(a)
Blo=Clo*tl/(ah+tl)
Bhi=Chi*th/(al+th)
Dlo,Dhi=Clo-Bhi,Chi-Blo
assert Dlo>0 and Blo>0

def rs(x): return sqrt_bounds(x)[0]
def lo_corner(s,g,b):
    rows=[]
    if not s:
        branches=[(v,F(0)) for v in sorted({F(0),g/9,a})]
    else:
        d0=5*b/3
        branches=[(v,v) for v in sorted({b,a})]
        branches += [(v,max(v,d0)) for v in sorted({F(0),g/9,a,d0})
                     if F(0)<=v<=a]
    for v,d in branches:
        for k in range(s+1):
            val=rs(PI_LO*max(v,g/9))-Dhi*(v+k*a)/a
            val+=2*(s-k)*rs(PI_LO*d)
            val+=sum((rs(PI_LO*(d+j*a))+rs(PI_LO*(d+(j+1)*a))
                      for j in range(k)),F(0))
            rows.append(val)
    return min(rows)

banned={(10,4,0),(11,3,0)}
for N,x,g,b in [(10,4,F(".01294"),F(".01547")),
                (11,3,F(".01749"),F(".02275"))]:
    patterns=[p for p in combinations_with_replacement(range(x+1),4)
              if sum(p)==x]
    vals=[10*Dlo+(N-2)*Blo+sum(lo_corner(s,g,b) for s in p)
          for p in patterns]
    lower=min(vals)
    m=(lower*100000).numerator//(lower*100000).denominator
    assert m>=846000 and lower>F("8.46")
    print(f"corner debit (N,x,q)=({N},{x},0): {len(patterns)} patterns, "
          f"floor {m//100000}.{m%100000:05d}")

# Published 2700 not-excluded rows; 2707 adds x=0 at N=12.
bounds={6:(2,5),7:(1,5),8:(0,4),9:(0,4),10:(0,4),11:(0,3),12:(0,0)}
record={}
for N,(xlo,xhi) in bounds.items():
    for positive_q in (0,1):
        rows=[]
        for x in range(xlo,xhi+1):
            for q in range(N+x-7):  # m=N+x+2-q >=10 iff q<=N+x-8
                if int(q>0)!=positive_q or (N,x,q) in banned: continue
                m=N+x+2-q; W=N+2*x+2-2*q; e=2*N+x+1-q
                rows.append((m,W,e))
        if rows:
            record[N,positive_q]=tuple(max(values) for values in zip(*rows))
        else:
            record[N,positive_q]=None
        print(f"topology N={N} q>0={positive_q}: {record[N,positive_q]}")
assert tuple(max(y) for y in zip(*(r for r in record.values() if r)))==(15,19,25)
print("scoped unconditional bounds: chambers <=15, wall tips <=19, interfaces <=25")
