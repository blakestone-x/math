from itertools import product,combinations
Agrp=[tuple((e*i+j)%4 for i in range(4)) for e in (-1,1) for j in range(4)]
Bgrp=[tuple((i+2*w[i%2]+h*(-1)**(i%2))%4 for i in range(4)) for h in (0,1)for w in product((0,1),repeat=2)]
assert len(set(Bgrp))==8 and all(len(set(g))==4 and (g[2]-g[0])%4==2 and (g[3]-g[1])%4==2 for g in Bgrp)
def images(T):
 return {tuple(sorted(4*a[i//4]+b[i%4]for i in T))for a,b in product(Agrp,Bgrp)}
mixed=[T for T in combinations(range(16),3)if len({i//4 for i in T})>1 and len({i%4 for i in T})>1]
orbits=[T for T in mixed if T==min(images(T))]
assert set().union(*(images(T)for T in orbits))==set(mixed)
print("mixed triples",len(mixed),"orbits",[(T,len(images(T)))for T in orbits],flush=True)
import sympy as s
from functools import lru_cache
from collections import Counter
t=s.symbols('t')
P=lambda f:s.Poly(f,t,domain=s.QQ)
Q=P(1+t*t)
B0=(P(1-t*t),P(2*t))
def rot(x,y):return -y,x
def names(k):
 a,b=B0; r=(a,-b)
 for _ in range(k):r=rot(*r)
 B=[B0,r]
 B +=[(-a,-b)for a,b in B]
 D=[(x-a*Q,y-b*Q)for a,b in ((1,0),(0,1),(-1,0),(0,-1))for x,y in B]
 d=(B[0][0]*B[1][0]+B[0][1]*B[1][1])
 old=[2*Q*Q,2*(Q*Q+d),2*(Q*Q-d)]
 return B,D,old,d
@lru_cache(maxsize=None)
def irr(F):
 return tuple(f.monic()for f,m in F.factor_list()[1])if F and F.total_degree() else ()
def norm(x,y):return x*x+y*y
def cq(D,T):
 A,B,C=[D[i]for i in T]
 (u,v),(w,x)=[tuple(a-b for a,b in zip(e,A))for e in (B,C)]
 U=norm(*B)-norm(*A);V=norm(*C)-norm(*A)
 X,Y,K=U*x-V*v,u*V-w*U,2*(u*x-v*w)
 if not K:return None
 g=X.gcd(Y).gcd(K)
 return X.exquo(g),Y.exquo(g),K.exquo(g),K
L=[];total=Counter()
for k in range(4):
 B,D,Old,d=names(k);cnt=Counter()
 for T in orbits:
  z=cq(D,T)
  if z is None:
   cnt['collinear chart']+=1;continue
  X,Y,K,KR=z
  F=Q*K; R=[norm(x*K-X,y*K-Y)for x,y in D]+[x*K*K for x in Old]
  if any(not x or x==4*F*F for x in R[:16]) or (not X and not Y):
   cnt['identical forbidden']+=1;continue
  vals=list(dict.fromkeys(R))
  if len(vals)<8:
   print("identity palette",k,T,len(vals),flush=True)
   cnt['low identity']+=1;continue
  bad=set(irr(P(t)*P(1-t*t)*Q*KR*d*(d+Q*Q)*(d-Q*Q)*X.gcd(Y)))
  rays=set(q for x,y in combinations(vals[:8],2)for q in irr((x-y).monic())if q not in bad)
  cnt['first factors']+=len(rays)
  for h in sorted(rays,key=lambda h:s.default_sort_key(h.as_expr())):
   if any(not r.rem(h)or not (r-4*F*F).rem(h)for r in R[:16]):continue
   if len({r.rem(h)for r in R})>7:continue
   if not h.count_roots():continue
   cnt['palette factors']+=1
   L.append((k,T,h,B,D,X,Y,K,F,R))
   print("aligned relative phase",k,T,h.as_expr(),flush=True)
 total.update(cnt)
 print("shared axis specialization",k,sorted(cnt.items()),flush=True)
print('totals',sorted(total.items()),flush=True)
assert not total['low identity']
from sympy.polys.polyclasses import ANP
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



phys=Counter()
for k,T,h,B,D,X,Y,K,H,R in L:
 F=Field(h)
 def ev(z):return F.el(z.all_coeffs())
 one,zero=F.one,F.z
 den=ev(H)
 q=(-ev(X)/den,-ev(Y)/den)
 B0=[tuple(ev(x)/ev(Q)for x in b)for b in B]
 anchors=[(one,zero),(zero,one),(-one,zero),(zero,-one)]+[(a+q[0],b+q[1])for a,b in B0]
 def dist(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
 old={dist(a,b)for a,b in combinations(anchors,2)if dist(a,b)!=4*one}
 assert len(old)<=7
 for i in range(len(F.intervals)):
  def sign(x):return F.sign(x,i)
  if any(sign(t)<=0 or sign(4*one-t)<=0 for t in old):continue
  print("shared-axis physical",k,T,h.as_expr(),i,"palette",len(old),flush=True)
  phys[len(old)]+=1
print("shared-axis physical summary",sorted(phys.items()),flush=True)
assert not phys
