"""Exact selector/reversal counts, Laurent closure coefficients and scale guards."""
from fractions import Fraction as F
from itertools import combinations
from math import factorial

full=set(range(1,6))
fours=[]
for r in combinations(range(1,6),4):
    if any(set(range(j,j+4))<=set(r) for j in (1,2)):continue
    j=next(iter(full-set(r)))
    if j<=6-j:fours.append(r)
assert sorted(fours)==[(1,2,4,5),(1,3,4,5)]
triples=[r for r in combinations(range(1,6),3)
         if r<=tuple(sorted(6-j for j in r))]
assert triples==[(1,2,3),(1,2,4),(1,2,5),(1,3,4),(1,3,5),(2,3,4)]
assert [max(full-set(r)) for r in triples]==[5,5,4,5,4,5]
print("four-selector and three-selector original reversal rosters: pass")

def m(a,b):return {(a,b):1}
def add(A,B):
    C=A.copy()
    for n,c in B.items():C[n]=C.get(n,0)+c
    return {n:c for n,c in C.items() if c}
def scale(k,A):return {n:k*c for n,c in A.items() if k*c}
def sub(A,B):return add(A,scale(-1,B))
def mul(A,B):
    C={}
    for (a,b),k in A.items():
        for (c,d),l in B.items():
            n=(a+c,b+d);C[n]=C.get(n,0)+k*l
    return {n:c for n,c in C.items() if c}
def conj(A):return {(-a,-b):c for (a,b),c in A.items()}
def Cos(a,b):return add(m(a,b),m(-a,-b))
def Sin(a,b):return sub(m(a,b),m(-a,-b))

for sel in ((1,2,5),(1,3,5)):
    bpos,cpos=sorted(full-set(sel))
    P,Q=m(0,0),{}
    a,b=0,0
    for j in range(1,6):
        a+=2*(j in sel);b+=2*(j==bpos)
        term=scale((-1)**j,m(a,b))
        if j<5:
            if j<cpos:P=add(P,term)
            else:Q=add(Q,term)
    assert (a,b)==(6,2) and cpos==4
    P=mul(P,m(-3,-1));Q=mul(Q,m(-3,-1))
    Ap=add(P,Q);Bp=sub(Q,P)
    assert add(Bp,conj(Bp))==mul(sub(scale(3,m(0,0)),Cos(2,0)),Cos(1,1))
    got=sub(Ap,conj(Ap))
    expected=(scale(-1,mul(sub(Cos(2,0),m(0,0)),Sin(1,1)))
              if sel==(1,2,5) else sub(mul(Sin(0,1),Cos(1,0)),Sin(3,1)))
    assert got==expected
print("both fourth-position Laurent sign contractions: pass")

assert F("1.732")**2<3
assert F("1.732")/(26*F("1.194"))>F(1,20)
assert F("1.732")/32>F(1,20)
assert 1+F("1.732")/13+F(1,169)>F(16,15)**2
assert F(".219")**2+F("1.732")*F(".219")>F("1.194")**2-1
assert F("4.898")**2<24
assert F("4.898")*F(".4058")+2*F(".578")>F(22,7)
def cos6(x):return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
assert cos6(F(".4058"))>(F("1.194")+1)/(2*F("1.194"))
assert cos6(F(".578"))>1/F("1.194")
print("both true denominator guards and original scale inequalities: pass")
