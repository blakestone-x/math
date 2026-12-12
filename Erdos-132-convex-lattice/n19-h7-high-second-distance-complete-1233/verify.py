"""Seven active vertices, four diameters, six hull d-pairs. Python 3, SymPy 1.14."""
import sympy as S
x,y=S.symbols('x y')
k=x*x+3*y*y
p=k+1-2*x
q=k+1-x-3*y
g=k-1


from itertools import combinations
from collections import defaultdict
def dist(P,Q):
    return ((P[0]-Q[0])**2+3*(P[1]-Q[1])**2)
def six(x,y):
    k=x*x+3*y*y
    p=k+1-2*x
    q=k+1-x-3*y
    g=k-1
    h=S.Rational(1,2)
    return [(S.Integer(1),S.Integer(0)),(x,y),(h,h),(g*(x-1)/p,g*y/p),(S.Integer(0),S.Integer(0)),(g*(x-h)/q,g*(y-h)/q)]
def hull(x,y):
    A,V,C,U,B,W=six(x,y)
    t=(x*x+3*y*y-1)/dist(A,W)
    R=(C[0]+(W[0]-A[0])*t,C[1]+(W[1]-A[1])*t)
    return [A,V,C,R,U,B,W]
from sympy.polys.fields import field
K,X0,Y0=field('x,y',S.QQ)
H=[(K(u),K(v)) for u,v in hull(X0,Y0)]
diam={(0,3),(0,4),(1,5),(2,6)}
seconds={(0,2),(0,5),(1,4),(1,6),(2,5),(3,6)}
pairs=list(combinations(range(7),2))
lo=[p for p in pairs if p not in diam|seconds]
L=[dist(H[i],H[j]) for i,j in lo]
assert len(L)==11
assert all(dist(H[i],H[j])==1 for i,j in seconds)
assert all(dist(H[i],H[j])==X0**2+3*Y0**2 for i,j in diam)
def rank(edges):
   a=list(range(11))
   for i,j in edges:
      r=a[i]
      a=[a[j] if t==r else t for t in a]
   return 11-len(set(a))
def equations():
   out=defaultdict(set)
   for i,b in combinations(range(11),2):
      n=(L[i]-L[b]).numer.as_expr()
      if n==0: out[0].add((i,b));continue
      for poly,e in S.factor_list(n,x,y)[1]:
         out[poly].add((i,b))
   return out

# Excluded factors, all nonzero by geometry and mask.
blocked=[g,k-x-y,k-2*x,k-x-3*y,k-3*x-3*y+2,x+y-1,2*y-1,x-y-1,x,y,x-y,p,q]
def canon(f):
    return S.Poly(f,x,y,domain=S.QQ).monic().as_expr()
blocked={canon(f) for f in blocked}
def cleaned():
   E=equations()
   return {f:e for f,e in E.items() if not f or canon(f) not in blocked}
from functools import lru_cache
@lru_cache(None)
def poly(f,z):
    w=y if z==x else x
    return S.Poly(f,w,z,domain=S.ZZ)
@lru_cache(None)
def result(a,b,z):
   if S.default_sort_key(a)>S.default_sort_key(b):return result(b,a,z)
   F,G=poly(a,z),poly(b,z)
   if F.degree()==0 and G.degree()==0:
       assert S.gcd(F,G).is_ground
       return []
   R=F.resultant(G)
   assert not R.is_zero
   return [t for t,_ in R.factor_list()[1]]
def filtered(E,F,z):
   base=E.get(0,set())|E[F]
   assert rank(base)<4
   sets=defaultdict(set)
   for poly0,A in E.items():
      if poly0 and poly0!=F:
         for t in result(F,poly0,z):sets[t]|=A
   return {t for t,A in sets.items() if rank(A|base)>=4}


from math import isqrt
class Box:
 def __init__(self,l,h=None):
  self.l=S.Rational(l)
  self.h=S.Rational(l if h is None else h)
  assert self.l<=self.h
 def __add__(self,b):
  b=box(b)
  return Box(self.l+b.l,self.h+b.h)
 __radd__=__add__
 def __neg__(self):return Box(-self.h,-self.l)
 def __sub__(self,b):return self+-box(b)
 def __rsub__(self,b):return box(b)+-self
 def __mul__(self,b):
  b=box(b)
  u=[a*v for a in (self.l,self.h) for v in (b.l,b.h)]
  return Box(min(u),max(u))
 __rmul__=__mul__
 def __truediv__(self,b):
  b=box(b)
  assert b.l*b.h>0
  return self*Box(1/b.h,1/b.l)
 def __rtruediv__(self,b):return box(b)/self
 def __pow__(self,n):
  a=Box(1)
  for _ in range(n):a=a*self
  return a
 def sqrt(self):
  assert self.l>=0
  u=10**25
  return Box(S.Rational(isqrt(int(self.l*u*u)),u),S.Rational(1+isqrt(int(self.h*u*u)),u))
def box(b):return b if isinstance(b,Box) else Box(b)

def d2(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
def count(X):
    end=None;n=0
    for a in sorted(X,key=lambda s:s.h):
        if end is None or a.l>end:
            n+=1;end=a.h
    return n
def unit(A,C,side):
    r=(1/d2(A,C)-Box(1)/4).sqrt()*side
    return (A[0]+C[0])/2-r*(C[1]-A[1]),(A[1]+C[1])/2+r*(C[0]-A[0])


@lru_cache(None)
def roots(t):
   z=t.gens[0]
   out=[]
   for (a,b),m in t.intervals(inf=0,sup=2,eps=S.Rational(1,10**35)):
      assert 0<=a<=b<=2
      u=Box(a,b)
      u.sq=3*S.Rational(1,4) if t.monic().as_expr()==z*z-S.Rational(3,4) else (
           S.Rational(1,12) if t.monic().as_expr()==z*z-S.Rational(1,12) else None)
      out.append(u)
   return out
def boxes(tset):
   return sorted([z for t in tset for z in roots(t)],key=lambda z:z.l)
@lru_cache(None)
def reprF(F):
   T=S.Poly(F,x,y).terms()
   d=sum(abs(c)*(a+b)*2**(a+b) for (a,b),c in T)
   return T,d
def near(F,X,Y):
   T,d=reprF(F)
   return abs(sum(c*X.l**a*Y.l**b for (a,b),c in T))<=d*(X.h-X.l+Y.h-Y.l)
from collections import Counter
stats=Counter()
def geometry(X,Y):
   k=X*X+3*Y*Y
   p=k+1-2*X
   q=k+1-X-3*Y
   if X.h<=0 or Y.h<=0 or (X-Y).h<=0 or k.h<=1 or p.l>=1 or q.l>=1:return
   if (X+Y).h<=1 or (X-Y).l>=1 or Y.l>=S.Rational(1,2) or (k-X-Y).l>=0:return
   if k.l>=4:return
   G=[(box(u),box(v)*Box(3).sqrt()) for u,v in hull(X,Y)]
   vals=[d2(G[i],G[j]) for i,j in lo]
   def turn(A,C,E):return (C[0]-A[0])*(E[1]-A[1])-(C[1]-A[1])*(E[0]-A[0])
   if any(turn(A,C,E).h<=0 for A,C,E in combinations(G,3)):return
   if any(t.l>=1 for t in vals) or count(vals)>7:return
   stats["hull"]+=1
   assert all(t.l>0 for t in vals)
   sites=[]
   for i,j in pairs:
      for side in (1,-1):
         P=unit(G[i],G[j],side)
         ds=[d2(P,G[a]) for a in range(7) if a not in (i,j)]
         if any(t.l>=1 for t in ds) or count(vals+ds)>7:continue
         stats['doubles']+=1
         for Q,other,u,v in sites:
            new=vals+ds+other+[d2(P,Q)]
            if new[-1].l>=1 or count(new)>7:continue
            stats["paired"]+=1
            assert count(new)==7
            sterile_test(G,P,Q,new,{i,j,u,v})
         sites.append((P,ds,i,j))

sym=x+3*y-2
def regular():
   E=cleaned()
   assert set(f for f,e in E.items() if rank(e)>=4)=={sym} and 0 not in E
   Fset=set(f for f,e in E.items() if any(6 not in (a,b) and 3 not in (a,b) and 9 not in (a,b) for a,b in e))-{sym}
   print('anchors',len(Fset))
   for i,F in enumerate(sorted(Fset,key=S.default_sort_key)):
      xs=boxes(filtered(E,F,x))
      ys=boxes(filtered(E,F,y))
      stats['root boxes']+=len(xs)*len(ys)
      for X in xs:
         for Y in ys:
            if X.sq==S.Rational(3,4) and Y.sq==S.Rational(1,12):continue
            if near(F,X,Y):geometry(X,Y)
def sterile_test(G,P,Q,new,covered):
   base=[]
   for u in sorted(new,key=lambda t:t.h):
      if not base or u.l>base[-1].h:base.append(u)
   assert len(base)==7
   palette=base+[Box(1)]
   sterile=[]
   for i,A in enumerate(G):
      if i in covered:continue
      C,E=[Z for Z in G if Z is not A][:2]
      m,h=C[0]-A[0],C[1]-A[1]
      q,s=E[0]-A[0],E[1]-A[1]
      det=m*s-q*h
      trials=0
      for a in palette:
         for b in palette:
            u=(1+d2(A,C)-a)/2
            v=(1+d2(A,E)-b)/2
            T=A[0]+(u*s-v*h)/det,A[1]+(v*m-u*q)/det
            ds=d2(A,T)
            if ds.l>1 or ds.h<1:continue
            Z=[d2(T,B) for B in G+[P,Q]]
            if any(t.l>1 for t in Z) or count(palette+Z)>8:continue
            trials+=1
      if trials==0:sterile.append(i)
      stats["centers tested"]+=1
   print('incident and sterile centers',sorted(covered),sterile)
   assert any(d2(G[a],G[b]).h<1 for a,b in combinations(sterile,2))
regular()
print('ordinary anchor visits (possible overlap):',sorted(stats.items()))
assert stats=={'hull':22,'root boxes':5791}
stats.clear()
w=[tuple(S.cancel(t.as_expr().subs(x,2-3*y)) for t in P) for P in H]
for i,j,k in combinations(range(7),3):
 A,B,C=w[i],w[j],w[k]
 det=(A[0]-C[0])*(B[1]-C[1])-(A[1]-C[1])*(B[0]-C[0])
 y0=S.Rational(1,3);y1=S.Rational(1,2)
 nu,de=S.cancel(12*det**2-dist(A,B)*dist(B,C)*dist(C,A)).as_numer_denom()
 T=S.Poly(nu*de,y,domain=S.QQ)
 for f in (3*y-1,1-2*y):
    divisor=S.Poly(f,y,domain=S.QQ)
    while T and not T.rem(divisor):T=T.exquo(divisor)
 assert T.eval(S.Rational(2,5))>0 and T.count_roots(y0,y1)==0
for i,j in pairs:
 assert S.cancel(dist(w[i],w[j])-dist(w[-i%7],w[-j%7]))==0
print('35 circumradius bounds and reflection verified')

def symmetric():
   w=[tuple(S.cancel(t.as_expr().subs(x,2-3*y)) for t in P) for P in H]
   l=[S.cancel(t.as_expr().subs(x,2-3*y)) for t in L]
   a0=[[z,0] for z in dict.fromkeys(l)]
   assert len(a0)==6
   fs=set()
   for i,j in [(0,1),(1,2),(2,3)]:
      a,b=w[i];c,e=w[j]
      P,Q=(a+c)/2,(b+e)/2
      M,N=3*(b-e),c-a
      h=S.cancel(dist(w[i],w[j]))
      r=S.cancel((1/h-S.Rational(1,4))/3)
      Z=a0+[[S.cancel(dist((P,Q),(u,v))+1-h/4),S.cancel(2*(P-u)*M+6*(Q-v)*N)] for l,(u,v) in enumerate(w) if l not in (i,j)]
      chosen=[]
      for aa in range(len(Z)):
         ns=[]
         for bb in chosen:
            u,v=[a-b for a,b in zip(Z[aa],Z[bb])]
            n=S.cancel(u*u-r*v*v).as_numer_denom()[0]
            if not n:break
            ns.append(n)
         else:
            chosen.append(aa)
            fs.update(f for n in ns for f,_ in S.Poly(n,y,domain=S.QQ).factor_list()[1])
            if len(chosen)==8:break
      assert len(chosen)==8
      print('sym',i,j,chosen,len(fs))
   for Y in boxes(fs):
       if Y.h<=S.Rational(1,3) or Y.l>=S.Rational(1,2):continue
       stats["root boxes"]+=1
       geometry(2-3*Y,Y)
symmetric()

print('line search:',sorted(stats.items()))
assert stats=={'centers tested':7,'doubles':5,'hull':17,'paired':2,'root boxes':17}
