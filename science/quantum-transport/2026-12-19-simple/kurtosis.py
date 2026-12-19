"""Exact polynomial step in the logistic kurtosis bound."""
from itertools import zip_longest
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

def add(p,q,k=1):
    return [a+k*b for a,b in zip_longest(p,q,fillvalue=0)]

def mul(p,q):
    vals=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            vals[i+j]+=a*b
    return vals

def power(p,n):
    v=[1]
    for _ in range(n):
        v=mul(v,p)
    return v

# H_lower=P/Q, coefficients in ascending powers of r.
m=6
z=[2*m+1,1]
P=add(add(add([-8],power(z,2),10),power(z,3),15),power(z,4),15)
Q=mul([15],power(z,5))
for j in range(m):
    b=power([2*j+1,1],2)
    P=add(mul(P,b),Q,2)
    Q=mul(Q,b)
assert min(P)>0 and min(Q)>0
R=add(Q,[0]+P,-1)
assert min(R)>=0 and R[0]>0
# G=25000 P (Q-3r^2R) - 3*99501 r R^2.
G=add(mul([25000],mul(P,add(Q,[0,0]+R,-3))),[0]+mul(R,R),-3*99501)
while G[-1]==0:
    G.pop()
n=len(G)-1
# G(c+t) and (1+t)^n G(c/(1+t)), multiplied by 10000^n.
a,b=16541,10000
right=[sum(G[j]*comb(j,i)*a**(j-i)*b**(n-j+i) for j in range(i,n+1))
       for i in range(n+1)]
left=[sum(G[j]*comb(n-j,i)*a**j*b**(n-j) for j in range(n-i+1))
      for i in range(n+1)]
assert min(left)>0 and min(right)>0
print("Degree",n,"positive coefficients",len(left),"+",len(right))
print("Verified u0 u4 / u2^2 > 99501/25000 = 3.98004")
