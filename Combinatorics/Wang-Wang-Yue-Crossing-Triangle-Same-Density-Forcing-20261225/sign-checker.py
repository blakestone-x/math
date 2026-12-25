"""Exact coefficient certificate for repeated-triangle graphon, unequal-diagonal case.
Python 3 standard library only. All arithmetic uses fractions.Fraction.
"""
from fractions import Fraction as Q
from math import comb

def trim(a):
    a=list(map(Q,a))
    while len(a)>1 and a[-1]==0: a.pop()
    return a
def add(a,b):
    c=[Q(0)]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return trim(c)
def scale(a,q): return trim([Q(q)*v for v in a])
def sub(a,b): return add(a,scale(b,-1))
def mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j]+=u*v
    return trim(c)
def prod(*a):
    c=[Q(1)]
    for b in a: c=mul(c,b)
    return c
def power(a,k): return prod(*([a]*k))
def div_exact(a,b):
    a=trim(a); b=trim(b)
    q=[Q(0)]*max(1,len(a)-len(b)+1)
    while len(a)>=len(b) and a!=[0]:
        i=len(a)-len(b); v=a[-1]/b[-1]
        q[i]=v
        a=sub(a,[0]*i+scale(b,v))
    assert a==[Q(0)]
    return trim(q)

# normalized split diagonal a=1, unsplit diagonal t, two cross weights
t=[0,1]; N=[0,3,6]; P=prod([2,1],[-1,2,2]); H=add(N,P)
C=[Q(1,3)]*3; Hc=[0,Q(1,2),Q(1,2)]
B0=add(prod(power(N,2),C),prod(power(P,2),t))
B1=scale(prod(N,P),2)
U=sub(sub(prod(power(H,5),add(prod(N,Hc),prod(P,power(t,3)))),power(B0,3)),
      scale(prod(B0,power(B1,2),C),3))
V=scale(add(scale(prod(power(B0,2),B1),3),prod(power(B1,3),C)),-1)
R=div_exact(sub(power(U,2),prod(power(V,2),C)),power([1,-1],3))
assert len(U)-1==20 and len(R)-1==37

def shifted(p):
    n=len(p)-1
    return [sum(p[k]*comb(k,i) for k in range(i,n+1)) for i in range(n+1)]
def mobius(p,a):
    n=len(p)-1
    # (1+y)^n p((a+y)/(1+y))
    return [sum(p[k]*sum(Q(comb(k,j)*comb(n-k,i-j))*a**(k-j)
             for j in range(max(0,i-(n-k)),min(i,k)+1))
             for k in range(n+1)) for i in range(n+1)]

for name,p in [('U',U),('R',R)]:
    a=shifted(p)
    b=mobius(p,Q(9,25))
    assert all(v>0 for v in a) and all(v>0 for v in b)
    print(name,'degree',len(p)-1,'positive shift',len(a),'positive Mobius',len(b))
    print('shift minimum',min(a),'Mobius minimum',min(b))
# Hence U,R>0 on [9/25,infty), and sign(U+V sqrt(C))=sign(1-t)
# whenever V<0 and t!=1. The manuscript's domain t>(sqrt(3)-1)/2>9/25
# guarantees N,P,H,B0,B1,C>0 and V<0.
print('PASS')
