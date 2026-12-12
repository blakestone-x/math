import itertools as it
from collections import Counter
import sympy as s
from sympy.polys.polyclasses import ANP
x=s.symbols("x")
K=s.QQ.algebraic_field(s.sqrt(3))
a,z,g=K.one,K.zero,K.unit
u=a/2;v=g/2
E=[(a,z),(-a,z),(u,v),(-u,-v),(u,-v),(-u,v)]
O=[a,3*a]
def sg(L):
 if not L:return 0
 v,w=([s.QQ.zero]*2+L.to_list())[-2:]
 if v==0:return 1 if w>0 else -1
 if w==0:return 1 if v>0 else -1
 p,q=(1 if w>0 else -1),(1 if v>0 else -1)
 if p==q:return p
 C=w*w-3*v*v
 return p*(1 if C>0 else -1)
def add(v,w):return tuple(a+b for a,b in zip(v,w))
def neg(v):return tuple(-x for x in v)
def sub(v,w):return add(v,neg(w))
def scale(v,a):return tuple(a*b for b in v)
def dot(v,w):return sum((a*b for a,b in zip(v,w)),z)
def norm(v):return dot(v,v)
def J(v):return -v[1],v[0]
def candidates():
 for A,B in it.combinations(E,2):
  V=sub(B,A);N=norm(V)
  for R,S in it.product(O,repeat=2):
   h=(R-S+N)/(2*N)
   D=R/N-h*h
   for e in (-1,1):
    yield "two old",add(A,scale(V,h)),scale(J(V),e),D
  V=J(V);N=norm(V)
  for C,R in it.product(E,O):
   h=dot(V,C);D=h*h+N*(R-1)
   for e in (-1,1):
    yield "one old and repeat",scale(V,h/N),scale(V,e*a/N),D
T=Counter();U=[]
for lab,P,Q,D in candidates():
 T[lab+" cases"]+=1
 def spr(r):
  h,k=r
  a,b=sg(h),sg(k)
  if not a:return b if sg(D)>0 else 0
  if not b or a==b:return a
  return a*sg(h*h-k*k*D)
 def R(C):
  V=sub(P,C)
  return norm(V)+D*norm(Q),2*dot(V,Q)
 if sg(D)<0:continue
 T[lab+" real"]+=1
 if spr(sub(R((z,z)),(a,z)))<=0:continue
 T[lab+" outside"]+=1
 if any(spr(d)<=0 or spr(sub((4*a,z),d))<=0 for d in map(R,E)):continue
 T[lab+" physical"]+=1
 U.append((lab,P,Q,D))
print("old incidence",sorted(T.items()),"physical",len(U))
assert not U
from sympy.polys.rings import ring
R,r=ring("r",K)
OO=[R(s)for s in O];EC=[tuple(R(p)for p in A)for A in E]
EP=[(*A,R.one)for A in EC]
D0=1+r*r
def rf(v):return v if isinstance(v,type(r)) else R(v)
def dot(v,w):return sum((a*b for a,b in zip(v,w)),R.zero)
def norm(a):return dot(a,a)
def ds(A,B):
 x,y,d=A;u,v,k=B
 return (k*x-d*u)**2+(k*y-d*v)**2,(d*k)**2
def cr(A,B,r0,D):
 f,g=ds(A,B)
 return D*f-r0*g
def chap(e):
 if e<2:
  k=(a,g)[e];old=O[e]
  P=(D0+k*(1-r*r),2*k*r,D0)
  d=P[2]
  PP=[d*p for p in O]+[2*P[0]+old*d-2*dot(P[:2],T)for T in EC[1:]]
 else:
  P=(R.zero,r,R.one)
  PP=OO+[1+r*r-g*r,1+r*r,1+r*r+g*r]
 return P,PP
def center(P,A,B,C,L0,L1,L2):
 d=P[2]
 b=sub(B,A);c=sub(C,A)
 det=b[0]*c[1]-b[1]*c[0]
 K=2*d*det
 if not K:return None
 p,q=L0-L1,L0-L2
 X=p*c[1]-q*b[1];Y=b[0]*q-c[0]*p
 return X,Y,K
def mate(e,J,labels):
 P,L=chap(e);a,b,*rest=[L[k]for k in labels]
 A,B,*ct=[EC[i]for i in J]
 if not rest:
  det=(B[0]-A[0])*(P[1]-A[1])-(B[1]-A[1])*(P[0]-A[0])
  K=2*det
  assert K
  u,v=a-b,r*r+a-5
  U,V=sub(B,A),sub(P[:2],A)
  Q=(u*V[1]-v*U[1],U[0]*v-V[0]*u,K)
  rems=[cr(Q,EP[J[0]],a,R.one)]
 else:
  C=ct[0];(cc,)=rest
  Q=center(P,A,B,C,a,b,cc)
  assert Q
  rems=[cr(Q,EP[J[0]],a,P[2]),cr(Q,P,R(4),R.one)]
 return P,Q,L,rems
M={};Z=Counter();ID=[]
for e in (0,1,2):
 n=5 if e==2 else 7
 group=list(it.combinations(range(6),2)) if e==2 else [(0,1,2)]
 for J in group:
  for labels in it.product(range(n),repeat=len(J)):
   P,Q,L,rems=mate(e,J,labels);Z[e,'profiles']+=1
   regs=[v for v in rems if v]
   if not regs:
    ID.append((e,J,labels));continue
   H=regs[0]
   for z in regs[1:]:H=H.gcd(z)
   if H.degree()>0:
    H=H.monic();M.setdefault(H,[]).append((e,J,labels))
    Z[e,'ledger']+=1
print("circle/axis mate ledger",sorted(Z.items()),"identity",len(ID),"gcd",len(M),
      "degrees",sorted(Counter(h.degree()for h in M).items()),flush=True)
assert not ID
class Field:
    def __init__(self,h):
        self.h=h
        mod=[s.QQ.convert(x) for x in h.all_coeffs()]
        unit=ANP([s.QQ.one],mod,s.QQ)
        self.el=lambda L:ANP([s.QQ.convert(x) for x in L],mod,s.QQ)*unit
        self.z,self.one,self.v=self.el([]),self.el([1]),self.el([1,0])
        self.intervals=[I for I,e in h.intervals()]
        self.cache={}
    def sign(self,p,i):
        if not p:return 0
        K=tuple(p.to_list()),i
        if K in self.cache:return self.cache[K]
        C=[s.Rational(x) for x in K[0]]
        while True:
            a,b=self.intervals[i]
            A=B=s.Integer(0)
            for c in C:
                V=(A*a,A*b,B*a,B*b)
                A,B=min(V)+c,max(V)+c
            if A>0:self.cache[K]=1;return 1
            if B<0:self.cache[K]=-1;return -1
            assert a<b
            self.intervals[i]=self.h.refine_root(a,b,steps=8)


def splitq(v):
 b,c=([s.QQ.zero,s.QQ.zero]+v.to_list())[-2:]
 return b,c
def conj(H):
 return R.from_dict({e:K.convert(c)-K.convert(b)*g for e,V in H.items() for b,c in [splitq(V)]})
def ratpoly(H):
 return s.Poly.from_dict({e:splitq(c)[1]for e,c in H.items()},x,domain=s.QQ)
polys={}
for H,rows in M.items():
 HC=H*conj(H)
 assert all(not splitq(c)[0]for c in HC.values())
 for h,m in ratpoly(HC).factor_list()[1]:
  h=h.monic()
  polys.setdefault(h,[]).append((H,rows))
print("rational factors",len(polys),flush=True)
def part(Y):
 return tuple(s.Poly.from_dict({e:splitq(c)[i]for e,c in Y.items()},x,domain=s.QQ)for i in (1,0))
cap=Counter();S=[]
for h,rs in sorted(polys.items(),key=lambda w:s.default_sort_key(w[0].as_expr())):
 F=Field(h)
 def ev(Y):
  return tuple(F.el(J.all_coeffs())for J in part(Y))
 roots=[k for k in range(len(F.intervals)) if F.sign(F.v,k)>0]
 def sgp(Y,k):
  A,B=ev(Y)
  a,b=F.sign(A,k),F.sign(B,k)
  if not a:return b
  if not b or a==b:return a
  return a*F.sign(A*A-3*B*B,k)
 for H,rows in rs:
  for k in roots:
   if sgp(H,k):continue
   def sg0(Y):return sgp(rf(Y),k)
   for e,J,labels in rows:
    cap[e,"positive profiles"]+=1
    def sg0(Y):return sgp(rf(Y),k)
    P,Q,L,rems=mate(e,J,labels)
    if sg0(P[2])==0 or sg0(Q[2])==0:continue
    A,B,C=P
    if sg0(A*A+B*B-C*C)<=0:continue
    if not all(sg0(v)>0 and sg0(4*C-v)>0 for v in L):continue
    if any(not sg0(v-w)for v,w in it.combinations(L,2)):continue
    assert all(not sg0(W)for W in rems)
    assert not sg0(cr(Q,P,R(4),R.one))
    cap[e,"outside palettes"]+=1
    extra=[]
    for A in EP:
     U,V=ds(Q,A)
     if sg0(U)<=0 or sg0(4*V-U)<=0:break
     if all(sg0(C*U-V*W)for W in L) and all(sg0(U*y-V*x)for x,y in extra):extra.append((U,V))
    else:
     if len(extra)>7-len(L):continue
     cap[e,"physical"]+=1
     print("physical",e,h.as_expr(),k,J,labels,"extra",len(extra),flush=True)
     S.append((e,h,k,J,labels,len(extra)))
print("exact local checks",sorted(cap.items()),"supports",len(S),flush=True)
assert not S
