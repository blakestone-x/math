from fractions import Fraction as F
from math import gcd,lcm,prod
from itertools import product
from functools import lru_cache
import json
from pathlib import Path
base=Path(__file__).resolve().parent
data=[json.loads((base/(k+'.json')).read_text()) for k in ('GL4','GU4')]
def cf(z):return compile(z,'','eval')
def evalc(z,env):return eval(z,{'__builtins__':{}},env)
@lru_cache(None)
def phi(n):return sum(gcd(i,n)==1 for i in range(1,n+1))
def mu(n):
 ans=1;p=2
 while p*p<=n:
  if n%p==0:
   n//=p;ans=-ans
   if n%p==0:return 0
  p+=1
 return -ans if n>1 else ans
@lru_cache(None)
def trace(x):
 n=x.denominator;k=x.numerator;g=gcd(n,k)
 return F(sum(d*mu(n//d) for d in range(1,g+1) if g%d==0),phi(n))
# ordered tuples counted with source weights; type10/11 jointly account both mixed partitions.
specs=[(1,)]*5+[(1,1)]*7+[(2,)]*2+[(1,1,1)]*2+[(1,2)]*2+[(1,1,1,1),(2,1,1),(2,2),(3,1),(4,)]
weights=[1]*8+[2]*10+[24,4,8,3,4]
pp=[1,2,2,4,4,1,2,4,1,2,2,2,1,2,1,2,1,2,1,1,1,1,1]
def tuples(q,eps,j):
 ds=specs[j];mods=[q**d-eps**d for d in ds];f=eps*q
 for ks in product(*[range(m) for m in mods]):
  orbs=[]
  for k,d,m in zip(ks,ds,mods):
   orb={k*f**v%m for v in range(d)}
   if len(orb)!=d:break
   orbs.append((d,frozenset(orb)))
  else:
   if len(set(orbs))==len(orbs):yield ks,mods
def ord_(ks,ms,j):return pp[j]*lcm(*[m//gcd(k,m) for k,m in zip(ks,ms)])
for D in data:
 eps=1 if D['k']=='GL4' else -1
 rr=[[[tuple(cf(x) for x in term) for term in cell] for cell in row] for row in D['rr']]
 for q in ((2,) if eps==1 else (2,4)):
  env={'q':q}; classes=[]
  for j in range(23):
   det=rr[4][j][0];assert len(rr[4][j])==1
   for ks,ms in tuples(q,eps,j):
    E=env|{f'i{i+1}':k for i,k in enumerate(ks)}
    E['k1']=1
    if evalc(det[0],E)%evalc(det[1],E)==0:
     classes.append((j,ks,ord_(ks,ms,j),F(1,weights[j])))
  nclass=sum(v[3] for v in classes);print(D['k'],q,'#class',nclass,flush=True)
  exp=lcm(*[v[2] for v in classes]);div=[d for d in range(1,exp+1) if exp%d==0]
  degreeSq=F(0);minima=[]
  for j in range(23):
   rowmin=None
   for ks,ms in tuples(q,eps,j):
    A=env|{f'k{i+1}':k for i,k in enumerate(ks)}
    I=A|{'i1':0};degree=sum(evalc(c,I) for a,b,c in rr[j][0])
    degreeSq+=F(degree**2,weights[j])
    by={}
    for i,is_,o,w in classes:
     E=A|{f'i{k+1}':v for k,v in enumerate(is_)}
     v=sum(evalc(c,E)*trace(F(evalc(a,E),evalc(b,E))) for a,b,c in rr[j][i])
     by[o]=by.get(o,0)+w*v
    sums=[sum(v for o,v in by.items() if d%o==0) for d in div]
    assert all(v.denominator==1 and v>=0 for v in sums),(D['k'],q,j+1,ks,min(sums))
    z=min(sums);rowmin=z if rowmin is None else min(rowmin,z)
   minima.append(None if rowmin is None else int(rowmin))
  assert degreeSq==q**6*prod(q**j-eps**j for j in range(1,5)),(degreeSq,q)
  print('exponent',exp,'filters',len(div),'rowtype minima',minima,flush=True)

