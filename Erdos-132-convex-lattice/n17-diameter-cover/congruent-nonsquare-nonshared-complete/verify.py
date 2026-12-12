from itertools import product,combinations
from collections import Counter
from functools import lru_cache
perms=[(h,(w[0]+w[1])%2,tuple((i+2*w[i%2]+h*(-1)**(i%2))%4 for i in range(4)))
       for h in (0,1) for w in product((0,1),repeat=2)]
assert len(set(i[2]for i in perms))==8
def images(T):
 return {tuple(sorted(4*(b[i%4] if swap else a[i//4])+
                       (a[i//4] if swap else b[i%4]) for i in T))
         for h,w,a in perms for H,W,b in perms if(h,w)==(H,W) for swap in(0,1)}
Ts=[T for T in combinations(range(16),3)if len({i//4 for i in T})>1 and len({i%4 for i in T})>1]
orbits=[T for T in Ts if T==min(images(T))]
assert set().union(*(images(T)for T in orbits))==set(Ts)
print("congruent mixed triples",len(Ts),"orbits",[(T,len(images(T)))for T in orbits],flush=True)
import sympy as s
u,v=s.symbols("u v")
P=lambda W:s.Poly(W,u,v,domain=s.QQ)
U,V=P(1+u*u),P(1+v*v); Q=U*V
C,D=P(1-u*u),2*P(u)
E,F=P(1-v*v),2*P(v)
A=[(Q,P(0)),(C*V,D*V)]
B=[(E*U,F*U),(C*E-D*F,C*F+D*E)]
A+=[(-x,-y)for x,y in A]
B+=[(-x,-y)for x,y in B]
G=[(x-a,y-b)for a,b in A for x,y in B]
old=[2*(Q+C*V),2*(Q-C*V)]
walls={P(e).monic()for e in (u,u-1,u+1,v,v-1,v+1,u-v,u+v,u*v-1,u*v+1,U,V)}
@lru_cache(None)
def irr(p):return tuple(f.monic()for f,e in p.factor_list()[1]) if p and p.total_degree() else ()
def norm(Z):return Z[0]*Z[0]+Z[1]*Z[1]
def data(T):
 a,b,c=[G[i]for i in T]
 U,V=[(p[0]-a[0],p[1]-a[1])for p in (b,c)]
 e,f=norm(b)-norm(a),norm(c)-norm(a)
 K=2*(U[0]*V[1]-U[1]*V[0])
 if not K:return None
 Kraw=K
 X,Y=e*V[1]-f*U[1],f*U[0]-e*V[0]
 g=X.gcd(Y).gcd(K)
 X,Y,K=[z.exquo(g)for z in (X,Y,K)]
 H=Q*K
 R=[norm((a*K-X,b*K-Y))for a,b in G]+[p*Q*K*K for p in old]
 bad=walls|set(irr(Kraw))|set(irr(X.gcd(Y)))
 strict=set(q for r in R[:16] for z in (r,r-4*H*H)for q in irr(z))
 if not (X or Y)or any(not r or r==4*H*H for r in R[:16]):return ()
 return X,Y,K,H,R,bad,strict
def pick(J,fc):
 lead=[i for i in J if i>=16]
 assert len(lead)==2
 pool=[i for i in J if i<16]
 acc=set()
 while len(lead)<8:
  def new(i):return set().union(*(fc(i,j)for j in lead))
  i=min(pool,key=lambda i:(len(new(i)-acc),len(new(i)),i))
  acc.update(new(i));lead.append(i);pool.remove(i)
 return lead,acc
RES={};CURVES=[];C0=Counter()
for T in orbits:
 info=data(T)
 if info is None:
  C0["collinear"]+=1;continue
 if not info:
  C0["identity bad"]+=1;continue
 X,Y,K,H,R,bad,strict=info
 ix=[];Z=set()
 for i in (16,17,*range(16)):
  if R[i] not in Z:Z.add(R[i]);ix.append(i)
 if len(ix)<8:
  print("generic curve",T,ix,flush=True)
  CURVES.append((T,None,ix));continue
 @lru_cache(None)
 def fs(i,j):return frozenset(irr((R[i]-R[j]).monic()))-bad
 def fc(i,j):return fs(min(i,j),max(i,j))
 _,F=pick(ix,fc)
 cnt=Counter();clauses={}
 for f in sorted(F,key=lambda p:s.default_sort_key(p.as_expr())):
  if f in strict:
   cnt['strict forbidden']+=1;continue
  J=[]
  for i in ix:
   if all(f not in fc(i,j)for j in J):J.append(i)
  if len(J)<8:
   print("curve",T,f.as_expr(),"representatives",J,flush=True)
   CURVES.append((T,f,J));cnt["curves"]+=1;continue
  _,factors=pick(J,lambda i,j:fc(i,j)-{f})
  cnt['clauses']+=len(factors)
  clauses[f]=factors
 RES[T]=(info,clauses)
 C0.update(cnt)
 print("congruent chart",T,"base palette",len(ix),"first factors",len(F),"counts",sorted(cnt.items()),flush=True)
print("congruent phase summary",sorted(C0.items()),"curves",len(CURVES),flush=True)
assert not CURVES and C0["clauses"]==8450 and len(orbits)==26 and len(RES)==24

from functools import lru_cache
PR=(101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191)
@lru_cache(None)
def icoef(P):
 return [(ex,int(a)) for ex,a in P.clear_denoms(convert=True)[1].terms()]
@lru_cache(None)
def roots_mod(h,p):
 L=icoef(h)
 if L[0][1]%p==0:return ()
 return tuple(v0 for v0 in range(p) if sum(a*pow(v0,ex[0],p) for ex,a in L)%p==0)
@lru_cache(None)
def f_u(F,v0,p):
 out=[0]*(1+F.degree(u))
 for (i,j),a in icoef(F):
  out[i]=(out[i]+a*pow(v0,j,p))%p
 return s.Poly.from_list(out[::-1],u,modulus=p)
@lru_cache(None)
def vals_mod(v0,p,z):
 # A common normalization is ESSENTIAL: do not clear each palette polynomial independently.
 zs=[z0.terms() for z0 in z]
 scale=1
 for zs0 in zs:
  for exp,a in zs0:
   scale=s.ilcm(scale,a.q)
 if scale%p==0:return None
 out=[]
 for zz,z0 in zip(zs,z):
  dd=[0]*(z0.degree(u)+1)
  for (i,j),a in zz:dd[i]=(dd[i]+int(scale*a)*pow(v0,j,p))%p
  out.append(s.Poly.from_list(dd[::-1],u,modulus=p))
 return tuple(out)
def prune_clause(h,cl,z):
 F,G=cl
 trials=0
 for p in PR:
  for v0 in roots_mod(h,p):
   f,g=f_u(F,v0,p),f_u(G,v0,p)
   if max(f.degree()-F.degree(u),g.degree()-G.degree(u))<0:continue
   rads=vals_mod(v0,p,z)
   if rads is None:continue
   c=f.gcd(g)
   if c.degree()==0:return True
   Fs=c.factor_list()[1]
   if all(len({tuple(x.rem(q).all_coeffs()) for x in rads})>7 for q,e in Fs):
    return True
   trials+=1
   if trials==5:return False
 return False


from collections import defaultdict
UU=lambda z:s.Poly(z,v,domain=s.QQ)
forbidden={UU(v),UU(v-1),UU(v+1),UU(v*v+1)}
@lru_cache(maxsize=None)
def projection(F,G):
 H=F.resultant(G)
 assert H
 return tuple(h.monic()for h,e in UU(H.as_expr()).factor_list()[1])
@lru_cache(maxsize=None)
def eligible(h):
 return h not in forbidden and bool(h.count_roots())
GLOB=Counter();LIVE={}
def project_chart(item):
 T,(info,finite)=item
 X,Y,K,H,R,bad,strict=info
 L={};C=Counter()
 for f,gs in finite.items():
  for g in sorted(gs,key=lambda z:s.default_sort_key(z.as_expr())):
   fg=tuple(sorted((f,g),key=lambda z:s.default_sort_key(z.as_expr())))
   for h in projection(*fg):
    C["projected"]+=1
    if not eligible(h):continue
    C["eligible"]+=1
    if prune_clause(h,fg,tuple(R)):
     C["mod reject"]+=1;continue
    L.setdefault(h,set()).add(fg)
    C["kept incidences"]+=1
 return T,L,C
for item in RES.items():
 T,L,C=project_chart(item)
 LIVE[T]=(RES[T][0],L)
 GLOB.update(C)
 print("projected chart",T,"factors",len(L),"max degree",max((h.degree()for h in L),default=0),
       "counts",sorted(C.items()),flush=True)
print("total projected",sorted(GLOB.items()),flush=True)
from sympy.polys.polyclasses import ANP
QQ=s.QQ
def ctx(h):
 mod=[QQ.convert(x) for x in h.all_coeffs()]
 def a(seq=()):
  return ANP(list(seq),mod,QQ)
 zero,one=a(),a([QQ.one])
 V=a([QQ.one,QQ.zero])
 powers=[one]
 def vv(j):
  while len(powers)<=j:powers.append(powers[-1]*V)
  return powers[j]
 def trim(p):
  while p and not p[-1]:p.pop()
  return p
 def conv(pol):
  if not pol:return []
  out=[zero]*(1+pol.degree(u))
  for (i,j),z in pol.terms():out[i]=out[i]+a([QQ.convert(z)])*vv(j)
  return trim(out)
 def rem(p,q):
  p=p.copy()
  while len(p)>=len(q):
   off=len(p)-len(q); m=p[-1]/q[-1]
   for j,e in enumerate(q):p[off+j]=p[off+j]-m*e
   trim(p)
  return p
 def div(p,q):
  p=p.copy();out=[zero]*max(0,len(p)-len(q)+1)
  while len(p)>=len(q):
   off=len(p)-len(q);m=p[-1]/q[-1];out[off]=m
   for j,e in enumerate(q):p[off+j]=p[off+j]-m*e
   trim(p)
  assert not p
  return trim(out)
 def monic(p):return [x/p[-1] for x in p] if p else []
 def gcd(p,q):
  while q:p,q=q,rem(p,q)
  return monic(p)
 def mul(p,q):
  if not p or not q:return []
  out=[zero]*(len(p)+len(q)-1)
  for i,x in enumerate(p):
   for j,y in enumerate(q):out[i+j]=out[i+j]+x*y
  return trim(out)
 def sqf(p):
  return monic(div(p,gcd(p,[a([QQ.convert(i)])*x for i,x in enumerate(p) if i])))
 def at(p,x):
  r=zero
  for z in reversed(p):r=r*x+z
  return r
 return conv,rem,div,monic,gcd,mul,sqf,at,zero,one


def keyseq(seq):return tuple(tuple(z.to_list())for z in seq)
def union(a,b,gcd,div,mul):
 if not a:return b
 if not b:return a
 return mul(a,div(b,gcd(a,b)))
EXACT={};OT=Counter()
for T,(info,items) in LIVE.items():
 X,Y,K,H,R,bad,strict=info
 HH=4*H*H
 out={};ct=Counter()
 for h,cls in sorted(items.items(),key=lambda z:s.default_sort_key(z[0].as_expr())):
  conv,rem,div,monic,gcd,mul,sqf,at,zero,one=ctx(h)
  conv=lru_cache(maxsize=None)(conv)
  J=[one]
  for f,g in sorted(cls,key=lambda fg:tuple(s.default_sort_key(x.as_expr())for x in fg)):
   a,b=conv(f),conv(g)
   assert a or b
   z=gcd(a,b)
   if len(z)>1:
    J=union(J,sqf(z),gcd,div,mul)
  if len(J)<=1:continue
  ct["quotient h"]+=1
  ct["quotient degrees"]+=len(J)-1
  for w in list(bad)+R[:16]+[z-HH for z in R[:16]]:
   d=gcd(J,conv(w))
   if len(d)>1:J=div(J,d)
   if len(J)<=1:break
  if len(J)<=1:continue
  ct["guard h"]+=1
  ct["guard degrees"]+=len(J)-1
  q=[J]
  for s0,t0 in combinations(R,2):
   V0=conv(s0-t0)
   if not V0:continue
   nxt=[]
   for W in q:
    d=gcd(W,V0)
    if len(d)>1 and len(d)<len(W):
     nxt += [d,div(W,d)]
    else:nxt.append(W)
   q=nxt
  pieces=[]
  for W in q:
   n=len({keyseq(rem(conv(z),W))for z in R})
   if n<=7:
    pieces.append((W,n))
    ct["palettes"]+=1;ct["palette degrees"]+=len(W)-1
    print("exact fiber",T,h.as_expr(),"fiber deg",len(W)-1,"palette",n,
          "u coeffs",[tuple(map(str,z.to_list()))for z in W],flush=True)
  if pieces:out[h]=pieces
 EXACT[T]=(info,out)
 OT.update(ct)
 print("field chart",T,sorted(ct.items()),flush=True)
print("number-field total",sorted(OT.items()),flush=True)
class Signs:
 def __init__(self,h):
  self.h=h
  self.ints=[interval for interval,m in h.intervals()]
 def sign(self,p,i):
  if not p:return 0
  C=[s.Rational(c) for c in p.to_list()]
  while True:
   a,b=self.ints[i]
   A=B=s.Integer(0)
   for c in C:
    prod=(A*a,A*b,B*a,B*b)
    A,B=min(prod)+c,max(prod)+c
   if A>0:return 1
   if B<0:return -1
   assert a<b
   self.ints[i]=self.h.refine_root(a,b,steps=8)


def filter_and_extend(T,h,W,n,info):
 X,Y,K,H,R,bad,strict=info
 conv,rem,div,monic,gcd,mul,sqf,at,zero,one=ctx(h)
 if len(W)>2:
  return None
 assert len(W)==2
 U=-W[0]/W[1]
 def ev(f):return at(conv(f),U)
 VC=conv(P(v))
 V=at(VC,U)
 F=Signs(h)
 rad=[ev(z)for z in R[:16]]
 top=4*ev(H)**2
 ret=[]
 for i in range(len(F.ints)):
  def sign(x):return F.sign(x,i)
  if any(sign(t)<=0 or sign(top-t)<=0 for t in rad):continue
  q=(-ev(X)/ev(H),-ev(Y)/ev(H))
  def unit(t):
   return ((one-t*t)/(one+t*t),2*t/(one+t*t))
  a1,b0=unit(U),unit(V)
  b1=(a1[0]*b0[0]-a1[1]*b0[1],a1[0]*b0[1]+a1[1]*b0[0])
  anchors=[(e*b[0],e*b[1])for e in (1,-1)for b in ((one,zero),a1)]+[
      (q[0]+e*b[0],q[1]+e*b[1])for e in (1,-1)for b in (b0,b1)]
  def dist(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
  old={dist(p,q)for p,q in combinations(anchors,2)if dist(p,q)!=4*one}
  assert len(old)==n and all(sign(x)>0 and sign(4*one-x)>0 for x in old)
  def N(P):return P[0]**2+P[1]**2
  def one_pool(L):
   if L<6:return None
   new=7-L
   assert new in (0,1)
   triples=[(0,1,2)]if not new else [(a,b,c)for a,b in combinations(range(4),2)for c in range(4,8)]
   checked=set(anchors);pool=set()
   def test(Z):
    if Z in checked:return
    checked.add(Z);novel=set()
    for A in anchors:
     v=dist(A,Z)
     if sign(v)<=0 or sign(4*one-v)<=0:return
     if v not in old:novel.add(v)
     if len(novel)>new:return
    pool.add(Z)
   test((zero,zero));test(q)
   for I in triples:
    A,B,C=[anchors[k]for k in I]
    x,y=B[0]-A[0],B[1]-A[1]
    a,b=C[0]-A[0],C[1]-A[1]
    det=2*(x*b-y*a)
    assert det
    ba=N(B)-N(A);ca=N(C)-N(A)
    for r,t,v in product(old,repeat=3):
     p1,p2=ba+r-t,ca+r-v
     Z=((p1*b-y*p2)/det,(x*p2-a*p1)/det)
     if dist(Z,A)==r:test(Z)
   return len(pool)
  nX=one_pool(n)
  ret.append((i,n,nX))
 return ret
phys=Counter();unresolved=[]
for T,(info,items)in EXACT.items():
 for h,ws in items.items():
  for W,n in ws:
   r=filter_and_extend(T,h,W,n,info)
   if r is None:
    unresolved.append((T,h.as_expr(),len(W)-1,n));continue
   for i,n,M in r:
    print("physical",T,h.as_expr(),"embedding",i,"palette",n,"new-pool",M,flush=True)
    phys[n,M]+=1
print("physical summary",sorted(phys.items(),key=str),"nonlinear unresolved",unresolved,flush=True)
assert not unresolved and phys==Counter({(7,0):22})
