"""Exact 8-anchor Kneser c=2,d=4 projection and geometry; SymPy 1.14."""
from collections import Counter,defaultdict
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,resultant,cyclotomic_poly
from sympy.polys.rings import ring
uu=Symbol('u')
K=QQ.algebraic_field((Poly(uu**4+1,uu),uu));u=K.unit
F,z=ring('z',K);O=F.one;Z=z*z
W=lambda i:u**(i%8)
D=[2*Z,4*Z]+[2*Z-W(2*j)*z**4-W(-2*j)*O for j in range(4)]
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
factors={};row=defaultdict(list);ident=Counter()
for (l,k) in [(0,0),(1,0),(0,1),(1,1)]:
 allC=[W(2*j-l)*z**(2+2*a-k)+W(l-2*j)*z**(2-2*a+k) for a in [0,1] for j in range(4)]
 C=list({key(c):c for c in allC}.values())
 assert len(C)=={(0,0):7,(1,0):6,(0,1):4,(1,1):4}[l,k]
 count=Counter()
 for a,b in combinations(range(4),2):
  c0,c1=C[a],C[b]
  Q=c1-c0;Q2=Q*Q
  rest=[c for j,c in enumerate(C) if j not in [a,b]]
  for i,j in permutations(range(6),2):
   d0,d1=D[i],D[j];P=d0-d1;PQ=P*Q;BASE=Z*(Q2+P*P)
   match=lambda c,d:BASE-PQ*c-Q2*d
   G0=G1=G2=normalize(match(c0,d0))
   for c in (rest if k==0 else []):
    Rs=[match(c,d) for d in D]
    G2=union(G1,meet(G2,Rs))
    G1=union(G0,meet(G1,Rs))
    G0=meet(G0,Rs)
    if G2==O:break
   if not G2:
    ident[(l,k,P==Q,P==-Q)]+=1
    continue
   for g,e in G2.factor_list()[1]:
    g=g.monic();k0=key(g);factors[k0]=g
    row[k0].append((l,k,a,b,i,j,P,Q));count[g.degree()]+=1
 print('axis',l,k,count,flush=True)
off={}
zeros=[]
for I in combinations(range(6),4):
 for j in [1,2,3]:
  a=I[0];b=I[j]
  c,d=[i for i in I[1:] if i!=b]
  X=D[a]+D[b]-D[c]-D[d]
  if not X:
   assert D[a]+D[b]==4*Z
   zeros.append((a,b,c,d));continue
  for g,e in normalize(X).factor_list()[1]:
   g=g.monic();off[key(g)]=g
assert ident=={(0,0,False,True):3,(0,0,True,False):3}
assert zeros==[(2,4,3,5)] and len(factors)==126 and len(off)==32
print('126 axial and 32 off-axis field factors; six circle-point identity profiles.')
zz=Symbol('z');ss=Symbol('s')
fac=defaultdict(list)
for k0,g in (factors|off).items():
 f=sum(sum(a*uu**i for i,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in g.items())
 for p,e in Poly(resultant(uu**4+1,f,uu),zz,domain=QQ).factor_list()[1]:
  fac[p.monic()].append((g,row[k0],k0 in off))
assert len(fac)==65
T=[Poly(2,ss,domain=QQ),Poly(ss,ss,domain=QQ)]
for j in range(2,1+max(p.degree() for p in fac)//2):T.append(T[1]*T[-1]-T[-2])
active={};physical_norms=0
for p,rr in fac.items():
 if p.degree()==1:continue
 if p.degree()%2!=0:continue
 h=p.degree()//2
 if not all(p.nth(h+j)==p.nth(h-j) for j in range(1,h+1)):continue
 tr=Poly(p.nth(h),ss,domain=QQ)+sum(p.nth(h+j)*T[j] for j in range(1,h+1))
 n=tr.count_roots(QQ(46,25),QQ(2))
 if not n:continue
 for g,L,o in rr:active[key(g)]=g
 physical_norms+=1
assert physical_norms==26 and len(active)==59
print("65 rational norm factors; 26 retained trace factors produce 59 field fibers.")


def fiber(g):
 def red(p):return F(p).rem(g)
 iz,sx,h=z.gcdex(g)
 assert h==O
 iz=red(iz)
 assert red(z*iz)==O
 core=[(red(W(2*j)*z**(2*a)),red(W(-2*j)*iz**(2*a))) for a in [0,1] for j in range(4)]
 old={key(red(d*iz*iz)) for d in D}
 if len(old)!=6 or len({(key(p),key(q)) for p,q in core})!=8:return ('degenerate',)
 def inv(p):
  q,_,h=p.gcdex(g)
  assert h==O
  return red(q)
 def sq(p,q):return red((p[0]-q[0])*(p[1]-q[1]))
 def check(p):
  p=tuple(map(red,p))
  kp=tuple(map(key,p))
  if kp in cand:return
  if red(p[0]*p[1])==O:return # would be a ninth circle point
  d=[sq(p,v) for v in core]
  if not all(d):return
  N={key(n) for n in d}-old
  if len(N)<=2:cand[kp]=(p,N)
 cand={}
 for l,k,a0,b0,i,j,P,Q in row[key(g)]:
  if not red(Q):continue
  d=red(P*inv(red(Q)))
  if not d:continue
  e0,e1=red(W(l)*z**k),red(W(-l)*iz**k)
  for j in range(4):
   rot0,rot1=red(d*e0*W(2*j)),red(d*e1*W(-2*j))
   check((rot0,rot1))
   check((z*z*rot1,iz*iz*rot0))
 n_axis=len(cand)
 # If q has eight distinct radii, then six are old, and at least two
 # of the four antipodal pairs are fully old. Their sums coincide.
 dirs=[core[j] for j in [0,1,4,5]]
 D0=[F(dict(x)) for x in old]
 pair=defaultdict(list)
 for i,j in permutations(range(6),2):
  pair[key(D0[i]+D0[j])].append((i,j))
 for (p,pb),(q,qb) in (combinations(dirs,2) if key(g) in off else []):
  den=red(pb*q-qb*p)
  if not den:continue
  di=inv(den)
  for val,ps in pair.items():
   if len(ps)<4:continue
   mid=F(dict(val))/2
   for (a,b),(c,d) in permutations(ps,2):
    if len({a,b,c,d})!=4:continue
    h=(D0[b]-D0[a])/2;e=(D0[d]-D0[c])/2
    R=red((h*q-e*p)*di);RB=red((pb*e-qb*h)*di)
    if red(O+R*RB)==mid:check((R,RB))
 n_off=len(cand)-n_axis
 check((F.zero,F.zero))
 rows=tuple(cand.values())
 n=len(rows)
 if n<=8:return n_axis,n_off,n,n
 P=[[None]*n for _ in range(n)]
 for i,j in combinations(range(n),2):
  d=sq(rows[i][0],rows[j][0])
  P[i][j]=P[j][i]=({key(d)}-old) if d else None
 best=0
 def dfs(rest,Q,pal):
  nonlocal best
  if len(Q)>best:best=len(Q)
  if best>=9:return
  while len(rest)+len(Q)>best:
   i,rest=rest[0],rest[1:]
   if any(P[i][j] is None for j in Q):continue
   new=pal|rows[i][1]
   for j in Q:new|=P[i][j]
   if len(new)>2:continue
   rr=tuple(j for j in rest if P[i][j] is not None and len(new|P[i][j]|rows[j][1])<=2)
   dfs(rr,Q+[i],new)
 dfs(tuple(range(n)),[],set())
 return n_axis,n_off,n,best

stats=Counter()
for g in active.values():
 if not (z**16-O).rem(g):
  stats['endpoint']+=1
  continue
 ans=fiber(g)
 stats[ans]+=1

assert stats=={(4,0,5,5):35,(0,0,1,1):6,'endpoint':4,(8,0,9,1):4,
               (12,0,13,3):4,(16,0,17,2):2,(8,0,9,2):2,(12,0,13,6):2}
print("55 nonendpoint fibers, every compatible extension has at most six off-circle points.")
