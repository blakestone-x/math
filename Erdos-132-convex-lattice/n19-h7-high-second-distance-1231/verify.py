"""Seven active hull vertices: e >= 6. Python 3, SymPy 1.14."""
from itertools import product,combinations
from collections import defaultdict,Counter
V=tuple(range(7))
P=list(combinations(V,2))
def crosses(p,q):
    i,j=p;k,l=q
    return i<k<j<l or k<i<l<j
def diag(p,q):
    i,j,k,l=sorted(p+q)
    return (i,k),(j,l)
def trans(p,r,f):
    return tuple(sorted(((u*f+r)%7 for u in p)))
def graph(M,r,f):return tuple(sorted(trans(p,r,f) for p in M))
def iso(M):
    return min(graph(M,r,f) for r,f in product(V,(1,-1)))
def pairs(Z):
    return tuple(combinations(Z,2))
def gen():
    rows=defaultdict(list)
    for m in range(4,8):
        for G in combinations(P,m):
            if any(not 1<=sum(i in p for p in G)<=3 for i in V):continue
            if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(G,2)):continue
            if iso(G)!=G:continue
            Aut=[(r,f) for r,f in product(V,(1,-1)) if graph(G,r,f)==G]
            choices=[p for p in P if p not in G and all(set(p)&set(q) or crosses(p,q) or all(d in G for d in diag(p,q)) for q in G)]
            for e in range(6,len(choices)+1):
                for M in combinations(choices,e):
                    if any(not set(p)&set(q) and not crosses(p,q) and not any(d in G for d in diag(p,q)) for p,q in combinations(M,2)):continue
                    if any(graph(M,r,f)<M for r,f in Aut):continue
                    rows[m,e].append((G,M))
    return rows
rows=gen()
assert set(rows)=={(4,6),(5,6),(6,6),(7,6),(7,7)}
for key in sorted(rows):
    assert len(rows[key])==1
    print(key,rows[key][0])
import sympy as S
from itertools import combinations
from collections import defaultdict,Counter
t=S.symbols('t')
x=(t*t-3)/6
def hull(t):
    x=(t*t-3)/6
    return [(S.Integer(1),-x),(S.Integer(1),x),((-1+3*x)/2,(1+x)/2),((-1-3*x)/2,(1-x)/2),
            (1-t,0),((-1-3*x)/2,(-1+x)/2),((-1+3*x)/2,(-1-x)/2)]
H=hull(t)
D=3*(1+x)**2
d=3+9*x*x
def dist(a,b):
   return S.factor((a[0]-b[0])**2+3*(a[1]-b[1])**2)
lower={p:dist(H[p[0]],H[p[1]]) for p in combinations(range(7),2) if S.expand(dist(H[p[0]],H[p[1]])-d)!=0 and S.expand(dist(H[p[0]],H[p[1]])-D)!=0}
G5,M5=rows[5,6][0]
assert set(lower)==set(P)-set(G5+M5)
assert all(S.expand(dist(H[i],H[j])-D)==0 for i,j in G5)
assert all(S.expand(dist(H[i],H[j])-d)==0 for i,j in M5)
assert len(lower)==10 and len(set(lower.values()))==4

# Strict circumradius inequality at every t in (sqrt(3),3).
for A,B,C in combinations(H,3):
 det=(A[0]-C[0])*(B[1]-C[1])-(A[1]-C[1])*(B[0]-C[0])
 T=S.Poly(12*det**2*d-dist(A,B)*dist(B,C)*dist(C,A),t,domain=S.QQ)
 assert not T.is_zero
 for f in (t*t-3,3-t):
    divisor=S.Poly(f,t,domain=S.QQ)
    while not T.rem(divisor):T=T.exquo(divisor)
 assert T.eval(2)>0 and T.count_roots(S.Rational(1732,1000),3)==0
print('35 circumradius bounds pass')

def jf(j):
   a,b=H[j]
   c,e=H[(j+1)%7]
   P,Q=(a+c)/2,(b+e)/2
   M,N=3*(b-e),c-a
   h=dist((a,b),(c,e))
   r=(d/h-S.Rational(1,4))/3
   L=[(z,0) for z in dict.fromkeys(lower.values())]
   for i,(u,v) in enumerate(H):
      if i not in (j,(j+1)%7):
         L.append((S.factor(dist((P,Q),(u,v))+d-h/4),S.factor(2*(P-u)*M+6*(Q-v)*N)))
   # Also include squared distance to reflected junction.
   return L,r,(12*(Q**2+r*N**2),24*Q*N)
def pair(i,j):
   A,r,m=jf(i)
   B,s,_=jf(j)
   L=[(u,v,0) for u,v in A]+[(u,0,v) for u,v in B[4:]]
   if (i+j)%7==0:L.append((*m,0))
   chosen=[]
   by=set()
   for a in range(len(L)):
      vals=[]
      for b in chosen:
         u,v,w=[e-f for e,f in zip(L[a],L[b])]
         if not w:n=u*u-r*v*v
         elif not v:n=u*u-s*w*w
         else:n=(u*u+r*v*v-s*w*w)**2-4*r*u*u*v*v
         n=S.cancel(n).as_numer_denom()[0]
         if not n:break
         vals.append(n)
      else:
         chosen.append(a)
         for n in vals:
            for f,e in S.factor_list(n,t)[1]:by.add(f)
         if len(chosen)==8:break
   assert len(chosen)==8
   print("J pairs",i,j,"slots",chosen,"factors",len(by))
   return by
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



def geom(H,d2u):
   def junction(i):
      A,C=H[i],H[(i+1)%7]
      r=(d2u/d2(A,C)-Box(1)/4).sqrt()
      return (A[0]+C[0])/2-r*(C[1]-A[1]),(A[1]+C[1])/2+r*(C[0]-A[0])
   L=[d2(H[i],H[j]) for i,j in lower]
   if any(v.l>=d2u.h for v in L):return
   assert all(v.l>0 for v in L)
   J=[junction(i) for i in range(7)]
   R=[[d2(J[i],H[a]) for a in range(7) if a not in (i,(i+1)%7)] for i in range(7)]
   for i,j in combinations(range(7),2):
      vals=L+R[i]+R[j]+[d2(J[i],J[j])]
      if any(v.l>=d2u.h for v in vals) or count(vals)>7:continue
      stats[count(vals),spoke(H,J,i,j,vals,d2u)]+=1
stats=Counter()
def run5():
 n=0
 fs=set()
 for i,j in [(1,6),(2,5),(1,2),(1,5),(0,1),(0,2),(3,0)]:
    fs.update(pair(i,j))
 print('m5 total factors',len(fs))
 for f in fs:
   if f in [t*t-3,t-3]:continue
   for (a,b),k in S.Poly(f,t,domain=S.ZZ).intervals(inf=S.Rational(17,10),sup=3,eps=S.Rational(1,10**30)):
      T=Box(a,b)
      if (T*T).h<=3:continue
      n+=1
      G=[(box(u),box(v)*Box(3).sqrt()) for u,v in hull(T)]
      geom(G,3+9*((T*T-3)/6)**2)
 print('m5 root visits',n,'paired visits by ranks / reason',sorted(stats.items()))

def spoke(H,J,i,j,known,d):
   base=[]
   for a in sorted(known,key=lambda s:s.h):
      if not base or a.l>base[-1].h:
          base.append(a)
   assert len(base) in (6,7)
   palette=base+[d]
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
               u=(d+d2(A,C)-a)/2
               v=(d+d2(A,E)-b)/2
               yield solve(A,C,E,u,v)
   def survives(A,Q):
      ds=d2(A,Q)
      if ds.l>d.h or ds.h<d.l:return False
      ds=[d2(Q,P) for P in H+[J[i],J[j]]]
      if any(t.l>d.h for t in ds):return False
      return count(ds+palette)<=8
   sterile=[]
   for u,A in enumerate(H):
      if u in [i,(i+1)%7,j,(j+1)%7]:continue
      n=sum(survives(A,Q) for Q in trials(A))
      if n==0:
         if u==4:return 'four'
         sterile.append(u)
      if any(d2(H[a],H[b]).h<d.l for a,b in combinations(sterile,2)):return "cover"
   raise AssertionError('unresolved pair')

run5()
def run6():
 Pairs=list(combinations(range(7),2))
 P=S.Poly(256*t**8-320*t**6+96*t**4-8*t**2+1,t)
 for (l,h),m in P.intervals(inf=S.Rational(1,2),sup=1,eps=S.Rational(1,10**30)):
    z=Box(l,h)
    R=(4*z*z-1).sqrt()
    a=1/(2*z*R)
    b=R/(4*z*z)
    if a.l>=1 or b.l>=1:continue
    d=(a*R**2)**2
    v=(Box(1),Box(0))
    G=[(Box(0),Box(0)),v]
    for u in (a,b,a,b,a):
       c=u*u/2-1
       s=u*(1-u*u/4).sqrt()
       v=c*v[0]-s*v[1],s*v[0]+c*v[1]
       G.append((G[-1][0]+v[0],G[-1][1]+v[1]))
    H=[G[i] for i in (1,3,5,0,2,4,6)]
    G6,M6=rows[6,6][0]
    L=[d2(H[i],H[j]) for i,j in Pairs if (i,j) not in G6+M6]
    assert len(L)==9 and all(v.h<d.l for v in L)
    seen=[]
    for i,j in combinations(range(7),2):
       A,C=H[i],H[j]
       for side in [1,-1]:
          r=(d/d2(A,C)-Box(1)/4).sqrt()*side
          Q=(A[0]+C[0])/2-r*(C[1]-A[1]),(A[1]+C[1])/2+r*(C[0]-A[0])
          Z=[d2(Q,H[k]) for k in range(7) if k not in (i,j)]
          if any(a.l>=d.h for a in Z) or count(L+Z)>7:continue
          seen.append((i,j,side))
    print("m6 possible junctions",seen)
    assert len(seen)<2
run6()
def heptagon():
    t=S.symbols('t')
    br=S.Poly(t**3+t**2-2*t-1,t).intervals(inf=1,sup=2,eps=S.Rational(1,10**30))
    assert len(br)==1
    a=Box(*br[0][0])
    h=(a*a-(a+1)**2/4).sqrt()
    k=(a*a-1)/2
    l=(a*a-a**4/4).sqrt()
    G=[(-a/2,h),(-Box(1)/2,Box(0)),(Box(1)/2,Box(0)),(a/2,h),(k,l),(-k,l)]
    y=(h*h+a*a/4-Box(1)/4)/(2*h)
    center=(Box(0),y)
    radius=(y*y+Box(1)/4).sqrt()
    missing=(Box(0),y-radius)
    G.insert(2,missing)
    J=[unit(G[i],G[(i+1)%7],1) for i in range(7)]
    known=[d2(G[0],G[1])]+[d2(J[0],V) for V in G[2:]]+[d2(J[0],V) for V in J[1:]]
    assert count(known)==7 and all(0<v.l and v.h<1 for v in known)
    base=[]
    for a in sorted(known,key=lambda s:s.h):
        if not base or a.l>base[-1].h:base.append(a)
    A,C,E=G[:3]
    m,h=C[0]-A[0],C[1]-A[1]
    q,s=E[0]-A[0],E[1]-A[1]
    det=m*s-q*h
    for a,b,c in product(base,repeat=3):
       u=(a+d2(A,C)-b)/2
       v=(a+d2(A,E)-c)/2
       Q=A[0]+(u*s-v*h)/det,A[1]+(v*m-u*q)/det
       ds=d2(A,Q)
       if ds.l>a.h or ds.h<a.l:continue
       Z=[d2(P,Q) for P in G+J]
       if any(z.l>=1 for z in Z) or count(base+Z)>7:continue
       raise AssertionError('heptagon extension')
    print('regular heptagon: all 343 trials excluded')
heptagon()

