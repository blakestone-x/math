#!/usr/bin/env python3
import sympy as s,itertools,collections
t=s.symbols('t')
A=1+t*t
c=(1-t*t)/A;d=2*t/A;r=2*c*c-1
E=((s.Integer(1),s.Integer(0)),(s.Integer(-1),s.Integer(0)),(c,d),(-c,-d),(c,-d),(-c,d))
# D2 actions on the ordered six anchors
G=[(0,1,2,3,4,5),(1,0,3,2,5,4),(0,1,4,5,2,3),(1,0,5,4,3,2)]
T=[I for I in itertools.combinations(range(6),3)
   if I==min(tuple(sorted(g[i] for i in I))for g in G)]
old=[2+2*c,2-2*c,2+2*r,2-2*r]
def d2(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
def make(I,R):
 p,q,w=[E[i]for i in I]
 a,b=[2*(x-y)for x,y in zip(q,p)]
 c,d=[2*(x-y)for x,y in zip(w,p)]
 x,y=R[0]-R[1],R[0]-R[2]
 det=s.cancel(a*d-b*c)
 return (s.cancel((x*d-b*y)/det),s.cancel((a*y-x*c)/det))
assert len(T)==6
print("triple orbits",T,"total pins",len(T)*4**3,flush=True)
F={};generic=[]
for I in T:
 for R in itertools.product(old,repeat=3):
  P=make(I,R)
  q=s.cancel(d2(P,E[I[0]])-R[0]).as_numer_denom()[0]
  if not q:
   n=s.factor(d2(P,(0,0))-1)
   generic.append((P,n))
   continue
  p=s.Poly(q,t,domain=s.QQ)
  for h,e in p.factor_list()[1]:
   h=h.monic()
   F.setdefault(h,set()).add(P)
print("generics",len(generic),"distinct",len(set(generic)),flush=True)
for P,n in sorted(set(generic),key=s.default_sort_key):
 if n!=0:
  assert P in [(s.Integer(1),s.cancel(2*d)),(s.cancel(1+2*c),s.Integer(0)),(s.cancel(1-2*c),s.Integer(0))]
  print(P,n,flush=True)
assert len(generic)==13 and len(set(generic))==9
G0={h:P for h,P in F.items() if h.as_expr() not in (t,t-1,t*t+2*t-1,t*t-s.Rational(1,3)) and h.count_roots(0,1)}
assert (len(F),len(G0),sum(map(len,G0.values())))==(114,89,215)
print("polys",len(F),"finite factors",len(G0),"profile points",sum(map(len,G0.values())),
      "degrees",sorted(collections.Counter(h.degree()for h in G0).items()),flush=True)

from sympy.polys.polyclasses import ANP
class Field:
    def __init__(self,h):
        self.h=h
        mod=[s.QQ.convert(x) for x in h.all_coeffs()]
        self.el=lambda L:ANP([s.QQ.convert(x) for x in L],mod,s.QQ)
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


out=[];stats=collections.Counter()
for h,pins in sorted(G0.items(),key=lambda f:s.default_sort_key(f[0].as_expr())):
 Fh=Field(h);V,O,Z=Fh.v,Fh.one,Fh.z
 def calc(f):
  def ev(P):
   p=s.Poly(P,t,domain=s.QQ)
   return Fh.el(p.all_coeffs())
  a,b=s.fraction(s.cancel(f))
  return ev(a)/ev(b)
 cc,dd=calc(c),calc(d)
 if not cc or not dd:continue
 R=[k for k in range(len(Fh.intervals)) if Fh.sign(V,k)>0 and Fh.sign(O-V,k)>0]
 if not R:continue
 E1=((O,Z),(-O,Z),(cc,dd),(-cc,-dd),(cc,-dd),(-cc,dd))
 known={tuple(calc(w).to_list()) for w in old}
 # keep exact point identities in the same field
 for xy in sorted(pins,key=s.default_sort_key):
  P=tuple(calc(x)for x in xy)
  ro=[d2(P,Q) for Q in E1]
  new={tuple(x.to_list())for x in ro}-known
  if len(new)>3:continue
  outroot=[k for k in R if Fh.sign(d2(P,(Z,Z))-O,k)>0
            and all(Fh.sign(r,k)>0 and Fh.sign(4*O-r,k)>0 for r in ro)]
  if not outroot:continue
  print("outside",h.as_expr(),xy,"new",len(new),"embeddings",outroot,flush=True)
  stats[len(new)]+=len(outroot)
  out.append((h,Fh,E1,P,outroot,known,new))
assert stats=={1:2,3:1}
print("outside histogram",sorted(stats.items()),flush=True)

def key(q):return tuple(q.to_list())
def pkey(P):return tuple(map(key,P))
nomate=[]
for h,F,E,P,R,oldkeys,new in out:
 O,Z=F.one,F.z
 known={key(d2(w,z)):d2(w,z) for w,z in itertools.combinations(E+(P,),2) if d2(w,z)!=4*O}
 assert len(known) in (5,7)
 knownkeys=set(known)
 def locate(T,rad):
  A,B,C=T;r,s,t=rad
  x,y=[2*(u-v)for u,v in zip(B,A)]
  a,b=[2*(u-v)for u,v in zip(C,A)]
  r1=r-s;r2=r-t
  det=x*b-y*a
  X,Y=(r1*b-y*r2)/det,(x*r2-r1*a)/det
  return X,Y
 Qs={}
 visited=set()
 def tryq(Q):
  if d2(P,Q)!=4*O:return
  k=pkey(Q)
  if k in visited:return
  visited.add(k)
  ds=[d2(Q,A) for A in E]
  total=knownkeys|{key(a)for a in ds}
  if len(total)>7:return
  rr=[i for i in R if all(F.sign(a,i)>0 and F.sign(4*O-a,i)>0 for a in ds)]
  if rr:Qs[k]=Q,rr,len(total)
 for T in itertools.combinations(E,3):
  for r in itertools.product(known.values(),repeat=3):
   Q=locate(T,r)
   if d2(Q,T[0])==r[0]:tryq(Q)
 if len(known)==5:
  assert not P[0] # all candidate Ps in this case are vertical
  V=[E[0],E[2],E[4]]
  for k in range(3):
   i,j=[x for x in range(3) if x!=k]
   for e in (-1,1):
    a,b=[x+e*y for x,y in zip(V[i],V[j])]
    r,s0=V[k]
    det=a*s0-b*r
    if not det:continue
    for x,y in itertools.permutations(known.values(),2):
     z=(y-x)/4
     Q=(-b*z/det,a*z/det)
     if d2(Q,V[k])==x:tryq(Q)
  for z in (-1,1):tryq((Z,P[1]+2*z))
 print("mate test",h.as_expr(),"known",len(known),"tested",len(visited),"mates",len(Qs),flush=True)
 for Q,i,k in Qs.values():
  print("mate",pkey(Q),i,"nondiameter",k,flush=True)
 nomate.extend((h,F,E,P,Q,i,k)for Q,i,k in Qs.values())
assert not nomate
print("mate occurrences",len(nomate),flush=True)
