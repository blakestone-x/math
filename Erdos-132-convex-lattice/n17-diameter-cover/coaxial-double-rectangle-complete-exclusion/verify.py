#!/usr/bin/env python3
#!/usr/bin/env python3
"""Complete exact check of the coaxial double-rectangle 17-point branch."""
import sympy as s,itertools,collections
u,v=s.symbols("u v")
P=lambda x:s.Poly(x,u,v,domain=s.QQ)
A,B=P(1+u*u),P(1+v*v)
C,D=P(1-u*u),P(2*u)
E,G=P(1-v*v),P(2*v)
L=[];M=[]
for i,j,e in itertools.product((-1,1),repeat=3):
 L.append(j*E*A-i*C*B)
 M.append(-2*i*j*C*E-2*e*D*G)
charts={}
for i,j in itertools.combinations(range(8),2):
 n,t=M[j]-M[i],2*(L[i]-L[j])
 if not t:continue
 g=n.gcd(t)
 n,t=n.exquo(g),t.exquo(g)
 lc=t.LC();n,t=n.mul_ground(1/lc),t.monic()
 charts.setdefault((n,t),[]).append((i,j))
assert len(charts)==17
print("rational shift charts",len(charts))
wall={P(u+v).monic(),P(u*v-1).monic(),P(u*v+1).monic()}
tot_pairs=tot_bound=height=curves=0
generic=collections.Counter()
chart_data=[]
cache={}
def facts(p):
 if p.total_degree()==0:return []
 p=p.monic()
 if p not in cache: cache[p]=[f.monic() for f,e in p.factor_list()[1]]
 return cache[p]
from math import comb
bern_cache={}
def bern(p):
 if not p:return 0
 lc=p.LC();p=p.monic()
 if p not in bern_cache:
  C1={(i,i+j):a for (i,j),a in p.terms()}
  nx=max(i for i,j in C1);ny=max(j for i,j in C1)
  bs=[sum(a*s.Rational(comb(k,i),comb(nx,i))*s.Rational(comb(l,j),comb(ny,j))
          for (i,j),a in C1.items() if i<=k and j<=l)
      for k in range(nx+1) for l in range(ny+1)]
  bern_cache[p]=1 if min(bs)>=0 else -1 if max(bs)<=0 else 0
 return (1 if lc>0 else -1)*bern_cache[p]
for k,((n,t),ij) in enumerate(charts.items(),1):
 if not n:
  print(k,"shift0",ij)
  continue
 nonzero=set(facts(u*v*(u-v)*(1-u*u)*(1-v*v)*(1+u*u)*(1+v*v)*n*t))
 guards=[n*t,((2*A*B-C*B-E*A)*t-n*A*B)*t,((C*G-D*E)*t-n*G*A)*t]
 old=[4*C*C*t*t*B*B,4*D*D*t*t*B*B,4*E*E*t*t*A*A,4*G*G*t*t*A*A]
 cross=[(2*A*B*t*t+A*B*n*n+2*n*t*l+t*t*m)*A*B for l,m in zip(L,M)]
 z=list(dict.fromkeys(old+cross))
 guards+=[4*t*t*A*A*B*B-r for r in cross]
 bs=[bern(a) for a in guards]
 if -1 in bs: print(k,'impossible guard',bs.index(-1),bs,flush=True);continue
 print(k,'guard signs',bs,flush=True)
 rows=collections.defaultdict(list)
 for i,j in itertools.combinations(range(len(z)),2):
  for f in facts(z[i]-z[j]):
   if f not in nonzero:rows[f].append((i,j))
 hull=[]
 for f,edges in rows.items():
  if len(edges)<len(z)-7:continue
  P0=list(range(len(z)))
  def find(w):
   while P0[w]!=w:w=P0[w]
   return w
  for i,j in edges:P0[find(i)]=find(j)
  c=len({find(i)for i in range(len(z))})
  if c<=7:hull.append((f.as_expr(),c))
 assert len(z)>7 and all(P(f).monic() in wall for f,c in hull)
 live=sorted((x for x in set(rows)-wall if not bern(x)),key=lambda f:s.default_sort_key(f.as_expr()))
 print(k,'live',len(live),'of',len(rows),flush=True)
 # Choose eight generic representatives whose pairwise differences have
 # as few live factors as possible, then do the same after the first factor.
 all_edges=itertools.combinations(range(len(z)),2)
 Emap={edge:set() for edge in all_edges}
 for f in live:
  for edge in rows[f]: Emap[edge].add(f)
 def cover(M):
  width8=list(itertools.combinations(M,8))
  sets=[set().union(*(Emap[e] for e in itertools.combinations(Q,2))) for Q in width8]
  return min(sets,key=len) if sets else set()
 first=cover(list(range(len(z))))
 clauses=set()
 for f in first:
  Q=list(range(len(z)))
  def getid(w):
   while Q[w]!=w:w=Q[w]
   return w
  for i,j in rows[f]:Q[getid(i)]=getid(j)
  reps=sorted({getid(i) for i in range(len(z))})
  for g in cover(reps):
   if f!=g:clauses.add(frozenset((f,g)))
 print(k,"first factors",len(first),"clauses",len(clauses),flush=True)
 T=[tuple(x.total_degree() for x in fg) for fg in clauses]
 tot_pairs+=len(T)
 tot_bound+=sum(a*b for a,b in T)
 height=max(height,max((a*b for a,b in T),default=0))
 curves+=len(hull)
 generic[len(z)]+=1
 chart_data.append((k,n,t,z,guards,clauses))
 print(k,ij,'generic',len(z),'factors',len(rows),'wall curves',hull,
       'physical-superset intersections',len(T))
pass
pass
print("cached",len(cache),"generic",sorted(generic.items()),"wall curves",curves)
print("intersection clauses",tot_pairs,"Bezout sum",tot_bound,"largest degree product",height)

projections={}
prss={}
real_cache={}
tables={}
for k,n,t,z,guards,clauses in chart_data:
 counts=collections.Counter()
 D0=collections.defaultdict(list)
 for clause in clauses:
  if clause not in projections:
   f,g=sorted(clause,key=lambda p:s.default_sort_key(p.as_expr()))
   R, prs=f.resultant(g,includePRS=True)
   assert R!=0
   prss[clause]=prs
   Pj=s.Poly(R,v,domain=s.QQ)
   projections[clause]=[p.monic() for p,e in Pj.factor_list()[1]]
  for h in projections[clause]:
   counts["all"]+=1
   if h not in real_cache:
    real_cache[h]=bool(h.as_expr() not in (v,v-1) and h.count_roots(0,1)>0)
   if real_cache[h]:
    D0[h].append(clause)
    counts["real"]+=1
 tables[k]=D0
 print(k,'projected',counts,'real factors',len(D0),'maxdeg',max((h.degree() for h in D0),default=0),flush=True)
assert (len(projections),len(real_cache),sum(real_cache.values()))==(662,286,243)
print('resultant cache',len(projections),'univariate factors',len(real_cache),'real',sum(real_cache.values()),flush=True)

# One linear specialization of h at a good prime is enough for a
# necessary condition; integrality in u follows from one leading coefficient.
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

# Number-field portions. Particular real root is irrelevant until signs.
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

def extensions(V,U,q,z0,one,sign):
 c=(one-U*U)/(one+U*U);d=2*U/(one+U*U)
 C=(one-V*V)/(one+V*V);D=2*V/(one+V*V)
 E=[(a*c,b*d) for a,b in itertools.product((-1,1),repeat=2)]+[
    (q+a*C,b*D) for a,b in itertools.product((-1,1),repeat=2)]
 def d2(a,b):return (a[0]-b[0])**2+(a[1]-b[1])**2
 def key(x):return tuple(x.to_list())
 def Pkey(P):return tuple(key(x) for x in P)
 old={key(d2(i,j)):d2(i,j) for i,j in itertools.combinations(E,2) if d2(i,j)!=4*one}
 if len(old)<6:return 0  # earlier rigorous endpoint theorem
 assert len(old) in (6,7)
 qnew=7-len(old)
 got={}
 seen={Pkey(P) for P in E}
 def consider(P):
  w=Pkey(P)
  if w in seen:return
  seen.add(w)
  new={}
  for A in E:
   l=d2(A,P);x=key(l)
   if x not in old:
    if not qnew or sign(l)<=0 or sign(4*one-l)<=0:return
    new[x]=l
    if len(new)>qnew:return
  got[w]=(P,frozenset(new))
 def locate(T,rad):
  A,B,C=T;r,t,u=rad
  x,y=B[0]-A[0],B[1]-A[1]
  a,b=C[0]-A[0],C[1]-A[1]
  r1=(r-t+d2(B,(z0,z0))-d2(A,(z0,z0)))/2
  r2=(r-u+d2(C,(z0,z0))-d2(A,(z0,z0)))/2
  det=x*b-y*a
  assert det
  return ((r1*b-y*r2)/det,(x*r2-a*r1)/det)
 H=list(itertools.combinations(E[:5],3)) if qnew else [tuple(E[:3])]
 for T in H:
  if qnew:consider(locate(T,(z0,)*3))
  for rad in itertools.product(old.values(),repeat=3):
   P=locate(T,rad)
   if d2(P,T[0])==rad[0]:consider(P)
 if len(got)<9:return len(got)
 pool=list(got.values());ed={}
 for i,j in itertools.combinations(range(len(pool)),2):
  p,I=pool[i];q,J=pool[j]
  d=d2(p,q);w=key(d)
  S=I|J|(set() if w in old else {w})
  if len(S)<=qnew and sign(d)>0 and sign(4*one-d)>0:
   ed[i,j]=frozenset(S)
 maximum=0
 def dfs(chosen,other,used):
  nonlocal maximum
  maximum=max(maximum,len(chosen))
  for j in other:
   S=used|pool[j][1]
   for i in chosen:S|=ed[i,j]
   if len(S)<=qnew:dfs(chosen+[j],[k for k in other if k>j and (j,k) in ed],S)
 dfs([],list(range(len(pool))),frozenset())
 return maximum

survivors=[]
for k,n,t,z,guards,clauses in chart_data:
 Hs=tables[k]
 assert len(z)>7
 kept=[]
 stats=collections.Counter()
 for h,cls in Hs.items():
  conv,rem,div,monic,gcd,mul,sqf,at,zero,one=ctx(h)
  data={}
  def c(P):
   if P not in data:data[P]=conv(P)
   return data[P]
  Q=[one]
  for clause in cls:
   if prune_clause(h,clause,tuple(z)):
    stats['pruned']+=1
    continue
   f,g=clause
   if len(c(f))==f.degree(u)+1 and len(c(g))==g.degree(u)+1:
    p=next(c(k) for k in reversed(prss[clause]) if c(k))
   else:
    p=gcd(c(f),c(g))
   if len(p)>1:
    p=sqf(p)
    Q=mul(Q,div(p,gcd(Q,p)))
  if len(Q)<=1:continue
  stats['h_and_u']+=1
  allguards=[P(u),P(v-u),n,t,*guards]
  for zz in allguards:
   Q=div(Q,gcd(Q,c(zz)))
   if len(Q)<=1:break
  if len(Q)<=1:continue
  stats["h_after_nonzero"]+=1
  if len(Q)==2:
   utest=-Q[0]/Q[1]
   rr=[at(c(g),utest) for g in z]
   if len({tuple(w.to_list()) for w in rr})>7:
    continue
   # Duplicate radii determines one complete local equality cell.
   cells=[(Q,[(i,j) for i,j in itertools.combinations(range(len(z)),2) if rr[i]==rr[j]])]
  else:
   cells=[(Q,[])]
   for i,j in itertools.combinations(range(len(z)),2):
    cs=[]
    D0=c(z[i]-z[j])
    for cell,E0 in cells:
     G0=gcd(cell,D0)
     if len(G0)>1:cs.append((G0,E0+[(i,j)]))
     if len(G0)<len(cell):cs.append((div(cell,G0),E0))
    cells=cs
  for cell,E0 in cells:
   U=list(range(len(z)))
   def find(i):
    while i!=U[i]:i=U[i]
    return i
   for i,j in E0:U[find(i)]=find(j)
   palette=len({find(i)for i in range(len(z))})
   if palette>7:continue
   stats["after_palette"]+=1
   G=[P(u),P(v-u),*guards,*z]
   S=Signs(h)
   V=c(P(v))[0]
   real=[i for i in range(len(S.ints)) if S.sign(V,i)>0 and S.sign(one-V,i)>0]
   if len(cell)==2:
    U=-cell[0]/cell[1]
    zs=[at(c(g),U) for g in G]
    for i in real:
     if all(S.sign(w,i)>0 for w in zs):
      q=at(c(n),U)/at(c(t),U)
      assert U==(5*V**3-17*V**2-V+9*one)/4 and q==(one-V*V)/(one+V*V)
      cap=extensions(V,U,q,zero,one,lambda w:S.sign(w,i))
      kept.append((str(h.as_expr()),i,palette,cap))
      assert cap<9
   elif len(cell)==3:
    C,B,A=cell
    assert A==one
    delta=B*B-4*C
    zy=[rem(c(g),cell) for g in G]
    for i in real:
     if S.sign(delta,i)<=0:
      continue
     for branch in (-1,1):
      signed=[]
      for zz in zy:
       a,b=(zz+[zero,zero])[:2]
       X,Y=2*a-b*B,branch*b
       sx,sy=S.sign(X,i),S.sign(Y,i)
       if not sx:r=sy
       elif not sy or sx==sy:r=sx
       else:r=sx*S.sign(X*X-Y*Y*delta,i)
       signed.append(r)
      assert not all(r>0 for r in signed),(k,h,cell,i,branch)
      stats["quad_guard_rejected"]+=1
   else:
    raise AssertionError((k,h,len(cell)-1))
 stats["candidate_types"]=len(kept)
 survivors.extend((k,x) for x in kept)
 print(k,"local",sorted(stats.items()),"candidates",sorted(kept),flush=True)
assert survivors==[(3, ('v**4 - 12*v**3/5 - 18*v**2/5 + 12*v/5 + 1', 2, 7, 0))]
print("RESIDUAL",survivors,flush=True)
