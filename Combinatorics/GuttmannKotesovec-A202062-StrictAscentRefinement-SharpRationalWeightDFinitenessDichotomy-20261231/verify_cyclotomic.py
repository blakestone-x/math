#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import product
from math import gcd, prod

def trim(p):
    p=list(map(F,p))
    while len(p)>1 and p[-1]==0:p.pop()
    return p or [F(0)]
def add(p,q):
    r=[F(0)]*max(len(p),len(q))
    for i,a in enumerate(p):r[i]+=a
    for i,a in enumerate(q):r[i]+=a
    return trim(r)
def sub(p,q):return add(p,[-a for a in q])
def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return trim(r)
def powp(p,n):
    r=[F(1)]
    for _ in range(n):r=mul(r,p)
    return r
def divrem(p,q):
    p=trim(p);q=trim(q);ans=[F(0)]*max(1,len(p)-len(q)+1)
    while p!=[0] and len(p)>=len(q):
        j=len(p)-len(q); a=p[-1]/q[-1];ans[j]=a
        p=sub(p,[0]*j+[a*b for b in q])
    return trim(ans),trim(p)
# All prime factors of a number with phi <= 10 are at most 11;
# the exponent bounds follow from each p^(e-1)(p-1)<=10.
valid=[]
for exps in product(range(5),range(3),range(2),range(2),range(2)):
    ps=(2,3,5,7,11);n=prod(p**e for p,e in zip(ps,exps));phi=prod(p**(e-1)*(p-1) if e else 1 for p,e in zip(ps,exps))
    if phi<=10:valid.append(n)
assert sorted(valid)==[1,2,3,4,5,6,7,8,9,10,11,12,14,15,16,18,20,22,24,30]
possible={n:[r for r in range(1,n) if 4*r>n and 3*r<n and gcd(r,n)==1] for n in valid}
possible={n:r for n,r in possible.items() if r}
assert possible=={7:[2],10:[3],11:[3],15:[4],16:[5],18:[5],22:[7],24:[7]}
phi_poly={}
for n in range(1,max(possible)+1):
    p=[-1]+[0]*(n-1)+[1]
    for d in range(1,n):
        if n%d==0:
            p,r=divrem(p,phi_poly[d]); assert r==[0]
    phi_poly[n]=p
# coefficients ascending in C. Exact rational reduced remainders.
rows={
    7:([-1,6,-5,1],[1]),
    10:([5,-5,1],[F(-2,5),F(2,5)]),
    11:([-1,15,-35,28,-9,1],[17,-57,62,-24,3]),
    15:([1,-24,26,-9,1],[54,-17,-3,1]),
    16:([2,-16,20,-8,1],[3,F(-9,2),2,F(-1,4)]),
    18:([-3,9,-6,1],[-2,F(14,3),-1]),
    22:([-11,55,-77,44,-11,1],[-15,69,-76,F(304,11),F(-35,11)]),
    24:([1,-16,20,-8,1],[21,-25,9,-1]),
}
assert set(rows)==set(possible)
N=mul(powp([-1,1],3),[-1,3,-1]);D=mul([0,0,1],powp([2,-1],3))
for n,(f,l) in rows.items():
    deg=len(f)-1
    # Z^deg f(2+Z+Z^-1) = sum_i f_i Z^(deg-i)(1+2Z+Z²)^i
    lhs=[0]
    for i,coef in enumerate(f):lhs=add(lhs,[0]*(deg-i)+[coef*v for v in powp([1,2,1],i)])
    assert lhs==phi_poly[n],(n,lhs,phi_poly[n])
    assert len(l)<=deg
    assert divrem(sub(N,mul(D,l)),f)[1]==[0],(n,f,l)
    assert (len(trim(l))==1)==(n==7)
    print('N=',n,' primitive angle numerator=',possible[n][0],' degree=',deg,' reduced lambda=',list(map(str,l)))
assert rows[7][1]==[1]
print('All exact cyclotomic polynomials and remainder identities pass.')
