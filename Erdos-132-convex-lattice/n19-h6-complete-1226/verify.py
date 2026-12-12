"""Six strict hull vertices, five hull d-pairs, three diameters. SymPy 1.14."""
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
def hull(x,y):
    k=x*x+3*y*y
    p=k+1-2*x
    q=k+1-x-3*y
    g=k-1
    h=S.Rational(1,2)
    return [(S.Integer(1),S.Integer(0)),(x,y),(h,h),(g*(x-1)/p,g*y/p),(S.Integer(0),S.Integer(0)),(g*(x-h)/q,g*(y-h)/q)]
from sympy.polys.fields import field
K,X0,Y0=field('x,y',S.QQ)
H=[(K(u),K(v)) for u,v in hull(X0,Y0)]
sides=[dist(H[i],H[(i+1)%6]) for i in range(6)]

def junction(j):
   a,b=H[j]
   c,d=H[(j+1)%6]
   P,Q=(a+c)/2,(b+d)/2
   M,N=3*(b-d),c-a
   r=(1/sides[j]-S.Rational(1,4))/3
   L=[(z,0) for z in sides+[dist(H[3],H[5])]]
   for i,(u,v) in enumerate(H):
       if i not in (j,(j+1)%6):
           L.append(((dist((P,Q),(u,v))+1-sides[j]/4),(2*(P-u)*M+6*(Q-v)*N)))
   return L,r
def rank(edges):
   a=list(range(11))
   for i,j in edges:
      r=a[i]
      a=[a[j] if t==r else t for t in a]
   return 11-len(set(a))
def equations(j):
   L,r=junction(j)
   out=defaultdict(set)
   for i,b in combinations(range(11),2):
      u=(L[i][0]-L[b][0]);v=(L[i][1]-L[b][1])
      n=(u*u-r*v*v if v else u).numer.as_expr()
      if n==0: out[0].add((i,b));continue
      for poly,e in S.factor_list(n,x,y)[1]:
         out[poly].add((i,b))
   return out

# Excluded factors, all nonzero by geometry and mask.
blocked=[g,k-x-y,k-2*x,k-x-3*y,k-3*x-3*y+2,x+y-1,2*y-1,x-y-1,x,y,x-y,p,q]
def canon(f):
    return S.Poly(f,x,y,domain=S.QQ).monic().as_expr()
blocked={canon(f) for f in blocked}
def cleaned(j):
   E=equations(j)
   return {f:e for f,e in E.items() if not f or canon(f) not in blocked}
def factors(E):
   hull=[f for f,e in E.items() if f and any(b<7 for a,b in e)]
   ng={}
   for t in range(7,11):
       ng[t]=[f for f,e in E.items() if f and any(b==t and a<7 for a,b in e)]
   return hull,ng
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

exception=x**4-4*x**3+6*x**2*y**2+3*x**2-12*x*y**2+x+9*y**4-3*y**2+3*y-1
def anchors(j,E):
   hu,ng=factors(E)
   chosen=7 if j==2 else 8
   ident=E.get(0,set())
   assert all(b>=7 and not (a<7 and b==chosen) for a,b in ident)
   A=set(hu+ng[chosen])
   high={f for f in A if rank(E[f]|ident)>=4}
   assert high=={0:{x-3*y,exception},2:set(),3:{x-3*y}}[j]
   return A-high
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
def geometry(X,Y,j):
   k=X*X+3*Y*Y
   p=k+1-2*X
   q=k+1-X-3*Y
   if X.h<=0 or Y.h<=0 or (X-Y).h<=0 or k.h<=1 or p.l>=1 or q.l>=1:return
   if (X+Y).h<=1 or (X-Y).l>=1 or Y.l>=S.Rational(1,2) or (k-X-Y).l>=0:return
   H=[(box(u),box(v)*Box(3).sqrt()) for u,v in hull(X,Y)]
   L=[d2(H[i],H[(i+1)%6]) for i in range(6)]+[d2(H[3],H[5])]
   if any(u.l>=1 for u in L):return
   def turn(A,C,E):
      return (C[0]-A[0])*(E[1]-A[1])-(C[1]-A[1])*(E[0]-A[0])
   if any(turn(A,C,E).h<=0 for A,C,E in combinations(H,3)):return
   assert all(u.l>0 for u in L)
   J=[unit(H[i],H[(i+1)%6],1) for i in range(6)]
   R=[[d2(J[i],H[m]) for m in range(6) if m not in (i,(i+1)%6)] for i in range(6)]
   if any(u.l>=1 for u in R[j]) or count(L+R[j])>7:return
   firsts.append(j)
   for i in range(6):
      if i==j:continue
      known=L+R[j]+R[i]+[d2(J[i],J[j])]
      if any(z.l>=1 for z in known) or count(known)>7:continue
      pairs.append((j,i))
      spoke(H,J,i,j,known)
firsts=[];pairs=[];checks=[]

def spoke(H,J,i,j,known):
   base=[]
   for a in sorted(known,key=lambda s:s.h):
      if not base or a.l>base[-1].h:
          base.append(a)
   assert len(base) in (6,7)
   palette=base+[Box(1)]
   def solve(P,C,E,u,v):
      m,h=C[0]-P[0],C[1]-P[1]
      q,s=E[0]-P[0],E[1]-P[1]
      det=m*s-q*h
      return P[0]+(u*s-v*h)/det,P[1]+(v*m-u*q)/det
   def trials(A):
      other=[P for P in H if P is not A]
      if len(base)==6:
         for P,C,E in combinations(other[:4],3):
             yield solve(P,C,E,d2(P,C)/2,d2(P,E)/2)
      for C,E in combinations(other[:4 if len(base)==6 else 2],2):
         for a in palette:
            for b in palette:
               u=(1+d2(A,C)-a)/2
               v=(1+d2(A,E)-b)/2
               yield solve(A,C,E,u,v)
   def survives(A,Q):
      ds=d2(A,Q)
      if ds.l>1 or ds.h<1:return False
      ds=[d2(Q,P) for P in H+[J[i],J[j]]]
      if any(t.l>1 for t in ds):return False
      return count(ds+palette)<=8
   for u,A in enumerate(H):
      if u in [i,(i+1)%6,j,(j+1)%6]:continue
      n=sum(survives(A,Q) for Q in trials(A))
      checks.append((len(base),n))
      if n==0:return
   raise AssertionError('no uncovered center excluded')

def quartic():
   f=exception
   h=S.expand(f.subs({x:(x+3*y)/2,y:(x-y)/2},simultaneous=True))
   print('quartic: x,y box counts',len(boxes(result(f,h,x))),len(boxes(result(f,h,y))))
   for X in boxes(result(f,h,x)):
      for Y in boxes(result(f,h,y)):
         if near(f,X,Y) and near(h,X,Y):geometry(X,Y,0)
def sym(j,cross):
   # x=3y. First four hull radii, three first-junction radii, one extra.
   def sub(t):return S.cancel(K(t).as_expr().subs(x,3*y))
   L,r=junction(j)
   r=sub(r)
   M=[(sub(L[i][0]),sub(L[i][1]),0) for i in [0,2,3,6]+([7,8,10] if j==0 else [7,9,10])]
   if cross:
       N,s=junction(3)
       s=sub(s)
       M.append((sub(N[7][0]),0,sub(N[7][1])))
   else:
       a,b=H[j]
       c,d=H[j+1]
       U=sub((a+c-3*(b+d))/2)
       V=sub(3*(b-d)-3*(c-a))
       M.append((U**2+r*V**2,2*U*V,0))
       s=0
   fs=set()
   for A,B in combinations(M,2):
       u,v,w=[a-b for a,b in zip(A,B)]
       t=S.cancel((u*u+r*v*v-s*w*w)**2-4*r*u*u*v*v if w else u*u-r*v*v)
       assert t!=0,(j,A,B)
       fs.update(f for f,e in S.Poly(t.as_numer_denom()[0],y).factor_list()[1])
   print('sym',j,cross,len(fs),len(boxes(fs)))
   for T in boxes(fs):
       if T.sq!=S.Rational(1,12):geometry(T*3,T,j)
def regular(j):
   E=cleaned(j)
   A=anchors(j,E)
   n=0
   for F in sorted(A,key=S.default_sort_key):
      xs=boxes(filtered(E,F,x))
      ys=boxes(filtered(E,F,y))
      n+=len(xs)*len(ys)
      for X in xs:
         for Y in ys:
            if X.sq==S.Rational(3,4) and Y.sq==S.Rational(1,12):continue
            if near(F,X,Y):geometry(X,Y,j)
   print('J',j,'low-rank anchors / Cartesian boxes:',len(A),n)

def report():
   from collections import Counter
   print('one- and two-junction visits:',len(firsts),len(pairs),
         'further-contact tests (rank,survivors):',sorted(Counter(checks).items()))
   firsts.clear();pairs.clear();checks.clear()
for j in (0,2,3):
   regular(j)
   report()
quartic();report()
sym(0,False);report()
sym(3,False);report()
sym(0,True);report()
print('All visits excluded.')

