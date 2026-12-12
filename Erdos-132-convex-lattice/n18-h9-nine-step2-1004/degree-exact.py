"""Exact saturation of9 equally spaced60-degree unit-circle anchors."""
from itertools import product
N=16

def red(p):
 p=list(p)+[0]*max(0,N-len(p))
 for k in range(len(p)-1,15,-1):
  v=p[k];p[k-8]+=v;p[k-16]-=v
 return tuple(p[:16])
def z(k):
 p=[0]*48;p[k%48]=1;return red(p)
def add(*args):return tuple(sum(a[i]for a in args)for i in range(N))
def scale(a,c):return tuple(c*x for x in a)
def mul(a,b):
 p=[0]*31
 for i,u in enumerate(a):
  if u:
   for j,v in enumerate(b):
    if v:p[i+j]+=u*v
 return red(p)
ONE=(1,)+(0,)*15;ZERO=(0,)*16
pal=[add(scale(ONE,2),scale(z(k),-1),scale(z(-k),-1))for k in range(1,9)]
root3=add(z(4),z(-4));assert mul(root3,root3)==scale(ONE,3)
C=[add(z(k),z(-k))for k in range(-4,5)]
S=[scale(mul(z(12),add(z(k),scale(z(-k),-1))),-1)for k in range(-4,5)]
P4={scale(v,4)for v in pal};candidates=[];hits=[]
for a,b,c in product(range(8),repeat=3):
 u,v,w=pal[a],pal[b],pal[c]
 X=mul(add(u,w,scale(v,-2)),add(scale(ONE,2),root3));Y=add(u,scale(w,-1))
 norm=add(mul(X,X),mul(Y,Y),scale(ONE,4))
 if add(norm,scale(X,-4))!=scale(v,4):continue
 candidates.append((a+1,b+1,c+1))
 if all(add(norm,scale(mul(X,co),-2),scale(mul(Y,si),-2))in P4 for co,si in zip(C,S)):
  hits.append((a+1,b+1,c+1,X,Y))
print('512 three-anchor assignments;',len(candidates),'exact plane candidates;',len(hits),'full9-anchor survivors')
assert len(hits)==1 and hits[0][:3]==(8,8,8) and hits[0][3:]==(ZERO,ZERO)
print('PASS: only the circle center has all9 positive distances in the eight-chord palette.')
