import itertools as it
from collections import Counter
import sympy as s
from sympy.polys.polyclasses import ANP
x=s.symbols("x")
K=s.QQ.algebraic_field(s.sqrt(2))
a,z,g=K.one,K.zero,K.unit
u=g/2
E=[(a,z),(-a,z),(u,u),(-u,-u),(u,-u),(-u,u)]
O=[2-g,2*a,2+g]
def sg(L):
 if not L:return 0
 v,w=([s.QQ.zero]*2+L.to_list())[-2:]
 if v==0:return 1 if w>0 else -1
 if w==0:return 1 if v>0 else -1
 p,q=(1 if w>0 else -1),(1 if v>0 else -1)
 if p==q:return p
 C=w*w-2*v*v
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
EC=[tuple(R(p)for p in e)for e in E]
PL=[R(p)for p in O]
quads=[set(x)for x in it.combinations(range(6),4)]
triples=list(it.combinations(range(6),3));T=[]
while quads:
 q=max(triples,key=lambda tri:sum(set(tri)<=X for X in quads))
 T.append(q);quads=[X for X in quads if not set(q)<=X]
def rf(v):return v if isinstance(v,type(r)) else R(v)
def dot(v,w):return sum((a*b for a,b in zip(v,w)),R.zero)
def Qcenter(T,A):
 B,C,D=[EC[i]for i in T]
 U,V=sub(C,B),sub(D,B)
 s0,s1,s2=A
 j,k=(s0-s1)/2,(s0-s2)/2
 M=U[0]*V[1]-U[1]*V[0]
 assert M and M.is_ground
 m=M.get((0,),z)
 return scale((j*V[1]-k*U[1],U[0]*k-V[0]*j),a/m)
M={}
def norm(v):return dot(v,v)
def ds(v,w):return norm(sub(v,w))
Id=0;field=Counter()
for f,ray in enumerate(((z,a),(a+u,u),(a-u,-u))):
 V=sorted({dot(ray,e).get((0,),z)for e in E},key=lambda v:tuple(map(str,v.to_list())))
 P=scale(ray,r)
 PP=PL+[1+norm(P)-2*r*p for p in V]
 assert len(PP)==(6 if f==0 else 7)
 group=(T if f==0 else [(0,1,2)])
 for J0 in group:
  for mask in it.product(range(len(PP)),repeat=3):
   aa,bb,cc=[PP[i]for i in mask]
   Q=Qcenter(J0,(aa,bb,cc))
   G=ds(Q,EC[J0[0]])-aa
   U=ds(Q,P)-4
   field[f,"profiles"]+=1
   if not (G or U):
    Id+=1
    print("identity",f,J0,mask)
    continue
   H=G.gcd(U).monic()
   if H.degree()>0:
    M.setdefault(H,[]).append((f,J0,mask))
    field[f,"ledger"]+=1
print("rational quadratic-circle profiles",sorted(field.items()),"identity",Id,"distinct gcd",len(M),
      "degrees",sorted(Counter(h.degree()for h in M).items()),flush=True)
assert not Id
class Field:
    def __init__(self,h):
        self.h=h
        mod=[s.QQ.convert(x) for x in h.all_coeffs()]
        unit=ANP([s.QQ.one],mod,s.QQ)
        self.el=lambda L:ANP([s.QQ.convert(x) for x in L],mod,s.QQ)*unit
        self.z,self.one,self.v=self.el([]),self.el([1]),self.el([1,0])
        self.add=lambda a,b:a+b
        self.sub=lambda a,b:a-b
        self.mul=lambda a,b:a*b
        self.div=lambda a,b:a/b
        self.is_zero=lambda a:not a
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
  return a*F.sign(A*A-2*B*B,k)
 for H,rows in rs:
  for k in roots:
   if sgp(H,k):continue
   def sg0(Y):return sgp(rf(Y),k)
   for f,J0,mask in rows:
    cap["real profiles"]+=1
    ray=((z,a),(a+u,u),(a-u,-u))[f]
    P=scale(ray,r)
    if sg0(norm(P)-1)<=0:continue
    V=sorted({dot(ray,e).get((0,),z)for e in E},key=lambda v:tuple(map(str,v.to_list())))
    PP=PL+[1+norm(P)-2*r*p for p in V]
    def good(PP):
     return all(sg0(c)>0 and sg0(4-c)>0 for c in PP)
    if not good(PP) or any(not sg0(p-q)for p,q in it.combinations(PP,2)):continue
    cap["outside palette profiles"]+=1
    Q=Qcenter(J0,tuple(PP[i]for i in mask))
    extra=[]
    vals=[ds(Q,A)for A in EC]
    if not good(vals):continue
    for v in vals:
     if all(sg0(v-w)for w in PP+extra):extra.append(v)
    if len(extra)>int(f==0):continue
    cap["physical profiles"]+=1
    known=PP+extra
    limit=7-len(known)
    Cores=[*EC,P,Q]
    def pool():
     yield (R.zero,R.zero)
     for tri in (T if limit else [(0,1,2)]):
      for vals in it.product(known,repeat=3):
       X=Qcenter(tri,vals)
       if not sg0(ds(X,EC[tri[0]])-vals[0]):yield X
    phys=[]
    for X in pool():
     ns=[]
     for A in Cores:
      d=ds(X,A)
      if sg0(d)<=0 or sg0(4-d)<=0:break
      if all(sg0(d-v)for v in known+ns):ns.append(d)
      if len(ns)>limit:break
     else:
      if all(any(sg0(x-y)for x,y in zip(X,Y))for Y in phys):phys.append(X)
    cap["largest pool"]=max(cap["largest pool"],len(phys))
    print("physical",h.as_expr(),k,f,J0,mask,"extra",len(extra),"pool",len(phys),flush=True)
    S.append((h,k,f,J0,mask,len(extra),len(phys)))
    assert len(phys)<9
print("exact radial profile checks",sorted(cap.items()),"supports",len(S),flush=True)
