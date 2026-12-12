from itertools import combinations
from sympy import QQ,Poly,Symbol
s=Symbol('q');p=Poly(s*s+2*s-1,s,domain=QQ)
assert p.count_roots()==2
K=QQ.algebraic_field((p,s));q=K.unit;one=K.one;zero=K.zero
D=q*q-q+one
b=2*D-3;c=D-3*q;cm=b-c
C=[D,2*D,D,cm,b,c];E=[-2*D,zero,2*D,2*(q-D+one),2*(2*q-one),2*(q*q-one)]
A=[(x/D,3*y/(4*D)) for x,y in zip(C,E)] # (X,Y) coordinates
W=[((-9*q-3)/7,(3*q+15)/14),
   ((-3*q+6)/7,(15*q+12)/14),
   ((-9*q+4)/7,(3*q-6)/14),
   (zero,zero)]
def norm(v):return v[0]*v[0]/4+v[1]*v[1]/3
def sd(v,w):return norm((v[0]-w[0],v[1]-w[1]))
O=[one,3*one,3*(q-one)**2/D,(q-2)**2/D,3*one/D,(q+one)**2/D,3*q*q/D]
N=(4-9*q)/7
assert all(norm(v)==one for v in A)
assert norm(W[0])==norm(W[1])==O[6] and norm(W[2])==N and norm(W[3])==zero
assert all(norm(x)!=one for x in W)
assert len(set(A+W))==10
assert {sd(v,w) for v,w in combinations(A,2)}==set(O)
assert {sd(v,w) for v,w in combinations(A+W,2)}==set(O)|{N}
assert len(set(O+[N]))==8 and zero not in O+[N]
print('four outsiders at both q=-1±sqrt(2) with one shared new squared color')
