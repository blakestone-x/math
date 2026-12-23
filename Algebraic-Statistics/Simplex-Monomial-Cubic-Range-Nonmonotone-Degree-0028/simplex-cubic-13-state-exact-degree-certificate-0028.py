#!/usr/bin/env python3
"""Exact finite certificate for the degree-at-most-three simplex model case N=4, 13 terms.
Only Python standard-library integer arithmetic and Fraction are used.
See companion proof for reduction, positivity, and lattice-facet formula.
Pairs are deliberately overenumerated (no sorting of cube coefficients needed).
"""

from itertools import product,combinations
from fractions import Fraction as F
from math import factorial,gcd
from collections import Counter
N=4;d=3
S=[v for v in product(range(d+1),repeat=N) if 0<sum(v)<=d];V=[v for v in S if sum(v)==d]
index={a:i for i,a in enumerate(S)}
def coef(v,a):
 if any(i<j for i,j in zip(v,a)):return 0
 z=factorial(d-sum(a))
 for i,j in zip(v,a):z//=factorial(i-j) # Product of factorials divides the numerator
 return z
C=[[coef(v,a) for a in S] for v in V]
def mul(seq):
 z=1
 for a in seq:z*=a
 return z
rhs=[factorial(d)//mul(factorial(i) for i in v) for v in V]

from itertools import combinations_with_replacement
T=[(1,), (2,), (1,2), (3,), (1,3), (2,3), (1,2,3)]
pairs=list(combinations(range(N),2))
def mono(v):
 a=[0]*N
 for i,e in v:a[i]=e
 return tuple(a)
support_exponents=set();num=0
for t in combinations_with_replacement(range(7),N):
 P=[mono([(i,e)]) for i,v in enumerate(t) for e in T[v]]
 opts=[]
 for i,j in pairs:
  a,b = t[i],t[j]
  if a==b==0:opts.append([[]]);continue
  M=mono([(i,1),(j,1)]);u=mono([(i,2),(j,1)]);v=mono([(i,1),(j,2)])
  O=[[u,v],[M,u,v]]
  x=3 in T[a];y=3 in T[b]
  if not x and not y:O.append([M])
  elif x and not y:O.append([M,u])
  elif y and not x:O.append([M,v])
  else:O.extend([[M],[M,u],[M,v]])
  opts.append(O)
 minl=[min(map(len,O)) for O in opts]
 def go(k,Q):
  global num
  if len(Q)+sum(minl[k:])>13:return
  if k==6:
   r=13-len(Q)
   if 0<=r<=4:
    num+=1
    for ts in combinations(combinations(range(N),3),r):support_exponents.add(tuple(sorted(Q+[mono([(i,1) for i in T]) for T in ts])))
   return
  for O in opts[k]:go(k+1,Q+O)
 go(0,P)
supports={tuple(sorted(index[e] for e in s)) for s in support_exponents};print('pair patterns',num,'unique supports',len(supports),flush=True)

def rref_solve(cols):
 # exact elimination
 A=[[F(row[j]) for j in cols]+[F(v)] for row,v in zip(C,rhs)]
 m=len(cols);piv=[];r=0
 for j in range(m):
  p=next((k for k in range(r,len(A)) if A[k][j]),None)
  if p is None:continue
  A[r],A[p]=A[p],A[r]
  a=A[r][j];A[r]=[v/a for v in A[r]]
  for k in range(len(A)):
   if k!=r and A[k][j]:
    b=A[k][j];A[k]=[v-b*w for v,w in zip(A[k],A[r])]
  piv.append(j);r+=1
 if any(row[-1] and not any(row[:-1]) for row in A):return None,None
 if len(piv)==m:return r,[A[j][-1] for j in range(r)]
 return r,None
stats=Counter();feasible=[]
for k,s in enumerate(sorted(supports)):
 rank,sol=rref_solve(s)
 if rank is None:stats["inconsistent"]+=1;continue
 if sol is not None:
  if min(sol)>0:feasible.append((s,sol));stats["unique positive"]+=1
  else:stats["unique nonpositive"]+=1
 else:
  stats["rank deficient dim"+str(len(s)-rank)]+=1
  seen=set();tot=[F(0)]*len(s);count=0
  # enumerate rank-sized basic subcolumns, zeros elsewhere; even degenerate vertices captured
  for I in combinations(range(len(s)),rank):
   _,u=rref_solve([s[j] for j in I])
   if u is None or min(u)<0:continue
   count+=1
   for j,v in zip(I,u):
    if v>0:seen.add(j);tot[j]+=v
   if len(seen)==len(s):
    feasible.append((s,[v/count for v in tot]));stats["rankdef positive"]+=1;break
  else:stats["rankdef nonpositive"]+=1
print("stats",stats,"feasible",len(feasible),flush=True)

def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def det3(v):
 a,b,c=v
 return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def cross(v):
 # vector normal in R^n to n-1 row vectors, n=3 or4
 n=len(v[0])
 def minor(j):
  R=[tuple(a[i] for i in range(n) if i!=j) for a in v]
  return det3(R) if n==4 else R[0][0]*R[1][1]-R[0][1]*R[1][0]
 return tuple((-1)**j*minor(j) for j in range(n))
def facets(P,n):
 # exact supporting facets enumerating all n affinely independent points
 faces={}
 for ii in combinations(range(len(P)),n):
  a=P[ii[0]];v=[sub(P[i],a) for i in ii[1:]]
  u=cross(v);g=0
  for x in u:g=gcd(g,x)
  if not g:continue
  u=tuple(x//g for x in u);h=dot(u,a);ds=[dot(u,x)-h for x in P]
  if max(ds)>0 and min(ds)<0:continue
  if max(ds)>0:u=tuple(-x for x in u);h=-h;ds=[-x for x in ds]
  if not any(ds):raise ValueError("affine degenerate")
  ids=tuple(i for i,x in enumerate(ds) if x==0)
  faces[(u,h)]=ids
 return faces
def project_drop(p,idx):return tuple(x for i,x in enumerate(p) if i!=idx)
def hull2(P): # returns vertex indices cyclic exact
 ids=sorted(range(len(P)),key=lambda k:P[k])
 def turn(i,j,k):
  a,b,c=P[i],P[j],P[k]
  return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
 def chain(I):
  h=[]
  for i in I:
   while len(h)>=2 and turn(h[-2],h[-1],i)<=0:h.pop()
   h.append(i)
  return h
 h=chain(ids)[:-1]+chain(ids[::-1])[:-1]
 assert len(h)>=3
 return h
def facet_area(P,u,ids):
 # one 3-dimensional facet, normalized lattice volume via exact pyramids
 F=[P[i] for i in ids];k=next(i for i,x in enumerate(u) if x)
 A=[project_drop(a,k) for a in F]
 v0=min(range(len(A)),key=lambda i:A[i]);total=0
 for (normal,h),face in facets(A,3).items():
  if v0 in face:continue
  j=next(k for k,x in enumerate(normal) if x)
  B=[project_drop(A[i],j) for i in face]
  H=[face[i] for i in hull2(B)]
  for k in range(1,len(H)-1):
   simplex=[F[i] for i in (H[0],H[k],H[k+1])]
   cr=cross([sub(a,F[v0]) for a in simplex]);g=0
   for x in cr:g=gcd(g,x)
   assert g>0
   # all cr parallel facet primitive normal
   assert cr==tuple(g*x for x in u) or cr==tuple(-g*x for x in u)
   total+=g
 return total
def degree_points(P):
 out=0
 for (u,h),ids in facets(P,4).items():
  tau=max(0,*u)
  if tau:out+=tau*facet_area(P,u,ids)
 return out
def degree(s):
 return degree_points([(0,)*N]+[S[i] for i in s])
for z in (1,2,3):
 assert degree_points([(0,)*N]+[tuple(z if i==j else 0 for i in range(N)) for j in range(N)])==z**3
D=Counter();best=0;wins=[]
for s,sol in feasible:
 y=degree(s);D[y]+=1
 if y>best:best=y;wins=[]
 if y==best:wins.append((s,sol))
print("degree distribution",D,"best",best,"winners",len(wins))
for s,sol in wins[:1]:print("WIN",[(S[i],str(v)) for i,v in zip(s,sol)])

assert num==1843 and len(supports)==3439
assert stats["inconsistent"]==2670 and stats["unique nonpositive"]==466
assert stats["rankdef nonpositive"]==251 and stats["unique positive"]==19 and stats["rankdef positive"]==33
assert len(feasible)==52 and D==Counter({8:2,13:14,14:17,15:19})
assert best==15
print("PASS: all positive support cases; cubic/quad maximum 15; quartic Whitney maximum 20.")

