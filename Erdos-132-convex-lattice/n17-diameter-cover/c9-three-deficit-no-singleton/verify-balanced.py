import sympy as s,itertools as it
from collections import Counter,defaultdict
u,v=s.symbols('u v')
omega=(-1+s.sqrt(-3))/2
K0=s.QQ.algebraic_field(s.sqrt(-3))
W=K0.convert(omega)
def words():
 C={}
 for AA in it.combinations(range(9),3):
  for BB in it.combinations([i for i in range(9) if i not in AA],3):
   w="".join("A" if i in AA else "B" if i in BB else "C" for i in range(9))
   other=[]
   for x in (w,w[::-1]):
    for k in range(9):
     z=x[k:]+x[:k]
     t=dict(zip(dict.fromkeys(z),"ABC"))
     other.append("".join(t[c] for c in z))
   if w==min(other):yield w
def cases():
 for w in words():
  ex=[(0,0,0)]
  for c in w[:-1]:
   x,y,k=ex[-1];a,b,h={'A':(1,0,0),'B':(0,1,0),'C':(-1,-1,1)}[c]
   ex.append((x+a,y+b,k+h))
  l,m,_=map(min,zip(*ex));h,k,_=map(max,zip(*ex))
  D={}; E={}
  for x,y,j in ex:
   a,b=(x-l,y-m),(h-x,k-y)
   D[a]=D.get(a,K0.zero)+W**(j%3)
   E[b]=E.get(b,K0.zero)+W**(-j%3)
  P=s.Poly.from_dict(D,(u,v),domain=K0)
  Q=s.Poly.from_dict(E,(u,v),domain=K0)
  if P.is_zero or Q.is_zero:
   assert P.is_zero and Q.is_zero
   print(w,"automatic",flush=True);yield w,ex,P,Q,None,None;continue
  H=s.gcd(P,Q);p=P.exquo(H);q=Q.exquo(H);R=s.Poly(p,v,u,domain=K0).resultant(s.Poly(q,v,u,domain=K0))
  assert R
  yield w,ex,P,Q,H,R
import functools as ft
from sys import argv
x,y=s.symbols("x y",real=True)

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

KR=s.QQ.algebraic_field(s.sqrt(3))
def cx_forms(ex):
 la,lb,_=map(min,zip(*ex));a,b,_=map(max,zip(*ex))
 E0=s.QQ.algebraic_field(s.I,s.sqrt(3))
 X=s.Poly(-1+s.I*x,x,y,domain=E0);D=s.Poly(1+s.I*x,x,y,domain=E0)
 Y=s.Poly(-1+s.I*y,x,y,domain=E0);E=s.Poly(1+s.I*y,x,y,domain=E0)
 P = sum((omega**(j%3)*X**(i-la)*D**(a-i)*Y**(k-lb)*E**(b-k) for i,k,j in ex), s.Poly(0,x,y,domain=E0))
 return [s.Poly.from_dict({m:f(c.expand(complex=True)) for m,c in P.terms()},(x,y),domain=KR) for f in (s.re,s.im)]
def spec(p,K,tx):
 D=defaultdict(lambda: K.zero);tp=[K.one]
 for _ in range(max(0,p.degree(x))):tp.append(tp[-1]*tx)
 for (i,j),c in p.terms():D[(j,)]+=K.convert(c)*tp[i]
 return s.Poly.from_dict(D,y,domain=K)
def roots(F):
 for idx,((lo,hi),m) in enumerate(F.intervals(eps=s.Rational(1,10**22))):
  assert m==1
  if hi>=0 and lo<=s.Rational(29,50):yield s.CRootOf(F.as_expr(),idx)
def norm(r):
 g=s.Poly.from_dict({m:s.conjugate(c) for m,c in r.terms()},u,domain=K0)
 return (r*g).set_domain(s.QQ)
def row(w,F,polys,reports):
 X=F.as_expr()
 if (F.degree()==1 and X==x) or F.monic().as_expr()==x*x-s.Rational(1,3):
  reports['A boundary']+=1;return
 for root in roots(F):
  K=s.QQ.algebraic_field(root,s.sqrt(3));tx=K.convert(root)
  P,Q=[spec(z,K,tx) for z in polys];G=s.gcd(P,Q)
  if G.degree()<0:raise ValueError(("vertical physical closure",w,X))
  if G.degree()==0:reports['empty specialization']+=1;continue
  nz=s.Poly(1,y,domain=K)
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
    assert not (UU**2+nz).rem(H)
    reports['nonreal by y^2+1']+=1;continue
   C=cmul((s.Poly(-s.Rational(1,2),y,domain=K),s.Poly(s.sqrt(3)/2,y,domain=K)),cmul((U[0],-U[1]),(V[0],-V[1])))
   if C in (U,V):reports['C repeats']+=1;continue
   if not C[1] or not 2*C[0]+nz:reports['C boundary/outside']+=1;continue
   W=(nz,s.Poly(0,y,domain=K));pt=(W[1],W[1]);X0=[]
   for j in w:
    X0.append(pt);pt=(pt[0]+W[0],pt[1]+W[1])
    W=cmul(W,{'A':U,'B':V,'C':C}[j])
   assert not pt[0] and not pt[1]
   ls={};bad=False
   for i,j in it.combinations(range(9),2):
    r,t=(a-b for a,b in zip(X0[i],X0[j]));M=mul(r,r)+mul(t,t)
    if not M or (j-i not in [1,8] and M==nz):bad=True;break
    ls.setdefault(M.as_expr(),(i,j))
   if bad:reports['collapsed vertex or unit chord']+=1;continue
   n=len(ls)
   if n>8:reports['at least nine distances']+=1;continue
   raise ValueError(("unresolved support",w,F,root,H,n))
if __name__=='__main__':
 assert len(list(words()))==25
 for w,ex,P,Q,H,R in cases():
  if H is None:
   assert w=='ABCABCABC';continue
  for f,e in H.factor_list()[1]:
   monic=f.monic().as_expr()
   assert monic in (u+s.Rational(1,2)+s.sqrt(-3)/2, u**2*v+s.Rational(1,2)-s.sqrt(-3)/2, v+1)
  q=cx_forms(ex)
  todo={p for h,e in norm(R).factor_list()[1] for p in relevant(h)}
  z=Counter()
  for p in sorted(todo,key=str):row(w,p,q,z)
  print(w,sorted(z.items()),flush=True)
