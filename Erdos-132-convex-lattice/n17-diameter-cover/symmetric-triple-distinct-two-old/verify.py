#!/usr/bin/env python3
import sympy as s,itertools,collections
t=s.symbols('t')
A=1+t*t
c=(1-t*t)/A;d=2*t/A;r=2*c*c-1
E=((s.Integer(1),s.Integer(0)),(s.Integer(-1),s.Integer(0)),(c,d),(-c,-d),(c,-d),(-c,d))

V=((s.Integer(1),s.Integer(0)),(c,d),(c,-d))
old=[2+2*c,2-2*c,2+2*r,2-2*r]
def d2(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2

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


def ledger(mode):
 F={}
 generic=void=0
 def addpin(P,m):
  nonlocal generic
  z=s.cancel(m).as_numer_denom()[0]
  if not z:
   generic+=1
   return
  for h,e in s.Poly(z,t,domain=s.QQ).factor_list()[1]:F.setdefault(h.monic(),set()).add(P)
 if mode=="no repeat":
  for vx,vy in V:
   w=-vy,vx
   for i,j in itertools.combinations(range(6),2):
    e,f=E[i],E[j]
    den=s.cancel(2*sum(v*(a-b) for v,a,b in zip(w,e,f)))
    for u,v in itertools.permutations(old,2):
     if not den:void+=1;continue
     q=s.cancel((v-u)/den)
     P=tuple(s.cancel(q*y)for y in w)
     addpin(P,d2(P,e)-u)
  total=540
 else:
  for k in range(3):
   i,j=[x for x in range(3) if x!=k]
   for v in (-1,1):
    a,b=[x+v*y for x,y in zip(V[i],V[j])]
    r0,s0=V[k]
    det=s.cancel(a*s0-b*r0)
    for x,y in itertools.permutations(old,2):
     if not det:void+=1;continue
     q=(y-x)/4
     P=(s.cancel(-b*q/det),s.cancel(a*q/det))
     addpin(P,d2(P,V[k])-x)
  total=72
 G0={h:P for h,P in F.items() if h.as_expr() not in (t,t-1,t*t+2*t-1,t*t-s.Rational(1,3)) and h.count_roots(0,1)}
 got=(total,void,generic,len(F),len(G0),sum(map(len,G0.values())))
 assert got==((540,60,0,46,36,188) if mode=="no repeat" else (72,12,0,23,12,44))
 print(mode,"pins/void/generic/factors/live/point-profiles",got,flush=True)
 return G0

def physical(mode):
 out=[];stats=collections.Counter()
 for h,pins in sorted(ledger(mode).items(),key=lambda p:s.default_sort_key(p[0].as_expr())):
  Fh=Field(h);V0,O,Z=Fh.v,Fh.one,Fh.z
  def calc(f):
   def ev(P):
    p=s.Poly(P,t,domain=s.QQ)
    return Fh.el(p.all_coeffs())
   a,b=s.fraction(s.cancel(f))
   return ev(a)/ev(b)
  cc,dd=calc(c),calc(d)
  if not cc or not dd:continue
  R=[k for k in range(len(Fh.intervals)) if Fh.sign(V0,k)>0 and Fh.sign(O-V0,k)>0]
  if not R:continue
  E1=((O,Z),(-O,Z),(cc,dd),(-cc,-dd),(cc,-dd),(-cc,dd))
  key=lambda w:tuple(w.to_list())
  known={key(calc(w)) for w in old}
  for xy in sorted(pins,key=s.default_sort_key):
   P=tuple(calc(x)for x in xy)
   ro=[d2(P,Q) for Q in E1]
   new={key(x) for x in ro}-known
   if sum(key(w)in known for w in ro)!=2:continue
   if mode=="no repeat":
    if len(new)!=3:continue
    if len({frozenset((key(ro[i]),key(ro[i+1]))) for i in (0,2,4)})!=3:continue
   else:
    if len(new)!=2:continue
    if not any(key(ro[i])in known and key(ro[i+1])in known and ro[i]!=ro[i+1] for i in (0,2,4)):continue
   outroot=[k for k in R if Fh.sign(d2(P,(Z,Z))-O,k)>0
             and all(Fh.sign(w,k)>0 and Fh.sign(4*O-w,k)>0 for w in ro)]
   if not outroot:continue
   print(mode,"outside",h.as_expr(),xy,"new",len(new),"embeddings",outroot,flush=True)
   stats[len(new)]+=len(outroot)
   out.append((h,Fh,E1,P,outroot,known,new))
 assert stats==({3:4} if mode=="no repeat" else {2:4})
 print(mode,"outside histogram",sorted(stats.items()),flush=True)
 return out

out=physical("no repeat")+physical("paired distinct old")

def key(q):return tuple(q.to_list())
def pkey(P):return tuple(map(key,P))
nomate=[]
seen_outside=set()
for h,F,E,P,R,oldkeys,new in out:
 rep=(h,tuple(R),min(pkey((e*P[0],f*P[1])) for e,f in itertools.product((-1,1),repeat=2)))
 if rep in seen_outside:continue
 seen_outside.add(rep)
 O,Z=F.one,F.z
 known={key(d2(w,z)):d2(w,z) for w,z in itertools.combinations(E+(P,),2) if d2(w,z)!=4*O}
 assert len(known) in (6,7)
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
 for T in ((E[:3],) if len(known)==7 else itertools.combinations(E,3)):
  for r in itertools.product(known.values(),repeat=3):
   Q=locate(T,r)
   if d2(Q,T[0])==r[0]:tryq(Q)
 print("mate test",h.as_expr(),"known",len(known),"tested",len(visited),"mates",len(Qs),flush=True)
 for Q,i,k in Qs.values():
  print("mate",pkey(Q),i,"nondiameter",k,flush=True)
 nomate.extend((h,F,E,P,Q,i,k)for Q,i,k in Qs.values())
assert len(seen_outside)==2 and not nomate
print("outside representatives tested",len(seen_outside),"mate occurrences",len(nomate),flush=True)
