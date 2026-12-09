# C5 mixed rank1 profiles, exact affine and cyclotomic closure.
import itertools as it
from functools import lru_cache
from fractions import Fraction as F
from collections import Counter
import sympy as s
u,v=s.symbols('u v')
rims=[w for w in it.permutations(range(5)) if w[0]==0 and w[1]<w[-1]]
def lin(R):
 P=[];N=[];Z=[]
 for a,b,c in R:
  if a>0:P.append((a,b,c))
  elif a<0:N.append((a,b,c))
  else:Z.append((b,c))
 for a,b,c in P:
  for d,e,f in N:Z.append((a*e-d*b,a*f-d*c))
 lo,hi=None,None
 for a,b in Z:
  if not a:
   if b<=0:return False
  elif a>0:
   r=F(-b,a);lo=r if lo is None else max(lo,r)
  else:
   r=F(-b,a);hi=r if hi is None else min(hi,r)
  if lo is not None and hi is not None and lo>=hi:return False
 return True

def vec_add(A,B):return tuple(a+b for a,b in zip(A,B))
def vec_sub(A,B):return tuple(a-b for a,b in zip(A,B))
def forms(S,i=0,L=(),j=0):
 if i==5:yield L
 elif i not in S:
  f=tuple(int(k==j) for k in range(3))
  yield from forms(S,i+1,L+(f,),j+1)
 else:
  for a,b in it.combinations_with_replacement(range(i),2):
   yield from forms(S,i+1,L+(vec_add(L[a],L[b]),),j)
def proto():
 for rim in rims:
  r=rim.index(4);un=[rim[(r-1)%5],rim[(r+1)%5]]
  for mix in set(range(5))-set(un):
   S=set(range(5))-set(un)-{mix}
   for L in forms(S):
    yield rim,mix,L

@lru_cache(None)
def field(C):
 K=s.QQ.algebraic_field(s.exp(-s.pi*s.I/C))
 return K,K.unit
def polys(L,rim,tot):
 A,B,C=tot
 K,k=field(C)
 T=[L[rim[(2*j)%5]] for j in range(5)]
 X=[(0,0,0)]
 for a,b,c in T[:-1]:
  i,j,e=X[-1];X.append((i+C*a-A*c,j+C*b-B*c,e+c))
 x0=min(x for x,_,_ in X);x1=max(x for x,_,_ in X)
 y0=min(y for _,y,_ in X);y1=max(y for _,y,_ in X)
 D={};E={}
 for j,(x,y,e) in enumerate(X):
  a,b=(x-x0,y-y0),(x1-x,y1-y)
  D[a]=D.get(a,K.zero)+(-1)**j*k**e
  E[b]=E.get(b,K.zero)+(-1)**j*k**(-e)
 return s.Poly.from_dict(D,(u,v),domain=K),s.Poly.from_dict(E,(u,v),domain=K)

stats=Counter()
rows=[]
for rim,mix,L in proto():
 stats['raw']+=1
 A,B,C=(sum(R[j] for R in L) for j in range(3))
 Z=[(C*p-A*r,C*q-B*r,3*r) for p,q,r in L]
 I=[Z[0],vec_sub((0,0,C),Z[4])]+[vec_sub(Z[i],Z[i-1]) for i in range(1,5)]
 if not lin(I):continue
 stats['sorted']+=1
 I += [vec_sub(vec_add(Z[a],Z[rim[(j+1)%5]]),(0,0,C)) for j,a in enumerate(rim)]
 if not lin(I):continue
 stats['adjacent']+=1
 rows.append((rim,mix,L,(A,B,C)))
assert stats==Counter({'raw':654,'sorted':268,'adjacent':50}),stats
assert len(rows)==len(set(rows))==50
print("affine charts / sorted feasible / adjacent compatible",stats['raw'],stats['sorted'],stats['adjacent'],flush=True)

X=s.symbols("X",real=True)
I=(F(1),F(1));Z=(F(0),F(0))
GRID=10**30
def out(lo,hi):
 a=lo*GRID;b=hi*GRID
 return F(a.numerator//a.denominator,GRID),F(-((-b.numerator)//b.denominator),GRID)
def C(x):return F(x),F(x)
def ia(x,y):return out(x[0]+y[0],x[1]+y[1])
def ii(x):return -x[1],-x[0]
def itimes(x,k):return out(x[0]*k,x[1]*k) if k>=0 else out(x[1]*k,x[0]*k)
def ism(x,y):
 q=[a*b for a in x for b in y];return out(min(q),max(q))
def iinv(x):
 assert not x[0]<=0<=x[1]
 return out(1/x[1],1/x[0])
def idv(x,y):return ism(x,iinv(y))
def isub(x,y):return ia(x,ii(y))
def valid(x):return x[0]<=0<=x[1]
def meet(x,y):return max(x[0],y[0])<=min(x[1],y[1])
def ca(z,t):return ia(z[0],t[0]),ia(z[1],t[1])
def cr(z):return z[0],ii(z[1])
def cn(z):return ii(z[0]),ii(z[1])
def cm(z,t):return isub(ism(z[0],t[0]),ism(z[1],t[1])),ia(ism(z[0],t[1]),ism(z[1],t[0]))
def cp(z,n):
 if n<0:return cp(cr(z),-n)
 q=(I,Z)
 for i in range(n):q=cm(q,z)
 return q
@lru_cache(None)
def iaa(t):
 if t==0:return Z
 v=F(0)
 for k in range(72):
  p=t**(2*k+1)/(2*k+1)
  v+=(-1)**k*p
  if k==70:old=v
 return out(v,old)
def atan(t):return iaa(t[0])[0],iaa(t[1])[1]
pi=isub(itimes(iaa(F(1,5)),16),itimes(iaa(F(1,239)),4))
U=itimes(pi,F(1,3))
O=(I,Z)
def tangent_pair(t):
 d=ia(I,ism(t,t))
 return idv(isub(I,ism(t,t)),d),ii(idv(itimes(t,2),d))
@lru_cache(None)
def real_phase(r,cap):
 x=s.Poly(1-s.I*X,X,extension=s.I);y=s.Poly(1+s.I*X,X,extension=s.I)
 f=s.Poly(r,extension=s.I);d=f.degree()
 q=sum((a*x**k[0]*y**(d-k[0]) for k,a in f.terms()),s.Poly(0,X,extension=s.I))
 R=s.Poly.from_dict({k:s.re(a) for k,a in q.terms()},X,domain=s.QQ)
 S=s.Poly.from_dict({k:s.im(a) for k,a in q.terms()},X,domain=s.QQ)
 H=s.gcd(R,S)
 assert H
 return tuple(tuple(F(str(t)) for t in p) for p,e in H.intervals(eps=s.Rational(1,10**20),inf=0,sup=s.Rational(str(cap))))

from math import isqrt
def vsub(a,b):return isub(a[0],b[0]),isub(a[1],b[1])
def vtimes(a,t):return ism(a[0],t),ism(a[1],t)
def cross(a,b):return isub(ism(a[0],b[1]),ism(a[1],b[0]))
def sq(x):
 q=ism(x,x)
 return (F(0),q[1]) if valid(x) else q
def norm(a):return ia(sq(a[0]),sq(a[1]))
def sqrtint(X):
 lo,hi=X
 if hi<0:return None
 D=10**32
 a=max(F(0),lo)*D*D
 b=hi*D*D
 l=isqrt(a.numerator//a.denominator)
 r=isqrt(b.numerator//b.denominator)
 if F(r*r)<b:r+=1
 return F(l,D),F(r,D)
def circles(O,Q,L):
 d=norm(Q)
 if d[0]<=0:raise ValueError("unresolved center")
 t=idv(isub(ia(I,d),L),itimes(d,2))
 r=sqrtint(isub(iinv(d),sq(t)))
 if r is None:return []
 P=vtimes(Q,t);B=vtimes((ii(Q[1]),Q[0]),r)
 return [ca(O,ca(P,B)),ca(O,vsub(P,B))]
def within(P,B,C,d):
 W=vsub(d,P)
 return cross(vsub(B,P),W)[1]>0 and cross(W,vsub(C,P))[1]>0
def leaf_check(rim,mix,theta,steps,vec):
 # e_j begins at convex site (1+2j)%5, because the turn after it
 # is the deficit of the vertex (3+2j)%5 and its rim side is (2j)%5.
 V=[None]*5
 for j,z in enumerate(vec):V[(1+2*j)%5]=z
 old=[itimes(ia(I,q[0]),2) for q in steps]
 Ulabel=I
 mpos=rim.index(4)
 supports=[rim[j] for j in range(5) if (j-mpos)%5 not in (1,4)]
 assert mix in supports
 old_targets=[j for j in supports if j!=mix]
 def spec(r):
  s=rim.index(r)
  return s,(s-2)%5,s,(s+1)%5
 lists=[]
 for k in old_targets:
  side,h,l,r=spec(k)
  cand=[]
  for i,j in it.product(range(k),repeat=2):
   if not meet(ia(theta[i],theta[j]),theta[k]):continue
   W=ca(V[h],cm(vsub(V[l],V[h]),cn(cr(steps[i]))))
   if within(V[h],V[l],V[r],W):cand.append(W)
  if not cand:return "no old-only leaf"
  lists.append(cand)
 side,h,l,r=spec(mix)
 M=[]
 for j in range(5):
  if j in (h,l,r):continue
  for lab in old:
   for W in circles(V[h],vsub(V[j],V[h]),lab):
    if within(V[h],V[l],V[r],W):M.append(W)
 if not M:return "no mixed leaf"
 for W in M:
  A=norm(vsub(W,V[l]));B=norm(vsub(W,V[r]))
  K=[*old,A,B,Ulabel]
  if any(not any(meet(d,s) for s in K) or d[0]>1 for d in (norm(vsub(W,R)) for R in V)):continue
  for P,Q in it.product(*lists):
   vecs=V+[W,P,Q]
   distances=[norm(vsub(R,T)) for R,T in it.combinations(vecs,2)]
   if any(d[0]>1 or not any(meet(d,s) for s in K) for d in distances):continue
   return "witness remains"
 return "leaf palette exclusion"
def check(rim,mix,L,tot,x,y):
 A,B,C0=tot
 M=itimes(atan(x),2*C0);N=itimes(atan(y),2*C0)
 T=itimes(isub(pi,ia(itimes(M,A),itimes(N,B))),F(1,C0))
 theta=[ia(ia(itimes(M,a),itimes(N,b)),itimes(T,c)) for a,b,c in L]
 if theta[0][1]<=0 or theta[4][0]>=U[1] or any(a[0]>=b[1] for a,b in zip(theta,theta[1:])):return "angle order"
 if any(ia(theta[a],theta[rim[(i+1)%5]])[1]<=U[0] for i,a in enumerate(rim)):return "adjacent angles"
 w,z=tangent_pair(x),tangent_pair(y)
 eta= (C(-1),Z) if C0==1 else (Z,C(-1))
 steps=[cn(cm(cm(cp(w,C0*a-A*c),cp(z,C0*b-B*c)),cp(eta,c))) for a,b,c in L]
 e=O;q=(Z,Z);V=[]
 for a in rim[::2]+rim[1::2]:  # 0,2,4,1,3
  V.append(q);q=ca(q,e)
  e=cm(e,steps[a])
 if not all(valid(t) for t in q):return "nonclosure"
 return leaf_check(rim,mix,theta,steps,V)

D=Counter()
for i,(rim,mix,L,tot) in enumerate(rows):
 assert tot[-1] in (1,2)
 P,Q=polys(L,rim,tot);K=P.domain
 G=s.gcd(P,Q);assert G.total_degree()==0
 R=s.Poly(P,v,u,domain=K).resultant(s.Poly(Q,v,u,domain=K))
 T=P.resultant(Q)
 assert R and T
 xvar=real_phase(R.as_expr().subs(u,X),F(58,100) if tot[-1]==1 else F(27,100))
 yvar=real_phase(T.as_expr().subs(v,X),F(58,100) if tot[-1]==1 else F(27,100))
 D["crosspairs"]+=len(xvar)*len(yvar)
 for x0,y0 in it.product(xvar,yvar):D[check(rim,mix,L,tot,x0,y0)]+=1
assert D==Counter({'crosspairs':168,'angle order':145,'adjacent angles':1,'nonclosure':2,'leaf palette exclusion':20}),D
print("coprime exact closure profiles",len(rows))
print("isolated pairs and terminal counts",sorted(D.items()))
print("PASS: no mixed rank-one attachment witness")
