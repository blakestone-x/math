from itertools import permutations,combinations
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache

def add(a,b,s=1):
 d=dict(a)
 for w,c in b.items():
  v=d.get(w,0)+s*c
  if v:d[w]=v
  elif w in d:del d[w]
 return d
def mul(a,b):
 d=defaultdict(int)
 for w,c in a.items():
  for v,e in b.items():d[w+v]+=c*e
 return {w:c for w,c in d.items() if c}
def br(a,b):return add(mul(a,b),mul(b,a),-1)
def v(i):return {(i,):1}
def sign(p):return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def std(x,ys):
 d={}
 for p in permutations(range(4)):
  a=x
  for i in p:a=br(a,ys[i])
  d=add(d,a,sign(p))
 return d
def T(x,y,z,u):return add(add(br(br(x,y),br(z,u)),br(br(y,z),br(x,u))),br(br(z,x),br(y,u)))
def sub(poly,i,j):
 d={}
 for w,c in poly.items():
  pos=w.index(i); a=w[:pos]+(i,j)+w[pos+1:]; b=w[:pos]+(j,i)+w[pos+1:]
  d=add(d,{a:c,b:-c})
 return d
def perm(poly,p):return {tuple(p[i] for i in w):c for w,c in poly.items()}
# Each template consequence arises from brackets or binary substitutions in the previous degree;
# permutations applied to templates, enough since operations commute with relabeling.
templates={5:[std(v(0),[v(i) for i in range(1,5)])]}
for n in [6,7]:
 templates[n]=[]
 for t in templates[n-1]:
  templates[n].append(br(t,v(n-1)))
  for i in range(n-1):templates[n].append(sub(t,i,n-1))
def coord(t,n):
 return {w[1:]:c for w,c in t.items() if w[0]==0}
def norm(d):
 if not d:return ()
 x=min(d);sgn=1 if d[x]>0 else -1
 return tuple(sorted((w,c*sgn) for w,c in d.items()))
def gen(n):
 seen=set()
 for ti,t in enumerate(templates[n]):
  for p in permutations(range(n)):
   a=coord(perm(t,p),n); k=norm(a)
   if k not in seen:
    seen.add(k);yield ti,p,a
def elim(n,target,prime=None):
 piv={}; used=[]; den=1; residual=coord(target,n)
 if prime:residual={w:c%prime for w,c in residual.items() if c%prime}
 else:residual={w:F(c) for w,c in residual.items()}
 def reduce(row):
  while row:
   x=min(row)
   if x not in piv:break
   r=piv[x];c=row[x]
   row=add(row,r,-c)
   if prime:row={w:c%prime for w,c in row.items() if c%prime}
  return row
 for ti,p,a in gen(n):
  if prime:a={w:c%prime for w,c in a.items() if c%prime}
  else:a={w:F(c) for w,c in a.items()}
  a=reduce(a)
  if not a:continue
  x=min(a)
  if prime: inv=pow(a[x],-1,prime);a={w:(c*inv)%prime for w,c in a.items()}
  else:
   import math
   inv=1/a[x];den=math.lcm(den,inv.denominator);a={w:c*inv for w,c in a.items()}
  piv[x]=a;used.append((ti,p))
  residual=reduce(residual)
  if not residual:return True,len(piv),used,piv,den
 return False,len(piv),used,piv,den
x,y,z,w,u=[v(i) for i in range(5)]
Q=add(add(br(x,T(y,z,w,u)),T(y,z,w,br(x,u)),-1),add(br(u,T(y,z,w,x)),T(y,z,w,br(u,x)),-1),-1)
a,b,c,d,e,f,u=[v(i) for i in range(7)]
C=add(T(a,b,c,T(d,e,f,u)),T(d,e,f,T(a,b,c,u)),-1)
if __name__=='__main__':
 for n,Targ in [(5,Q),(7,C)]:
  ok,r,used,piv,den=elim(n,Targ); assert ok and den in (2,18), (n,r,den)
  print(n,'QQ',ok,r,'pivot inverse denominators lcm=',den,flush=True)
  ok,r,*_=elim(n,Targ,3); assert ok
  print(n,'F3',ok,r,flush=True)
 print("PASS both identities over Z[1/6] and F3; consequently every odd characteristic and characteristic zero.")

