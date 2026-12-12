from fractions import Fraction as F
from itertools import combinations,product
from pathlib import Path
class Q:
 def __init__(self,a=0,b=0):
  if isinstance(a,Q): self.a,self.b=a.a,a.b
  else:self.a,self.b=F(a),F(b)
 def __add__(x,y):
  y=Q(y);return Q(x.a+y.a,x.b+y.b)
 __radd__=__add__
 def __neg__(x):return Q(-x.a,-x.b)
 def __sub__(x,y):return x+-Q(y)
 def __rsub__(x,y):return Q(y)+-x
 def __mul__(x,y):
  y=Q(y);return Q(x.a*y.a+3*x.b*y.b,x.a*y.b+x.b*y.a)
 __rmul__=__mul__
 def __truediv__(x,y):
  y=Q(y);return x*Q(y.a,-y.b)*Q(1/(y.a*y.a-3*y.b*y.b))
 def __eq__(x,y):
  y=Q(y);return (x.a,x.b)==(y.a,y.b)
 def __hash__(x):return hash((x.a,x.b))
 def __repr__(x):return f'({x.a},{x.b})'
r=Q(F(8,13),F(2,13))
D=[Q(),4-F(9,2)*r,1-r,2*(1-r),3-3*r,r/2,2-F(3,2)*r,r,Q(1)]
w=tuple(map(int,Path('residual.in').read_text().splitlines()[4].split()))
R=dict(zip(combinations(range(10),2),w))
def rank(a,b):return R[tuple(sorted((a,b)))] if a!=b else 0
def d(a,b):return D[rank(a,b)]
a,b,c=0,1,2
A,B=d(a,b),d(a,c)
C=(A+B-d(b,c))/2
det=A*B-C*C
assert det!=Q()
def coord(u,v,w):
 l=(A+u-v)/2;m=(B+u-w)/2
 return ((l*B-m*C)/det,(m*A-l*C)/det)
def norm(p):
 l,m=p
 return A*l*l+2*C*l*m+B*m*m
def sub(p,q):return tuple(x-y for x,y in zip(p,q))
Z=[coord(d(t,a),d(t,b),d(t,c)) for t in range(10)]
assert all(norm(sub(Z[x],Z[y]))==d(x,y) for x,y in combinations(range(10),2))
rc=[0,0,0,0]
survive=[]
for i,j,k in product(range(1,9),repeat=3):
 u,v,w=D[i],D[j],D[k];X=coord(u,v,w)
 if norm(X)!=u:rc[0]+=1;continue
 if X in Z:rc[1]+=1;continue
 if any(norm(sub(X,t)) not in D[1:] for t in Z):rc[2]+=1;continue
 rc[3]+=1;survive.append(((i,j,k),X))
print('positive rank triples',rc,'surviving novel sites',survive)
assert rc==[466,7,38,1] and survive==[((5,5,5),(Q(-3,-2),Q(2,1)))]
