
import collections,json,sys
from fractions import Fraction as Q
import sympy as S
t=S.symbols('t')
counts=collections.defaultdict(collections.Counter); survivors=[]; candidates=collections.defaultdict(set)
fac_cache={}
def poly(a):return S.Poly.from_list(list(map(int,a))[::-1],t,domain=S.QQ)
def norm(q):
 q=q.clear_denoms()[1].primitive()[1];return -q if q.LC()<0 else q
def linears(arr):
 key=tuple(arr)
 if key not in fac_cache:
  p=poly(arr);fac_cache[key]=[norm(q) for q,m in S.factor_list(p)[1] if q.degree()==1]
 return fac_cache[key]
def clique(edges,k):
 if len(edges)<k:return False
 def visit(s,n):
  if n==0:return True
  while s.bit_count()>=n:
   j=(s&-s).bit_length()-1;s^=1<<j
   if visit(s&edges[j],n-1):return True
  return False
 return visit((1<<len(edges))-1,k)
def fibre(d,f,A0,B0):
 z=poly(d['d']);N=[poly(n) for n in d['N']]
 def qq(x):return Q(int(x.numerator),int(x.denominator))
 a,b=qq(A0),qq(B0);gf=[qq(x) for x in f.all_coeffs()]
 def ev(a,p):
  v=Q(0)
  for c in p:v=v*a+c
  return v
 sa=ev(a,gf)<0
 def sign(p):
  nonlocal a,b
  r=p.rem(f)
  if r.is_zero:return 0
  q=[qq(x) for x in r.all_coeffs()]
  while True:
   u=v=Q(0)
   for c in q:
    X=[u*a,u*b,v*a,v*b];u=min(X)+c;v=max(X)+c
   if u>0:return 1
   if v<0:return -1
   h=(a+b)/2
   if (ev(h,gf)<0)==sa:a=h
   else:b=h
 c0=S.Poly(0,t,domain=S.QQ)
 for c in N:
  if sign(z*(c-c0))<=0:return 'order',0
  c0=c
 pts=[]
 for q in d['A']:
  R,V,W,T=[N[i] for i in q['ix']]
  if not (R+T-V-W-S.Poly(2*(1+t),t)*z).rem(f).is_zero:continue
  if not (S.Poly(t,t)*(R-T)-S.Poly(t+2,t)*(V-W)).rem(f).is_zero:continue
  X=R-V+z
  if sign(4*z*R-X*X)<=0:continue
  for e in (1,-1):
   pts.append((R.rem(f),X.rem(f),e))
   if q['w']==4:pts.append((T.rem(f),((4+2*t)*z.as_expr()-X.as_expr()).as_poly(t,domain=S.QQ).rem(f),e))
 if len(pts)<13:return 'height',len(pts)
 E=[0]*len(pts)
 for i,(R,X,e) in enumerate(pts):
  for j,(T,Y,g) in enumerate(pts[:i]):
   r=R+T;h=R*Y*Y+T*X*X
   for c in N:
    U=r-c
    if not (z*(U*U-4*R*T)-U*X*Y+h).rem(f).is_zero:continue
    if sign(2*z*U-X*Y)!=e*g:continue
    E[i]|=1<<j;E[j]|=1<<i
    break
 return ('survivor' if clique(E,13) else 'graph'),len(pts)
seen={}
summaries=set()
for line in sys.stdin:
 d=json.loads(line);side=d['ord'];C=counts[side]
 if d.get('kind')=='progress':
  print(line.strip(),flush=True)
  continue
 if d.get('kind')!='fiber':
  assert d.get('kind')=='final' and side not in summaries
  summaries.add(side)
  assert not survivors and C['origin_guard_pairs']==d['hit']

  assert len(candidates[side])=={1:23,-1:10}[side]
  counts[side].update({'spaces':d['spans'],'rank4':d.get('rank4',0),'order_possible':d['order'],'three_spaces':d['planes'],'guard_hits':d['hit'],'pre_geometry_guard_factors':len(d['K'])})
  expected={1:{'palettes':36754,'cases':36169,'order':35582,'height':42,'graph':545,'duplicate':1521,
               'spaces':77015665,'rank4':57841302,'order_possible':16063348,'three_spaces':3282860,'guard_hits':37690,'origin_guard_pairs':37690,'pre_geometry_guard_factors':23},
            -1:{'palettes':1382,'cases':1323,'order':973,'height':173,'graph':177,'duplicate':108,
               'spaces':101099565,'rank4':76337190,'order_possible':3471759,'three_spaces':3767838,'guard_hits':1431,'origin_guard_pairs':1431,'pre_geometry_guard_factors':10}}
  assert dict(C)==expected[side]
  print(json.dumps({'side':side,'counts':dict(C),'guard_factors':len(candidates[side]),'survivors':sorted({x['factor'] for x in survivors if x['side']==side}),'survivor_root_origins':sum(x['side']==side for x in survivors)}),flush=True)
  continue
 C['palettes']+=1
 C['origin_guard_pairs']+=len(d['K'])
 A,B=(S.Integer(1),S.Integer(14)) if side==1 else (S.Rational(1,43), S.Integer(1))
 G={q for a in d['K'] for q in linears(a)}
 for f in G:
  intervals=f.intervals(eps=S.Rational(1,10**6),inf=A,sup=B)
  if not intervals:continue
  candidates[side].add(str(f.as_expr()))
  z=poly(d['d']).rem(f)
  N=[poly(n).rem(f) for n in d['N']]
  zz=S.invert(z,f)
  key=(side,f,tuple((v*zz).rem(f) for v in N))
  # Include originating radius slots: a palette alone does not encode the search graph.
  key+=(tuple(sorted((tuple(x['ix']),x['w']) for x in d['A'])),)
  if key in seen:
   C['duplicate']+=1
   continue
  seen[key]=1
  for (a,b),m in intervals:
   assert a==b and m==1
   C['cases']+=1
   status,sz=fibre(d,f,a,b);C[status]+=1
   if status=='survivor':
    survivors.append({'side':side,'factor':str(f.as_expr()),'interval':[str(a),str(b)],'slots':sz})

assert summaries=={1,-1}
