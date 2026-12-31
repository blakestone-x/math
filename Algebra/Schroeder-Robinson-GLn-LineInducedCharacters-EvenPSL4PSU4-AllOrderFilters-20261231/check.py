import sympy as s
import json,math
from pathlib import Path
q,h=s.symbols('q h')
base=Path(__file__).resolve().parent
data=[json.loads((base/(k+'.json')).read_text()) for k in ('GL4','GU4')]
def P(z):return s.Poly(s.expand(z),q).as_expr()
def negative(z,b):
 return sum(min(0,c)*(q-b)**m[0] for m,c in s.Poly(z.subs(q,h+b),h).terms())
def major(z,b):
 return sum(abs(c)*(q-b)**m[0] for m,c in s.Poly(z.subs(q,h+b),h).terms())
def good(z,b):return min(s.Poly(s.expand(z.subs(q,h+b)),h).all_coeffs())>=0
for d in data:
 eps=1 if d['k']=='GL4' else -1
 b=4 if eps==1 else 8
 a=q-eps
 N2=(q**2-1-a)/2;N3=(q**3-eps-a)/3;N4=(q**4-q**2)/4
 C=lambda n,k:s.prod(n-i for i in range(k))/math.factorial(k)
 m=[a]*5+[a*(a-1)]*3+[C(a,2)]*4+[N2]*2+[a*C(a-1,2)]*2+[a*N2]*2+[C(a,4),C(a,2)*N2,C(N2,2),a*N3,N4]
 order=q**6*s.prod(q**j-eps**j for j in range(1,5))
 assert s.expand(sum(x*s.sympify(l) for x,l in zip(m,d['lens']))-order)==0
 m=[s.cancel(x/a) for x in m]
 assert len(m)==len(d['rr'])==23 and all(len(row)==23 for row in d['rr'])
 ps=[[[s.sympify(c) for a,den,c in z] for z in rr] for rr in d['rr']]
 for j,rr in enumerate(ps):
   if j in (4,7) or (j==3 and eps==-1):continue
   x,y=rr[9],rr[10]
   a1=-negative(sum(x,s.Integer(0)),b) if j<5 else sum((major(v,b) for v in x),s.Integer(0))
   a2=-negative(sum(y,s.Integer(0)),b) if j<5 else sum((major(v,b) for v in y),s.Integer(0))
   assert s.expand(a1-a2)==0
 # Verify exact exceptional-type degree identification for all q>=b.
 degs=list(map(s.sympify,d['deg']))
 assert s.expand(degs[7]-(q**4-1)/(q-eps))==0 or s.cancel(degs[7]-(q**4-1)/(q-eps))==0
 if eps==-1:assert s.cancel(degs[3]-(q**4+q)/(q+1))==0
 if eps==1:assert s.expand(degs[3]-degs[7]+1)==0
 for j,dj in enumerate(degs):
  if j in (3,4,7):continue
  assert good(dj-degs[7],b) and (dj-degs[7]).subs(q,b)>0
  if eps==-1:assert good(dj-degs[3],b) and (dj-degs[3]).subs(q,b)>0
 minima=[]
 for j,rr in enumerate(ps):
  deg=s.sympify(d['deg'][j])
  assert s.expand(sum(rr[0])-deg)==0
  if j in (4,7) or (j==3 and eps==-1):continue
  D=deg
  for i,z in enumerate(rr[1:],1):
   # For the first five unipotent types restrict the determinant twist out.
   # For the other types bound any complex root by one.
   neg=-negative(sum(z,s.Integer(0)),b) if j<5 else sum((major(v,b) for v in z),s.Integer(0))
   D-=m[i]*neg
  D=P(D)
  assert good(D,b) and D.subs(q,b)>0,(d['k'],j+1)
  minima.append((j+1,int(D.subs(q,b))))
 print(d['k'],'class mass identity PASS, strict polynomial bounds at q>=',b,'minima',minima)

