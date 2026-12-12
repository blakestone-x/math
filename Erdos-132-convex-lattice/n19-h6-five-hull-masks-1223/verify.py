"""Five hull d-pairs: masks and P6 exclusion. Python 3, SymPy 1.14."""
from itertools import combinations, product
from collections import Counter

def graph_check():
    V = range(6)
    pairs = list(combinations(V, 2))
    def crosses(a, b):
        i,j = a
        k,l = b
        return i < k < j < l or k < i < l < j
    from collections import defaultdict
    stats=Counter()
    examples = defaultdict(list)
    def diag(p,q):
        i,j,k,l=sorted(p+q)
        return (i,k),(j,l)
    for m in range(3,6):
        for G in combinations(pairs,m):
            adj = [set() for i in V]
            for a,b in G:
                adj[a].add(b)
                adj[b].add(a)
            if not all(1 <= len(a) <= 2 for a in adj):
                continue
            if not all(set(a)&set(b) or crosses(a,b) for a,b in combinations(G,2)):
                continue
            for e in (5,):
                for M in combinations([p for p in pairs if p not in G],e):
                    if any(not set(a)&set(b) and not crosses(a,b) and not all(p in G for p in diag(a,b)) for a,b in product(G,M)):continue
                    if any(not set(a)&set(b) and not crosses(a,b) and not any(p in G for p in diag(a,b)) for a,b in combinations(M,2)):continue
                    isvalid=True
                    for u in V:
                        fan = [tuple(sorted((u,(u+i)%6))) for i in range(1,6)]
                        fan = [p for p in fan if p in G+M]
                        if any(p in M for p in fan[1:-1]):isvalid=False;break
                    if not isvalid:continue
                    stats[m,e]+=1
                    examples[m,e].append((G,M))
    G0=((0,3),(1,4),(2,5))
    M0=((0,2),(0,4),(1,3),(1,5),(2,4))
    G5=((0,2),(0,3),(1,3),(1,4),(2,5))
    M5=((0,4),(1,2),(1,5),(2,4),(3,5))
    assert stats=={(3,5):6,(4,5):6,(5,5):6}
    for G,M in [(G0,M0),(G0+((3,5),),M0),(G5,M5)]:
        def rotate(F,a):
            return tuple(sorted(tuple(sorted(((i+a)%6,(j+a)%6))) for i,j in F))
        assert set(examples[len(G),5])=={(rotate(G,a),rotate(M,a)) for a in V}
    print('diameter count/hull d-count, labelled masks:', sorted(stats.items()))
graph_check()
import sympy as S
from itertools import combinations,product
b=S.symbols('b')
f=S.Poly(7*b**6-147*b**4+770*b**2+13,b)
t=S.symbols('t')
g0=t**2-(t+1)**2/4
l0=t**2-t**4/4
w0=((t+t**2-1)/2)**2+g0+l0-1
assert S.expand(w0**2-4*g0*l0-(t-1)*(t*t+t+1)*(t**3+t*t-2*t-1))==0
gro=S.groebner([t**3+t*t-2*t-1,4*(t*t-t)*g0*b*b+(t*t-t)-4],t,b,order='lex',domain=S.QQ)
assert gro.reduce(419*t+133*b**4-1484*b*b+730)[1]==0
assert gro.reduce(f.as_expr())[1]==0
assert f.is_irreducible
K=S.QQ.alg_field_from_poly(f)
B=K.unit
O=K.zero
I=K.one
D=(1484*B**2-133*B**4-730)/419
g=D**2-(D+1)**2/4
k=(D**2-1)/2
l=((D/2+k)**2+g+D**2-D**4/4-1)/(2*g)
assert D**3+D**2-2*D-1==O
assert g*l**2==D**2-D**4/4
assert 4*(D**2-D)*g*B**2==4-D**2+D
H=[(-D/2,I),(-I/2,O),(I/2,O),(D/2,I),(k,l),(-k,l)]
def dist(P,Q):return (P[0]-Q[0])**2+g*(P[1]-Q[1])**2
assert {dist(A,C) for A,C in combinations(H,2)}=={I,D**2,D**2-D}
def junction(i):
    a,u=H[i];c,v=H[(i+1)%6]
    return (a+c)/2-g*B*(v-u),(u+v)/2+B*(c-a)
def solve(P,Q,R,x,y):
    # squared distances to P,Q,R equal 1,x,y
    a,u=Q[0]-P[0],g*(Q[1]-P[1])
    c,v=R[0]-P[0],g*(R[1]-P[1])
    e=(I+dist(P,Q)-x)/2
    z=(I+dist(P,R)-y)/2
    w=a*v-c*u
    return P[0]+(e*v-z*u)/w,P[1]+(a*z-c*e)/w
for j in [0,3]:
 J=junction(j)
 base={dist(P,Q) for P,Q in combinations(H+[J],2)}-{I,D**2}
 assert len(base)==4
 n=0
 for i,A in enumerate(H):
    for C,E in combinations([P for P in H if P!=A],2):
        for x,y in product(base,repeat=2):
            if x==y:continue
            Q=solve(A,C,E,x,y)
            if dist(A,Q)!=I:continue
            rad={dist(P,Q) for P in H}
            if len(rad)!=6:continue
            if O in rad or D**2 in rad:continue
            if len((rad | base | {dist(Q,J)}) - {I})>7:continue
            print(i);n+=1
 print('generic',j,n)
 assert n==0
from math import isqrt
from functools import lru_cache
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
def lower(J,j,G):
    return [d2(G[0],G[1])]+[d2(J,P) for i,P in enumerate(G) if i not in (j,j+1)]
def boxes():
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
    J=[unit(G[i],G[(i+1)%6],1) for i in range(6)]
    for j in [0,3]:
        chosen=[]
        known=lower(J[j],j,G)
        assert count(known)==4 and all(v.l>0 and v.h<1 for v in known)
        for i,A in enumerate(G):
            axial=[tuple(x+(z-x)/radius for x,z in zip(A,center))]
            axial+=[unit(A,missing,v) for v in (-1,1)]
            for r,Q in enumerate(axial):
                added=[d2(P,Q) for m,P in enumerate(G) if m!=i]+[d2(J[j],Q)]
                if any(x.l>=1 for x in added):continue
                if count(known+added)>7:continue
                chosen.append((i,r))
        print('axial',j,chosen)
        assert len(chosen)<=2
    known=[d2(G[0],G[1]), d2(J[1],G[0]), d2(J[1],G[4]), d2(J[4],G[0]), d2(J[4],G[1]), d2(J[1],J[4])]
    assert all(v.l>0 and v.h<1 for v in known) and count(known)==6
    # Any two old distances from a candidate give a unique point.
    trials=0;left=0
    for i,A in enumerate(G):
        for C,E in combinations([P for m,P in enumerate(G) if m!=i],2):
            m,h=C[0]-A[0],C[1]-A[1]
            q,s=E[0]-A[0],E[1]-A[1]
            det=m*s-q*h
            for x,y in product(known,repeat=2):
                trials+=1
                u=(1+d2(A,C)-x)/2
                v=(1+d2(A,E)-y)/2
                Q=A[0]+(u*s-v*h)/det,A[1]+(v*m-u*q)/det
                ds=d2(A,Q)
                if ds.l>1 or ds.h<1:continue
                add=[d2(P,Q) for m,P in enumerate(G) if m!=i]+[d2(P,Q) for P in (J[1],J[4])]
                if any(x.l>=1 for x in add) or count(known+add)>7:continue
                left+=1
    print('both special junctions:',trials,left)
    assert left==0
boxes()
