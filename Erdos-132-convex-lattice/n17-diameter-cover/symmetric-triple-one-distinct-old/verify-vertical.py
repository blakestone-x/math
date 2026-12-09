import sympy as s,itertools,collections
t=s.symbols("t")
P=lambda x:s.Poly(x,t,domain=s.QQ)
A,C,D=P(1+t*t),P(1-t*t),P(2*t)
A2=A*A;G=C*C-D*D
O=[2*A2+2*C*A,2*A2-2*C*A,2*A2+2*G,2*A2-2*G]
K=4*A2*D
def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[0],x[1]-y[1]
def sc(x,m):return x[0]*m,x[1]*m
def sq(x):
 a,b=x;return [a*a,2*a*b,b*b]
def norm(x,y,L):
 r=[u+v for u,v in zip(sq(x),sq(y))]
 r[0]-=L[0];r[1]-=L[1]
 return r
zero=P(0)

EA=((A,P(0)),(-A,P(0)),(C,D),(-C,-D),(C,-D),(-C,D))
triples=list(itertools.combinations(range(6),3))
quads=[set(x)for x in itertools.combinations(range(6),4)]
T=[]
while quads:
 q=max(triples,key=lambda tri:sum(set(tri)<=X for X in quads))
 T.append(q);quads=[X for X in quads if not set(q)<=X]
print("known-four orbit cover",T,flush=True)
N=A2
vals=[-A*D,P(0),A*D]
hold={};identity=[]
for j,w in enumerate(vals):
 p1=-2*w
 for i,o in enumerate(O):
  p0=A2-o
  palette=[(L,zero)for L in O]+[(o,2*(w-v))for k,v in enumerate(vals) if k!=j]
  groups=collections.defaultdict(int)
  for tri in T:
   P1,P2,P3=(EA[k] for k in tri)
   aa,bb=[v-u for u,v in zip(P1,P2)]
   cc,dd=[w-u for u,w in zip(P1,P3)]
   det=aa*dd-bb*cc
   KK=2*A*det
   for a,b,c in itertools.product(range(6),repeat=3):
    L0,L1,L2=(palette[k] for k in (a,b,c))
    X=sub(sc(sub(L0,L1),dd),sc(sub(L0,L2),bb))
    Y=sub(sc(sub(L0,L2),aa),sc(sub(L0,L1),cc))
    a0,a1,a2=norm(sub(X,(2*det*P1[0],zero)),sub(Y,(2*det*P1[1],zero)),sc(L0,4*det*det))
    b0,b1,b2=norm(X,sub(Y,(zero,KK)),(4*KK*KK,zero))
    L0=N*a0-a2*p0;L1=N*a1-a2*p1
    M0=N*b0-b2*p0;M1=N*b1-b2*p1
    r=N*L0*L0-p1*L0*L1+p0*L1*L1
    u=N*M0*M0-p1*M0*M1+p0*M1*M1
    v=L0*M1-M0*L1
    rr=[f for f in (r,u,v) if f]
    if not rr:
     identity.append((j,i,tri,a,b,c,(L0,L1),(M0,M1)))
     continue
    z=rr[0]
    for f in rr[1:]:
     z=z.gcd(f)
     if z.total_degree()==0:break
    if z.total_degree()>0:
     zz=z.monic()
     groups[zz]+=1
     hold.setdefault(zz,[]).append((j,i,tri,a,b,c))
  print(j,i,"factors",len(groups),"rows",sum(groups.values()),flush=True)
print("identity",len(identity))
assert not identity
F={}
for f,rows in hold.items():
 for g,r in f.factor_list()[1]:
  g=g.monic()
  if g.as_expr()not in (t,t-1,t*t+2*t-1,t*t-s.Rational(1,3)) and g.count_roots(0,1):
   F.setdefault(g,set()).update(rows)
print("pre-factors",len(hold),"angle factors",len(F),"incidences",sum(map(len,F.values())),
      "degrees",sorted(collections.Counter(g.degree()for g in F).items()),flush=True)

from sympy.polys.polyclasses import ANP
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


def local(h,rows):
 Fh=Field(h)
 O1,Z1=Fh.one,Fh.z
 def ev(f):
  return Fh.el(f.all_coeffs())
 a,c,d=[ev(f) for f in (A,C,D)]
 a2=a*a
 o=[ev(u) for u in O]
 kk=4*a2*d
 core=[((O1,),(Z1,)),((-O1,),(Z1,)),((c/a,),(d/a,)),((-c/a,),(-d/a,)),((c/a,),(-d/a,)),((-c/a,),(d/a,))]
 def plus(p,q):return tuple((p[i] if i<len(p) else Z1)+(q[i] if i<len(q) else Z1) for i in range(max(len(p),len(q))))
 def neg(p):return tuple(-x for x in p)
 def mn(p,q):return plus(p,neg(q))
 def tms(p,c):return tuple(c*x for x in p)
 def mul(p,q):
  r=[Z1]*(len(p)+len(q)-1)
  for i,x in enumerate(p):
   for j,y in enumerate(q):r[i+j]+=x*y
  return tuple(r)
 def evp(p,z):
  r=Z1
  for x in p[::-1]:r=r*z+x
  return r
 def rem(p,Q):
  r=list(p)
  while len(r)>=len(Q):
   off=len(r)-len(Q);m=r[-1]/Q[-1]
   for j,x in enumerate(Q):r[off+j]-=x*m
   r.pop()
  while r and not r[-1]:r.pop()
  return tuple(r)
 def rsq(p):return mul(p,p)
 def ds(P,Q):return plus(rsq(mn(P[0],Q[0])),rsq(mn(P[1],Q[1])))
 rid=[i for i in range(len(Fh.intervals)) if Fh.sign(Fh.v,i)>0 and Fh.sign(O1-Fh.v,i)>0]
 stats=collections.Counter();out=[]
 RA=((a,Z1),(-a,Z1),(c,d),(-c,-d),(c,-d),(-c,d))
 for j,i,tri,u,v,w in rows:
  N=a2
  vals=[-a*d,Z1,a*d]
  V0=vals[j];O0=o[i]
  Q=(a2-O0,-2*V0,N)
  L=[(L,Z1)for L in o]+[(O0,2*(V0-v))for j0,v in enumerate(vals)if j0!=j]
  L0,L1,L2=(L[i] for i in (u,v,w))
  P1,P2,P3=[RA[k] for k in tri]
  aa,bb=[v-u for u,v in zip(P1,P2)]
  cc,dd=[w-u for u,w in zip(P1,P3)]
  det=aa*dd-bb*cc
  assert det
  kk=2*a*det
  X=mn(tms(mn(L0,L1),dd),tms(mn(L0,L2),bb))
  Y=mn(tms(mn(L0,L2),aa),tms(mn(L0,L1),cc))
  M0=rem(mn(ds((X,Y),((2*det*P1[0],),(2*det*P1[1],))),tms(L0,4*det*det)),Q)
  M1=rem(mn(ds((X,Y),((),(Z1,kk))),(4*kk*kk,)),Q)
  if len(M0)==1 or len(M1)==1:continue
  stats["consistency"]+=1
  if M0 or M1:
   M=M0 or M1; rho=-M[0]/M[1]
   if evp(Q,rho) or evp(M0,rho) or evp(M1,rho):continue
   options=[(k,0,rho)for k in rid]
  else:
   low,b,n=Q
   low,b=low/n,b/n
   delta=b*b-4*low
   options=[(k,f,None)for k in rid if Fh.sign(delta,k)>0 for f in (-1,1)]
  stats["field solutions"]+=1
  for k,branch,rho in options:
   def sig(p):
    if branch==0:return Fh.sign(evp(p,rho),k)
    X1,Y1=(list(rem(p,Q))+[Z1,Z1])[:2]
    l,m=2*X1-b*Y1,branch*Y1
    xl,ym=Fh.sign(l,k),Fh.sign(m,k)
    if not xl:return ym
    if not ym or xl==ym:return xl
    return xl*Fh.sign(l*l-delta*m*m,k)
   if any(sig(p)<=0 for p in ((-O1,O1),*L,*[mn((4*a2,),y)for y in L])):continue
   if any(sig(mn(x,y))==0 for x,y in itertools.combinations(L,2)):continue
   Qxy=tms(X,O1/kk),tms(Y,O1/kk)
   rr=[]
   for T0 in core:
    d0=tms(ds(Qxy,T0),a2)
    if sig(d0)<=0 or sig(mn((4*a2,),d0))<=0:break
    if not any(sig(mn(d0,R0))==0 for R0 in L+rr):rr.append(d0)
   else:
    if len(rr)>1:continue
    stats['physical']+=1
    out.append((j,i,tri,u,v,w,k,branch,str(rho),'mate new',len(rr)))
   continue

 return stats,out
sum0=collections.Counter();sup=[]
for h,rows in sorted(F.items(),key=lambda x:s.default_sort_key(x[0].as_expr())):
 S,W=local(h,sorted(rows));sum0.update(S)
 if W:print("support",h.as_expr(),W,flush=True);sup.extend((h.as_expr(),z)for z in W)
print("local stats",sorted(sum0.items()),"supports",len(sup),flush=True)
assert not sup
