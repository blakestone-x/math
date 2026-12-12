
"""Exact independent-parameter one-outsider witness over Q(sqrt(-11))."""
from fractions import Fraction as F
from itertools import combinations
def p(x=0,y=0):return F(x),F(y)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[0],-x[1]
def sub(x,y):return add(x,neg(y))
def rot(x,y):return x[0]*y[0]-11*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def amp(c,x):return c*x[0],c*x[1]
def conj(x):return x[0],-x[1]
def norm(x):return x[0]**2+11*x[1]**2
def dist(x,y):return norm(sub(x,y))
O=p();I=p(1)
t=p(F(-5,6),F(1,6))
u=p(F(-7,15),F(4,15))
T=rot(t,t);V=rot(T,t)
A=[I,t,u,rot(t,u),rot(T,u),rot(V,u)]
assert all(norm(x)==1 for x in A)
assert len(set(A))==6
Ds=[dist(x,I) for x in [t,T,V,rot(conj(t),u),u,rot(t,u),rot(T,u),rot(V,u)]]
assert len(set(Ds))==8 and set(Ds)=={dist(x,y) for x,y in combinations(A,2)}
a0,a1,a2=A[2:5]
d0,d1,d2=[Ds[i] for i in [1,6,5]]
J,K=Ds[:2];H=K*J**2
q=J+d0-d1;r=K+d0-d2
P=2*K*q-K*r;R=2*J*r-K*q
w=add(a0,add(amp(P/H,sub(a1,a0)),amp(R/H,sub(a2,a0))))
assert norm(w) not in (0,1)
assert [dist(w,x) for x in A]==[Ds[j] for j in [5,6,1,6,5,3]]
assert 1 not in Ds
assert 2*t[0]==F(-5,3) and 2*u[0]==F(-14,15)
print('t,u, outsider in Q(sqrt(-11)):',t,u,w)
print('Eight squared distances:',sorted(Ds))
