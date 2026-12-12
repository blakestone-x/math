from itertools import combinations,product
from fractions import Fraction as Q
from math import gcd,lcm
from collections import Counter

def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def prim(a):
 d=gcd(*a)*(-1 if next((t for t in a if t),0)<0 else 1)
 return tuple(t//d for t in a) if d else a
def orient(a):return a if next((t for t in a if t),0)>=0 else tuple(-t for t in a)
def feasible(v,w):
 lower=None;upper=None
 for alpha,beta in [(w[0],v[0]-1),(w[1]-w[0],v[1]-v[0])]:
  if not alpha:
   if beta<=0:return False
  elif alpha>0:
   x=-beta/alpha;lower=x if lower is None else max(x,lower)
  else:
   x=-beta/alpha;upper=x if upper is None else min(x,upper)
 return lower is None or upper is None or lower<upper

def aff(L):
 A,B,C=L
 # substitute (offset0,offset1)+w*(dir0,dir1)
 if A:return (Q(-C,A),Q(0)),(Q(-B,A),Q(1))
 return (Q(0),Q(-C,B)),(Q(1),Q(0))

solutions=set(); profiles=set(); minima={}
def point(sites,B,C):
 T=sorted({dot(f,(B,C,1)) for f in sites})
 if len(T)!=7 or T[0]!=0 or T[1]!=1:return
 dif={b-a for a,b in combinations(T,2)}
 if len(dif)>8:return
 d=lcm(*(t.denominator for t in T))
 A=tuple(int(t*d) for t in T)
 B=tuple(A[-1]-t for t in A[::-1])
 solutions.add((len(dif),min(A,B)))

for p in range(1,7):
 for r in range(7-p):
  s=6-p-r
  if not r and s:continue # canonical one nonzero chain if only one
  T=[(0,0,j)for j in range(p+1)]+[(1,0,j)for j in range(r)]+[(0,1,j)for j in range(s)]
  assert len(T)==7
  D={orient(sub(a,b))for a,b in combinations(T,2)}
  if len(D)<=8:profiles.add((p,r,s,'global'))
  L={prim(x)for f,g in combinations(D|{(0,0,0)},2)for x in (add(f,g),sub(f,g))if x[:2]!=(0,0)}
  if r and not s:
   for A,B,C in sorted(L):
    assert A and not B
    if Q(-C,A)>1:point(T,Q(-C,A),Q(0))
  if s:
   for q in sorted(L):
    v,w=aff(q)
    restricted={orient((dot(f[:2],w),dot(f,(*v,1))))for f in D}-{(0,0)}
    F=[(dot(f[:2],w),dot(f,(*v,1)))for f in T]
    if len(restricted)<=8 and len(set(F))==7 and feasible(v,w):
     start=F[p+1],F[p+r+1]
     if all((a,b-1) not in F for a,b in start):profiles.add((p,r,s,q,len(restricted)))
   for (A,B,C),(D0,E,F) in combinations(L,2):
    det=A*E-B*D0
    if not det:continue
    x,y=Q(B*F-C*E,det),Q(C*D0-A*F,det)
    if 1<x<y:point(T,x,y)
  if not r and not s:point(T,Q(0),Q(0))
print('line/bulk profiles',sorted(profiles,key=str))
print('point profiles',len(solutions),Counter(k for k,_ in solutions))
for k,S in sorted(solutions):print(k,S)
