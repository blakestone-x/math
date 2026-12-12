"""Eight of three regularly rotated triangle cosets, quotient AP. SymPy 1.14."""
from collections import Counter,defaultdict
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,resultant
from sympy.polys.rings import ring
u0=Symbol('u')
K=QQ.algebraic_field((Poly(u0*u0+u0+1,u0),u0));w=K.unit
W=lambda i:w**(i%3)
F,z=ring('z',K);O=F.one;Z=z**4
def cs(j,e):return W(j)*z**(4+e)+W(-j)*z**(4-e)
D=[3*Z]+[2*Z-cs(j,2*a) for j in range(3) for a in [1,2]]
key=lambda p:tuple(sorted(p.items()))
def normalize(g):
 if not g:return g
 if g.is_ground:return O
 while (0,) not in g:g=g.quo(z)
 return g.sqf_part().monic()
def meet(g,Rs):
 if g==O:return g
 if not g:
  if any(not r for r in Rs):return g
  p=O
  for r in Rs:p*=r
  return normalize(p)
 p=O
 for r in Rs:
  p=p.lcm(g.gcd(r))
  if p==g:return g
 return p
def union(g,h):
 if not g or not h:return F.zero
 return g.lcm(h).monic()
def extend(G,cases,misses):
 H=[G]*(misses+1)
 for Rs in cases:
  for k in range(misses,-1,-1):
   H[k]=union(H[k-1],meet(H[k],Rs)) if k else meet(H[k],Rs)
  if H[-1]==O:break
 return H[-1]
factors={};row=defaultdict(list);ident=Counter()
def save(g,record,unit):
 if not g:
  ident[(record[0],not unit)]+=1
  assert not unit
  return
 for h,e in g.factor_list()[1]:
  h=h.monic()
  if not unit.rem(h):continue
  k=key(h);factors[k]=h;row[k].append(record)

for k in [0,1,2]:
 allC=[cs(j,2*a-k) for a in range(3) for j in range(3)]
 C=list({key(c):c for c in allC}.values())
 assert len(C)==[8,6,5][k]
 misses=2
 for a,b in combinations(range(misses+2),2):
  Q=C[b]-C[a];Q2=Q*Q
  rem=[c for j,c in enumerate(C) if j not in [a,b]]
  for i,j in permutations(range(7),2):
   P=D[i]-D[j];PQ=P*Q;BASE=Z*(P*P+Q2)
   unit=P*P-Q2
   if not unit:continue
   X=lambda c,d:BASE-PQ*c-Q2*d
   G=normalize(X(C[a],D[i]))
   G=extend(G,([X(c,d) for d in D] for c in rem),misses)
   save(G,('axis',k,a,b,i,j,P,Q),unit)
 print('axis',k,len(factors),flush=True)

anchors=[(W(j)*z**(4+2*a),W(-j)*z**(4-2*a)) for a in range(3) for j in range(3)]
for a in [0,1]:
 i0=3*a
 p0,p0bar=anchors[i0]
 A1,B1=anchors[i0+1][1]-p0bar,anchors[i0+1][0]-p0
 A2,B2=anchors[i0+2][1]-p0bar,anchors[i0+2][0]-p0
 Q=A1*B2-A2*B1;Q2=Q*Q
 for i,j,l in permutations(range(7),3):
  e,f=D[i]-D[j],D[i]-D[l]
  P=e*B2-f*B1;R=A1*f-A2*e;PR=P*R
  unit=PR-Q2
  if not unit:continue
  BASE=Z*(Q2+PR)
  G=normalize(BASE-Q*(P*p0bar+R*p0)-D[i]*Q2)
  cases=([BASE-Q*(P*pjbar+R*pj)-d*Q2 for d in D] for j,(pj,pjbar) in enumerate(anchors) if j//3!=a)
  G=extend(G,cases,2)
  save(G,('off',a,i,j,l,P,R,Q),unit)
 print('off',a,len(factors),flush=True)
assert Counter(f.degree() for f in factors.values())=={2:3,4:9,6:6,8:9}
assert not ident and all(r[0]=='axis' for L in row.values() for r in L)
print('27 field factors; no off-axis additions.')
zz,ss=Symbol('z'),Symbol('s')
fac=defaultdict(list)
for k,g in factors.items():
 f=sum(sum(a*u0**i for i,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in g.items())
 for p,e in Poly(resultant(u0*u0+u0+1,f,u0),zz,domain=QQ).factor_list()[1]:
  fac[p.monic()].append(g)
assert len(fac)==17
T=[Poly(2,ss,domain=QQ),Poly(ss,ss,domain=QQ)]
for j in range(2,1+max(p.degree() for p in fac)//2):T.append(T[1]*T[-1]-T[-2])
active={};cyclo=set()
for p,rr in fac.items():
 if p.degree()%2!=0:continue
 h=p.degree()//2
 if not all(p.nth(h+j)==p.nth(h-j) for j in range(1,h+1)):continue
 tr=Poly(p.nth(h),ss,domain=QQ)+sum(p.nth(h+j)*T[j] for j in range(1,h+1))
 n=tr.count_roots(QQ(17,10),QQ(2))
 if not n:continue
 if p.is_cyclotomic:
  assert p in {Poly(zz**4-zz**2+1,zz,domain=QQ),Poly(zz**8-zz**4+1,zz,domain=QQ)}
  cyclo.add(p)
  continue
 for g in rr:active[key(g)]=g
assert len(active)==11 and len(cyclo)==2

def fiber(g):
 def red(p):return F(p).rem(g)
 iz,_,h=z.gcdex(g)
 assert h==O
 iz=red(iz)
 assert red(z*iz)==O
 z2=red(z**4); iz2=red(iz**4)
 core=[(red(W(j)*z**(2*a)),red(W(-j)*iz**(2*a))) for a in range(3) for j in range(3)]
 old={key(red(d*iz2)) for d in D}
 if len(old)!=7 or len({(key(p),key(q)) for p,q in core})!=9:return ('degenerate',)
 def inv(p):
  q,_,h=red(p).gcdex(g)
  assert h==O
  return red(q)
 def sq(p,q):return red((p[0]-q[0])*(p[1]-q[1]))
 cand={}
 def push(p,pb):
  p,pb=red(p),red(pb)
  if red(p*pb)==O:return
  cand[(key(p),key(pb))]=(p,pb)
 for k in range(3):
  e,eb=red(z**k),red(iz**k)
  C=list({key(red(p*eb+pb*e)):red(p*eb+pb*e) for p,pb in core}.values())
  assert len(C)==[8,6,5][k]
  for c0,c1 in combinations(C[:4],2):
   den=inv(c1-c0)
   for d0,d1 in permutations([F(dict(D)) for D in old],2):
    r=red((d0-d1)*den)
    if red(O+r*r-r*c0)!=d0:continue
    hits=[red(O+r*r-r*c) for c in C]
    if sum(key(b) not in old for b in hits)>2:continue
    p,pb=red(r*e),red(r*eb)
    for j in range(3):
     q,qb=red(p*W(j)),red(pb*W(-j))
     push(q,qb);push(qb*z2,q*iz2)
 push(F.zero,F.zero)
 # Remove two omitted points, up to symmetry: same pentagon step 1 or
 # 2, or different pentagons at one of five relative angular indices.
 patterns=[(0,),(3,)]
 stats=[]
 for P in patterns:
  rows=[]
  coords=[]
  for q in cand.values():
   dd=[sq(q,p) for j,p in enumerate(core) if j not in P]
   if not all(dd):continue
   new={key(d) for d in dd}-old
   if len(new)<=1:rows.append((q,new))
  n=len(rows)
  if n<=8:
   stats.append((n,n))
   continue
  PP=[[None]*n for _ in range(n)]
  for i,j in combinations(range(n),2):
   d=sq(rows[i][0],rows[j][0])
   PP[i][j]=PP[j][i]=({key(d)}-old) if d else None
  best=0
  def dfs(rest,Q,pal):
   nonlocal best
   best=max(best,len(Q))
   if best>=9:return
   while len(rest)+len(Q)>best:
    i,rest=rest[0],rest[1:]
    if any(PP[i][j] is None for j in Q):continue
    new=pal|rows[i][1]
    for j in Q:new|=PP[i][j]
    if len(new)>1:continue
    rr=tuple(j for j in rest if PP[i][j] is not None and len(new|PP[i][j]|rows[j][1])<=1)
    dfs(rr,Q+[i],new)
  dfs(tuple(range(n)),[],set())
  stats.append((n,best))
 return len(cand),tuple(stats)


stats=Counter(fiber(g) for g in active.values())
assert stats=={(4,((1,1),(1,1))):6,(4,((1,1),(2,2))):5}
print('Eleven noncyclotomic fibers; at most two off-circle additions including center.')
