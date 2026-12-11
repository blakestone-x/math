from itertools import combinations,combinations_with_replacement,product
from collections import Counter
from math import isqrt
import json

def check(base,p,ext,unique=False):
 assert all(p%k for k in range(2,isqrt(p)+1))
 def sub(a,b):return ((a[0]-b[0])%p,(a[1]-b[1])%p)
 def norm(a):return a[0]*a[1]%p
 def dist(a,b):return norm(sub(a,b))
 def det(a,b):return (a[0]*b[1]-a[1]*b[0])%p
 old=sorted({dist(a,b)for a,b in combinations(base,2)});os=set(old)
 assert len(old)==7 and 0 not in os and len(set(base))==len(base)
 anchors=next(A for A in combinations(base,5)if all(det(sub(b,a),sub(c,a))for a,b,c in combinations(A,3)))
 candidates=set()
 def retain(q):
  if q not in base and len({dist(q,a)for a in base}-os)<=1:candidates.add(q)
 for a,b,c in combinations(anchors,3):
  B,C=sub(b,a),sub(c,a);iv=pow(det(B,C),-1,p)
  def solve(v,w):return ((B[0]*w-C[0]*v)*iv%p,(v*C[1]-w*B[1])*iv%p)
  retain(solve((norm(b)-norm(a))%p,(norm(c)-norm(a))%p))
  for x,y,z in product(old,repeat=3):
   q=solve((norm(b)-norm(a)+x-y)%p,(norm(c)-norm(a)+x-z)%p)
   if (dist(q,a),dist(q,b),dist(q,c))==(x,y,z):retain(q)
 if unique:
  assert candidates=={(0,0),(1,1)} and 1 not in os
  assert all(len({dist(a,(1,1))for a in A})>1 for A in combinations(anchors,3))
 counts=Counter(dist(a,b)for a,b in combinations(base,2));cand=sorted(candidates)
 cs={q:Counter(dist(q,a)for a in base)for q in cand}
 enumerate_=combinations if unique else combinations_with_replacement
 passed=0;tested=0
 for new in enumerate_(cand,ext):
  tested+=1;cc=counts.copy()
  for q in new:cc.update(cs[q])
  cc.update(dist(a,b)for a,b in combinations(new,2))
  if len(set(cc)-os)<=1 and all(cc[x]>=20 for x in old):passed+=1
 assert passed==0
 return len(cand),tested

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def root(n,p):return next(w for w in range(2,p)if pow(w,n,p)==1 and all(pow(w,j,p)!=1 for j in range(1,n)))
out=[]
for n,omit,center in [(14,[],False),(15,[0],False),(13,[],True),(15,[],False)]:
 p=next(p for p in range(1000,1500)if (p-1)%n==0 and prime(p));w=root(n,p)
 base=[(pow(w,j,p),pow(w,(-j)%n,p))for j in range(n)if j not in omit]
 if center:base.append((0,0))
 c,t=check(base,p,19-len(base),n==15 and len(base)==14)
 out.append({'polygon':n,'omit':omit,'center':center,'candidates':c,'multisets_checked':t})
H={(a,b)for a in range(-2,3)for b in range(-2,3)if a*a+a*b+b*b in {0,1,3}}
parents=[H|{(-2,0),(-2,2),(0,-2)},H|{(-2,0),(0,2),(2,-2)},(H-{(-1,-1),(-2,1)})|{(2,0),(0,2),(-2,2),(2,1)}]
assert list(map(len,parents))==[16,16,15]
p=1009;w=root(3,p);omega=-w*w%p;omega_bar=-w%p;rows=0;largest=0;tested=0
for parent in parents:
 for sites in combinations(sorted(parent),14):
  actual={(a-c)**2+(a-c)*(b-d)+(b-d)**2 for (a,b),(c,d)in combinations(sites,2)}
  assert actual=={1,3,4,7,9,12,13}
  base=[((a+b*omega)%p,(a+b*omega_bar)%p)for a,b in sites]
  c,t=check(base,p,5);rows+=1;largest=max(largest,c);tested+=t
assert rows==255 and largest==12
out.append({'lattice_rows':rows,'max_candidates':largest,'multisets_checked':tested,'survivors':0})
print(json.dumps(out,indent=2))
print('PASS independently regenerated all255 lattice rows and polygonal cores; five-extension multiplicity20 obstruction.')
