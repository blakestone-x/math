import collections,json,sys
from functools import lru_cache
import sympy as S
t=S.symbols('t')
P=lambda a:S.Poly(sum(v*t**i for i,v in enumerate(a)),t,domain=S.QQ)
def norm(q):
 z=q.clear_denoms()[1].primitive()[1]
 if z.LC()<0:z=-z
 return tuple(map(int,reversed(z.all_coeffs())))
def signs(x):return 1 if x>0 else -1 if x<0 else 0
def sign(q,k):
 f,e=k
 if len(f)==2:return signs(q.eval(S.Rational(-f[0],f[1])))
 c,b,a=f
 r=q.rem(P(f));u=r.nth(1);v=r.nth(0)
 X=2*a*v-b*u;Y=e*u;D=b*b-4*a*c
 s,h=signs(X),signs(Y)
 if not s or not h or s==h:return signs(s+h)
 return s*signs(X*X-Y*Y*D)
@lru_cache(None)
def factors(q):
 if q.is_zero:return ()
 A=[]
 for f,m in S.factor_list(q)[1]:
  if f.degree()==1:A.append((norm(f),0))
  if f.degree()==2:
   p=norm(f);c,b,a=p
   if b*b-4*a*c>0:A.extend(((p,-1),(p,1)))
 return tuple(A)
def allowed(k,name,s):
 if sign(P([0,1]),k)<=0:return False
 e=sign(P([-1,1]),k)
 if not e:return False
 if s==.5:return e<0
 if e<0:return False
 if name=='B':return True
 q=sign(P([-2,1]),k)
 return (s==1.5 and q<0) or (s==3 and q>0)
def ordered_pencil(Y,V,d,k):
 z=0 if d>0 else 1
 g=[];p=P([]);v=0
 for y,w in zip(Y,V):
  g.append(((w-v)*(-1)**z,(y-p)*(-1)**z));p=y;v=w
 if any(a==0 and sign(b,k)<=0 for a,b in g):return False
 for a,b in g:
  if a<=0:continue
  for c,d1 in g:
   if c<0 and sign(a*d1-c*b,k)<=0:return False
 return True
def profile_height(key,Y,Z,step,k):
 i,j,l=map(int,key.split(','))
 R,V=Y[i],Y[j];X=R-V+Z*step
 return sign(4*Z*step*R-X*X,k)>0
stats=collections.defaultdict(collections.Counter)
roots=collections.defaultdict(set)
seen=set()
for line in sys.stdin:
 x=json.loads(line);side=x['name'],x['s'];C=stats[side]
 if x['kind']!='pencil':
  assert x['kind']=='final' and side not in seen
  seen.add(side)
  E={('A',.5):(56,162),('A',1.5):(72,293),('A',3):(40,185),('B',.5):(40,90),('B',2):(40,90)}
  A,B=E[side]
  assert dict(C)=={'pencils':A,'bases':B} and not roots[side]
  print(json.dumps({'side':side,'summary':dict(C),'roots':sorted(roots[side])}),flush=True)
  continue
 C['pencils']+=1
 E=[(P(q['A']),P(q['B']),q['key']) for q in x['E']]
 Y=list(map(P,x['Y']));V=x['V'];d=x['d']
 A0=P([1] if side[0]=='A' else [1,2,1])
 auto=set();H=collections.defaultdict(set)
 for A,B,key in E:
  if A.is_zero and B.is_zero:auto.add(key);continue
  q=S.gcd(A,B)
  for f in factors(q):
   if allowed(f,*side):H[f].add(key)
 for f,G in H.items():
  if len(auto|G)<7:continue
  C['no_pin_support']+=1
  if ordered_pencil(Y,V,d,f):
   C['no_pin_order']+=1;roots[side].add(f)
 for A,B,key in E:
  if A.is_zero:continue
  C['bases']+=1
  auto=set();H=collections.defaultdict(set)
  for X,Z,k0 in E:
   p=A*Z-X*B
   if p.is_zero:auto.add(k0);continue
   for f in factors(p):
    if allowed(f,*side):H[f].add(k0)
  N=[A*u-v*B for u,v in zip(Y,V)];D=d*A
  for f,G in H.items():
   if len(auto|G)<7:continue
   C['pinned_support']+=1
   c=sign(D,f);prev=P([])
   if not c:continue
   j=True
   for n in N:
    if sign(n-prev,f)!=c:j=False;break
    prev=n
   if not j:continue
   C['pinned_order']+=1
   if sum(profile_height(key,N,D,A0,f) for key in auto|G)>=7:
    C['pinned_height']+=1;roots[side].add(f)

assert seen=={('A',.5),('A',1.5),('A',3),('B',.5),('B',2)}
