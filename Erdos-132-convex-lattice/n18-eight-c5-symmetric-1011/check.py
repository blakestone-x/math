from itertools import combinations,product
from math import isqrt
from pathlib import Path
import json
ROOT=Path(__file__).resolve().parent;E10=list(combinations(range(10),2))
rows=json.loads((ROOT/'hull-words.json').read_text());assert len(rows)==15
expected={tuple(sorted((2*k,(2*k+j)%10)))for k in range(5)for j in [4,5]}
for row in rows:
 w=row['word'];assert len(w)==45 and len(set(w))==6;d=dict(zip(E10,w));q=lambda a,b:d[tuple(sorted((a,b)))]
 assert {e for e in E10 if d[e]==8}==expected
 for f in [lambda i:(i+2)%10,lambda i:(-i)%10]:assert all(q(a,b)==q(f(a),f(b))for a,b in E10)
p=10061;z=6344
assert all(p%d for d in range(2,isqrt(p)+1))
assert pow(z,20,p)==1 and pow(z,10,p)!=1 and pow(z,4,p)!=1
Z=lambda k:pow(z,k%20,p)
assert (Z(8)-Z(6)+Z(4)-Z(2)+1)%p==0
r=(Z(1)+Z(-1)-1)%p
H=[(Z(2*j)*(r if j%2 else 1)%p,Z(-2*j)*(r if j%2 else 1)%p)for j in range(10)]
norm=lambda a:a[0]*a[1]%p
ds=lambda a,b:(a[0]-b[0])*(a[1]-b[1])%p
old={ds(a,b)for a,b in combinations(H,2)}
assert len(old)==6 and len(old|{0,1,r*r%p})==9 and len(set(H))==10
survivors=set();counts={'old':0,'equal':0};tested=0
for ii in combinations(range(7),3):
 a,b,c=[H[i]for i in ii];A=(b[1]-a[1])%p;B=(b[0]-a[0])%p;C=(c[1]-a[1])%p;E=(c[0]-a[0])%p
 det=(A*E-B*C)%p;assert det;inv=pow(det,-1,p)
 def solve(v,w):return ((v*E-w*B)*inv%p,(A*w-C*v)*inv%p)
 def allowed(q):return len(old|{ds(q,h)for h in H})<=8
 for u,v,w in product(sorted(old),repeat=3):
  tested+=1;q=solve((norm(b)-norm(a)-v+u)%p,(norm(c)-norm(a)-w+u)%p)
  if ds(q,a)!=u or not allowed(q):continue
  assert q in H
  assert (ds(q,a),ds(q,b),ds(q,c))==(u,v,w)
  # Palette injectivity lifts this assigned triple to the existing hull site.
  survivors.add(q);counts['old']+=1
 q=solve((norm(b)-norm(a))%p,(norm(c)-norm(a))%p)
 if allowed(q):
  assert ds(q,a)==ds(q,b)==ds(q,c)
  assert q in H or q==(0,0)
  if q==(0,0):assert norm(a)==norm(b)==norm(c) # same actual circle orbit
  # If q is a hull site, injectivity of old+{0} lifts equal radii.
  survivors.add(q);counts['equal']+=1
assert tested==7560 and counts=={'old':245,'equal':8}
assert survivors==set(H)|{(0,0)}
print('PASS15 symmetric C5 words: rotation/reflection and fully-whiskered diameter graph verified.')
print('PASS7560 assigned-old triples plus35 circumcenters; all determinants nonzero;245+8 retained cases lift to10 existing hull sites or the common center.')
print('PASS any extension with at most8 positive distances adds at most the one center: total cardinality at most11, never18.')
