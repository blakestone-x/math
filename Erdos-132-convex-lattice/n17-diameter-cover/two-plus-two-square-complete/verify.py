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
u,v=s.symbols('u v')
P=lambda f:s.Poly(f,u,v,domain=s.QQ)
U,V=P(1+u*u),P(1+v*v); Q=U*V
B=[(P(1-u*u)*V,2*P(u)*V),(P(1-v*v)*U,2*P(v)*U)]
B +=[(-a,-b)for a,b in B]
D=[(x-a*Q,y-b*Q)for a,b in ((1,0),(0,1),(-1,0),(0,-1))for x,y in B]
dot0,x0=B[0],B[1]
W=(dot0[0]*x0[0]+dot0[1]*x0[1]).exquo(Q)
old=[2*Q,2*(Q+W),2*(Q-W)]
wall=[P(u),P(v),P(u-1),P(u+1),P(v-1),P(v+1),P(u-v),P(1+u*v),U,V,W,
      P(u*v+v-u+1),P(u*v+u-v+1)]
# the last two are precisely the perpendicular B incidences: tan(beta difference)=±1.
@lru_cache(maxsize=None)
def irr(x):
 return tuple(f.monic()for f,m in x.factor_list()[1])if x and x.total_degree() else ()
walls=set(f for w in wall for f in irr(w))
def data(T):
 def sub(a,b):return a[0]-b[0],a[1]-b[1]
 def ns(a):return a[0]*a[0]+a[1]*a[1]
 A,B,C=[D[i]for i in T]
 U,V=sub(B,A),sub(C,A)
 e,f=ns(B)-ns(A),ns(C)-ns(A)
 K=2*(U[0]*V[1]-U[1]*V[0])
 if not K:return None
 X,Y=e*V[1]-f*U[1], f*U[0]-e*V[0]
 g=X.gcd(Y).gcd(K)
 X,Y,K=X.exquo(g),Y.exquo(g),K.exquo(g)
 H=Q*K
 r=[ns((a*K-X,b*K-Y))for a,b in D]+[f*Q*K*K for f in old]
 if (not X and not Y)or any(not z or z==4*H*H for z in r[:16]):return None
 bad=walls|set(irr(K))|set(irr(X.gcd(Y)))
 return X,Y,K,H,r,bad
def pick(R,ii,ff):
 lead=[i for i in ii if i>=16]
 assert len(lead)==3
 pool=[i for i in ii if i<16]
 acc=set()
 for j in range(5):
  def new(a): return set().union(*(ff(a,b)for b in lead))
  v=min(pool,key=lambda k:(len(new(k)-acc),len(new(k)),k))
  acc.update(new(v));lead.append(v);pool.remove(v)
 return lead,acc
RES={};SPECIAL=[]
for T in orbits:
 info=data(T)
 if info is None:
  print("empty chart",T,flush=True);continue
 X,Y,K,H,R,bad=info
 seen=set();ix=[]
 for j in [16,17,18]+list(range(16)):
  if R[j] not in seen:
   seen.add(R[j]);ix.append(j)
 # All three old values are distinct on the physical chamber.
 @lru_cache(maxsize=None)
 def fs0(i,j):
  return frozenset(irr((R[i]-R[j]).monic()))-bad
 def fc(i,j):return fs0(min(i,j),max(i,j))
 assert len(ix)>=8
 L,F=pick(R,ix,fc)
 print("first charts",T,"generically distinct",len(ix),"first factors",len(F),"degree",sorted(Counter(f.total_degree()for f in F).items()),"basis",L,flush=True)
 stat=Counter();finite={}
 strict=set(q for z in R[:16] for x in (z,z-4*H*H) for q in irr(x))
 for f in sorted(F,key=lambda p:s.default_sort_key(p.as_expr())):
  if f in strict:
   stat['strict forbidden']+=1;continue
  # Equality on f is exact factor divisibility of the pair-difference.
  # Do not compare SymPy multivariate division remainders as lookup keys.
  J=[]
  for i in ix:
   if all(f not in fc(i,j) for j in J):J.append(i)
  if len(J)<8:
   print("angular curve",T,f.as_expr(),J,flush=True)
   SPECIAL.append((T,f,J));continue
  def ff(i,j):return fc(i,j)-{f}
  L,G=pick(R,J,ff)
  for g in G:
   finite.setdefault(f,set()).add(g)
  stat['finite factors']+=1
  stat['clauses']+=len(G)
 RES[T]=(info,finite)
 print("chart stats",T,sorted(stat.items()),flush=True)
assert not SPECIAL
n=sum(sum(map(len,G.values()))for _,G in RES.values())
assert n==5769 and len(RES)==14
print("curves",len(SPECIAL),"clauses",n,flush=True)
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
for T,(info,finite) in RES.items():
 X,Y,K,H,R,bad=info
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
 LIVE[T]=(info,L)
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
 X,Y,K,H,R,bad=info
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


phys=[];unresolved=[]
for T,(info,items)in EXACT.items():
 X,Y,K,H,R,bad=info
 for h,ws in items.items():
  conv,rem,div,monic,gcd,mul,sqf,at,zero,one=ctx(h)
  F=Signs(h)
  for W,n in ws:
   if len(W)!=2:
    unresolved.append((T,h.as_expr(),len(W)-1,n))
    continue
   U=-W[0]/W[1]
   def ev(f):return at(conv(f),U)
   if not (ev(X) or ev(Y)):
    continue
   rad=[ev(z)for z in R[:16]]
   top=4*ev(H)**2
   for i in range(len(F.ints)):
    def sign(x):return F.sign(x,i)
    if all(sign(t)>0 and sign(top-t)>0 for t in rad):
     phys.append((T,h.as_expr(),i,n))
print("physical summary",phys,"nonlinear unresolved",unresolved,flush=True)
assert not phys and not unresolved
