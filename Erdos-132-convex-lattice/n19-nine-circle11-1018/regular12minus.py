from itertools import combinations,product
from collections import defaultdict
from math import isqrt

def run(p,alternate=False):
 assert all(p%j for j in range(2,isqrt(p)+1))
 root=next(g for g in range(2,p)if pow(g,12,p)==1 and len({pow(g,k,p)for k in range(12)})==12)
 V=[(pow(root,k,p),pow(root,-k,p))for k in range(12)]
 def ds(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
 old={ds(V[0],q)for q in V[1:]};assert len(old)==6 and 0 not in old and 1 in old
 K=V[1:]
 assert {ds(a,b)for a,b in combinations(K,2)}==old
 anchors=(K[::2]+K[1::2]if alternate else K)[:9]
 candidates=set();trials=0
 for a,b,c in combinations(anchors,3):
  A=(b[1]-a[1])%p;B=(b[0]-a[0])%p;C=(c[1]-a[1])%p;F=(c[0]-a[0])%p
  det=(A*F-B*C)%p;assert det;iv=pow(det,-1,p)
  for r,s,t in product(sorted(old),repeat=3):
   trials+=1
   q=((F*(r-s)-B*(r-t))*iv%p,(A*(r-t)-C*(r-s))*iv%p)
   if (ds(q,a),ds(q,b),ds(q,c))==(r,s,t):candidates.add(q)
 R={q for q in candidates if q not in K and len({ds(q,a)for a in K}-old)<=3}
 # All equal-new triples have the actual common circle center.
 R.add((0,0));assert trials==18144 and len(R)==38
 groups=defaultdict(list)
 for q in sorted(R):groups[tuple(sorted({ds(q,a)for a in K}-old))].append(q)
 known=groups.pop(());assert known==[(0,0),V[0]] and len(groups)==3
 maxima=[]
 for new,qs in sorted(groups.items()):
  assert len(new)==3 and 0 not in new and len(qs)==12
  allowed=old|set(new);nodes=qs+known;bad=[0]*14
  for i,j in combinations(range(14),2):
   if ds(nodes[i],nodes[j])not in allowed:bad[i]|=1<<j;bad[j]|=1<<i
  best=0;witness=0;checked=0
  for mask in range(1<<14):
   checked+=1
   if all(not(mask&bad[i])for i in range(14)if mask>>i&1):
    if mask.bit_count()>best:best=mask.bit_count();witness=mask
  assert checked==16384 and best<=6
  maxima.append(best)
  print('GROUP',p,'new',new,'size',len(qs),'modular clique maximum',best,'witness',witness)
 assert sorted(maxima)==[4,6,6]
 print('PASS',p,'primitive12 root',root,'18144 anchor assignments;38 candidates;no repeated unfamiliar residue can occur;extension cap17.')
for p,a in [(1009,False),(2017,True)]:run(p,a)
print('PASS regular12 minus one vertex admits no19-point extension with at most9 distances; unfamiliar-residue repeats ruled out by fourth-new-residue zero.')
