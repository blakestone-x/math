
import collections,json,sys
from fractions import Fraction as Q
import sympy as S
t=S.symbols('t')
counts=collections.defaultdict(collections.Counter); survivors=[]; candidates=collections.defaultdict(set)
fac_cache={}
def poly(a):return S.Poly.from_list(list(map(int,a))[::-1],t,domain=S.QQ)
def norm(q):
 q=q.clear_denoms()[1].primitive()[1];return -q if q.LC()<0 else q
def quartics(arr):
 key=tuple(arr)
 if key not in fac_cache:
  p=poly(arr);fac_cache[key]=[norm(q) for q,m in S.factor_list(p)[1] if 1<=q.degree()<=3]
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
  R,V,_,T=[N[i] for i in q['ix']]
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
for line in sys.stdin:
 d=json.loads(line);side=d['ord'];C=counts[side]
 if d['kind']=='summary':
  E={1:{'palettes':275,'cases':2199,'order':1424,'graph':755,'height':20},
     -1:{'palettes':190,'cases':1235,'order':771,'graph':436,'height':28}}
  assert dict(C)==E[side] and not survivors and len(candidates[side])==({1:189,-1:108}[side])
  print(json.dumps({'side':side,'counts':dict(C),'guard_factors':len(candidates[side]),'survivors':survivors}),flush=True)
  continue
 C['palettes']+=1
 A,B=(S.Integer(1),S.Integer(14)) if side==1 else (S.Rational(1,43), S.Integer(1))
 G={q for a in d['K'] for q in quartics(a)}
 for f in G:
  intervals=f.intervals(eps=S.Rational(1,10**6),inf=A,sup=B)
  if not intervals:continue
  candidates[side].add(str(f.as_expr()))
  for (a,b),m in intervals:
   assert a<=b and m==1
   if a==b and a in (1,2):continue
   C['cases']+=1
   if a==b and poly(d['d']).eval(a)==0:
    C['denominator']+=1;continue
   if poly(d['d']).rem(f).is_zero:
    C['denominator']+=1;continue
   status,sz=fibre(d,f,a,b);C[status]+=1
   if status=='survivor':
    survivors.append({'side':side,'factor':str(f.as_expr()),'interval':[str(a),str(b)],'slots':sz})
