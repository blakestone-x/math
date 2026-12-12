# Exact three-deficit C9 singleton words. Python 3 / SymPy 1.14.
import itertools as it, sympy as s
from collections import Counter, defaultdict
u,v=s.symbols('u v')
def words(a,b):
 for B in it.combinations(range(8),b):
  w=''.join('B' if j in B else 'A' for j in range(8))
  cand=[w[::-1]]
  if a==b:
   t=w.translate(str.maketrans("AB","BA"));cand += [t,t[::-1]]
  if w<=min(cand):yield w
def roots(s1):
 return s.factor_list(s1)[1]
def cases(a,b):
 for w in words(a,b):
  ex=[(0,0)]
  for t in w:
   x,y=ex[-1];ex.append((x+(t=='A'),y+(t=='B')))
  P=s.Poly.from_dict({(x,y):1 for x,y in ex},(u,v),domain=s.QQ);Q=s.Poly.from_dict({(a-x,b-y):1 for x,y in ex},(u,v),domain=s.QQ)
  H=s.gcd(P,Q);p=P.exquo(H);q=Q.exquo(H);R=s.resultant(p,q,v)
  if not R: raise ValueError(w)
  yield w,ex,H,p,q,R

import functools as ft
from sys import argv
x,y=s.symbols("x y",real=True)
K=s.QQ.frac_field(u)
def real_one(f,t):
 f=s.Poly(f,u,domain=s.QQ)
 n=f.degree()
 D=s.Poly(1+s.I*t,t,extension=s.I);N=s.Poly(-1+s.I*t,t,extension=s.I)
 P=sum((c*N**k[0]*D**(n-k[0]) for k,c in f.terms()),s.Poly(0,t,extension=s.I))
 R=s.Poly.from_dict({ex:s.re(c) for ex,c in P.terms()},t,domain=s.QQ)
 I=s.Poly.from_dict({ex:s.im(c) for ex,c in P.terms()},t,domain=s.QQ)
 return s.gcd(R,I).monic()
def relevant(f):
 q=real_one(f,x)
 if q.degree()<=0:return []
 return [p for p,e in q.factor_list()[1] if p.count_roots(0,s.Rational(29,50))]
@ft.lru_cache(None)
def labels(ex):
 a,b=ex[-1]
 out=[]
 for i in range(8):
  for j in range(i+1,9):
   d=Counter((a+r-r2,b+t-t2) for r,t in ex[i:j] for r2,t2 in ex[i:j])
   out.append((i,j,s.Poly.from_dict(dict(d),(u,v),domain=s.QQ)))
 return out
def rec(poly):
 n=poly.degree()
 return s.Poly.from_dict({(n-i[0],):c for i,c in poly.terms()},u,domain=s.QQ)
def covercurve(w,ex,F):
 a,b=ex[-1]
 f=s.Poly(F,v,domain=K)
 inv=s.Poly(v**b,v,domain=K).invert(f)/u**a
 inv=s.Poly(inv,v,domain=K)
 dic={}
 for i,j,D in labels(tuple(ex)):
  L=(s.Poly(D,v,domain=K)*inv).rem(f)
  dic.setdefault(L.as_expr(),(i,j))
 part=list(dic)
 print("curve",w,"formal",len(part),flush=True)
 den=set()
 def collect(D):
  D=s.Poly(D,u,domain=s.QQ)
  den.update(x for x,e in D.factor_list()[1])
 collect(f.LC())
 for L in part:
  for c in s.Poly(L,v,domain=K).all_coeffs():
   collect(s.fraction(s.cancel(c))[1])
 edges=defaultdict(set)
 for i,j in it.combinations(range(len(part)),2):
  A=s.Poly(part[i]-part[j],v,domain=K)
  R=s.Poly(s.fraction(s.cancel(s.resultant(f,A,v)))[0],u,domain=s.QQ)
  assert R
  R=s.gcd(R,rec(R))
  for p,e in R.factor_list()[1]:
   if p in den:continue
   edges[p].add((i,j))
 def rank(E):
  z=list(range(len(part)))
  def root(a):
   while z[a]!=a:a=z[a]
   return a
  r=0
  for i,j in E:
   a,b=root(i),root(j)
   if a!=b:
    z[a]=b
    r+=1
  return r
 good={p for p,E in edges.items() if rank(E)>=len(part)-8}|den
 todo=set()
 for p in good:todo.update(relevant(p))
 print("projections",len(edges),"pass rank",len(good),"phase count",len(todo),[(str(p.as_expr()),p.count_roots(0,s.Rational(29,50))) for p in sorted(todo,key=str)],flush=True)
 return todo

def cx_forms(ex):
 a,b=ex[-1]
 X=s.Poly(-1+s.I*x,x,y,extension=s.I);D=s.Poly(1+s.I*x,x,y,extension=s.I)
 Y=s.Poly(-1+s.I*y,x,y,extension=s.I);E=s.Poly(1+s.I*y,x,y,extension=s.I)
 P = sum((X**i*D**(a-i)*Y**j*E**(b-j) for i,j in ex), s.Poly(0,x,y,extension=s.I))
 return [s.Poly.from_dict({m:f(c) for m,c in P.terms()},(x,y),domain=s.QQ) for f in (s.re,s.im)]
def spec(p,K,tx):
 D=defaultdict(lambda: K.zero)
 tp=[K.one]
 for _ in range(max(0,p.degree(x))):tp.append(tp[-1]*tx)
 for (i,j),c in p.rep.to_dict().items(): D[(j,)]+=K.convert(c)*tp[i]
 return s.Poly.from_dict(D,y,domain=K)
def cast(g):
 K=g.domain;d={}
 for (i,),c in g.rep.to_dict().items():
  q=c.to_list() if K!=s.QQ else [c]
  for j,b in enumerate(reversed(q)):d[(j,i)]=b
 return s.Poly.from_dict(d,(x,y),domain=s.QQ)
def ynorm(g,F):
 return s.Poly(s.resultant(F.as_expr(),cast(g),x),y,domain=s.QQ).sqf_part()
def bins(f):
 return [a for a,k in f.intervals(eps=s.Rational(1,10**22),inf=0,sup=s.Rational(29,50))]
def wd(a,b):return a[0]<=b[1] and b[0]<=a[1]
def ia(X,Y):return(X[0]+Y[0],X[1]+Y[1])
def iz(X):return(-X[1],-X[0])
def ib(X,Y):return ia(X,iz(Y))
def im(X,Y):
 v=[a*b for a in X for b in Y];return (min(v),max(v))
def idv(X,Y):
 assert not wd(Y,(0,0));return im(X,(1/Y[1],1/Y[0]))
def s0(x):return (s.Rational(x),)*2
def ip(P,u,v):
 X=[s0(1)];Y=[s0(1)]
 for _ in range(P.degree(x)):X.append(im(X[-1],u))
 for _ in range(P.degree(y)):Y.append(im(Y[-1],v))
 z=s0(0)
 for (i,j),c in P.terms():z=ia(z,im(s0(c),im(X[i],Y[j])))
 return z
def extend(V,rep):
 def norm(W):return ia(im(W[0],W[0]),im(W[1],W[1]))
 def dif(W,Z):return ib(W[0],Z[0]),ib(W[1],Z[1])
 K=[norm(dif(V[i],V[j])) for i,j in rep]
 lower=min(r[0] for r in K)
 anchor=norm(V[2])
 dy=im(s0(2),V[2][1])
 assert not wd(dy,(0,0))
 count=0
 for r,t,k in it.product(K,repeat=3):
  X=im(s0(s.Rational(1,2)),ib(ia(s0(1),r),t))
  Y=idv(ib(ib(ia(anchor,r),k),im(s0(2),im(X,V[2][0]))),dy)
  W=X,Y
  if not wd(norm(W),r):continue
  Q=[norm(dif(W,P)) for P in V]
  if all(z[1]>=lower and any(wd(z,h) for h in K) for z in Q):count+=1
 return count
def gcheck(x0,y0,poly,F,rep):
 if not wd(ip(cast(poly),x0,y0),(0,0)):return "isolation rejects specialized factor"
 r=(s0(0),s0(0))
 # Can safely overgenerate other embeddings of the y norm; test the original closure.
 a,b=F[-1]
 D=(idv(ib(im(x0,x0),s0(1)),ia(s0(1),im(x0,x0))),idv(im(s0(2),x0),ia(s0(1),im(x0,x0))))
 E=(idv(ib(im(y0,y0),s0(1)),ia(s0(1),im(y0,y0))),idv(im(s0(2),y0),ia(s0(1),im(y0,y0))))
 def cadd(z,w):return ia(z[0],w[0]),ia(z[1],w[1])
 def cd(z,w):return ib(z[0],w[0]),ib(z[1],w[1])
 def cmul(z,w):return ib(im(z[0],w[0]),im(z[1],w[1])),ia(im(z[0],w[1]),im(z[1],w[0]))
 W=(s0(1),s0(0)); V=[]
 for i,(a0,b0) in enumerate(F):
  V.append(r);r=cadd(r,W)
  if i<8:W=cmul(W,D if F[i+1][0]>a0 else E)
 if not all(wd(z,(0,0)) for z in r):return "isolation rejects closure"
 W2=(W[0],iz(W[1]))
 if W2[1][1]<=0 or W2[0][0]>=-s.Rational(1,2):return "outside deficit chamber"
 if (x0[0]>=0 and 3*x0[0]**2>=1) or (y0[0]>=0 and 3*y0[0]**2>=1):return "outside tangent chamber"
 for i,j in it.combinations(range(9),2):
  X,Y=cd(V[i],V[j]);Q=ia(im(X,X),im(Y,Y))
  if Q[0]>1:return "distances exceed unit"
 c=extend(V,rep)
 return "extension cap "+str(c) if c<=7 else "RESIDUAL"
def row(w,ex,F,polys,reports):
 X=F.as_expr()
 if (F.degree()==1 and X==x) or F.monic().as_expr()==x*x-s.Rational(1,3):
  reports['A boundary']+=len(bins(F));return
 if F.degree()==1:
  K=s.QQ; tx=K.convert(-F.nth(0)/F.nth(1))
 else:
  K=s.QQ.algebraic_field(s.CRootOf(X,0));tx=K.unit
 P,Q=[spec(z,K,tx) for z in polys]
 G=s.gcd(P,Q)
 if G.degree()<0:raise ValueError(("vertical physical closure",w,X))
 if G.degree()==0:reports['empty specialization']+=1;return
 nz=s.Poly(1,y,domain=K)
 a,b=ex[-1]
 for H,e in G.factor_list()[1]:
  UU=s.Poly(y,y,domain=K); TT=s.Poly.from_dict({(0,):tx},y,domain=K)
  def mul(x,y):return (x*y).rem(H)
  def cmul(z,w):return mul(z[0],w[0])-mul(z[1],w[1]),mul(z[0],w[1])+mul(z[1],w[0])
  def rot(t):
   T=mul(t,t);inv=(nz+T).invert(H)
   return mul(T-nz,inv),mul(2*t,inv)
  if not UU.rem(H) or not (3*UU**2-nz).rem(H):reports['B boundary']+=1;continue
  if not (UU-TT).rem(H):reports['A equals B']+=1;continue
  try:U,V=rot(TT),rot(UU)
  except s.polys.polyerrors.NotInvertible:
   # y^2+1 no real solutions.
   assert not (UU**2+nz).rem(H)
   reports['nonreal by y^2+1']+=1;continue
  W=(nz,s.Poly(0,y,domain=K))
  vertices=[];point=(s.Poly(0,y,domain=K),)*2
  for i,(a0,b0) in enumerate(ex):
   vertices.append(point)
   point=(point[0]+W[0],point[1]+W[1])
   if i<8:W=cmul(W,U if ex[i+1][0]>a0 else V)
  assert not point[0] and not point[1]
  C=(W[0],-W[1])
  if C in (U,V):reports['C repeats']+=1;continue
  if not C[1] or not 2*C[0]+nz:reports['C boundary/outside']+=1;continue
  ls={}
  bad=False
  for i,j in it.combinations(range(9),2):
   X0,Y0=(a-b for a,b in zip(vertices[i],vertices[j]));M=mul(X0,X0)+mul(Y0,Y0)
   if not M or (j-i not in [1,8] and M==nz):bad=True;break
   ls.setdefault(M.as_expr(),(i,j))
  if bad:reports['collapsed vertex or unit chord']+=1;continue
  n=len(ls)
  if n>8:reports['at least nine distances']+=1;continue
  BH=ynorm(H,F)
  py=bins(BH);px=bins(F)
  if not py:reports['no real B in tangent window']+=1
  for x0,y0 in it.product(px,py):
   how=gcheck(x0,y0,H,ex,list(ls.values()))
   reports[how]+=1
   if how=="RESIDUAL":raise ValueError((how,w,n,F.as_expr(),H.as_expr(),x0,y0))
   if how.startswith("extension cap"):print(how,w,n,F.as_expr(),x0,y0,flush=True)
if __name__=='__main__':
 for a in (6,5,4) if len(argv)<2 else tuple(map(int,argv[1:])):
  print("type",a,8-a,1,flush=True)
  X=list(cases(a,8-a))
  assert len(X)=={6:16,5:28,4:23}[a]
  for w,ex,H,p,q,R in X:
   todo={p for h,e in roots(R) for p in relevant(h)}
   for f,e in H.factor_list()[1]:
    if f.degree(v)==0:
      assert {z.monic().as_expr() for z in relevant(f.as_expr())}.issubset({x*x-s.Rational(1,3)})
    elif f.as_expr()==u**4*v**2+u**2*v+1:
      assert w in ("AABAABAA","ABAABAAB")
      print("periodic",w,flush=True)
    else:todo.update(covercurve(w,ex,f.as_expr()))
   base=cx_forms(tuple(ex));rc=Counter()
   for F in sorted(todo,key=str):row(w,ex,F,base,rc)
   print(w,sorted(rc.items()),flush=True)
