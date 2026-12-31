import json,sys
from itertools import combinations
from fractions import Fraction
from collections import Counter,defaultdict
from math import comb,factorial
src=open(sys.argv[1] if len(sys.argv)>1 else '/tmp/davoodi_full_cold.js').read()
raw=json.loads(src.split('const RAW=',1)[1].split(';\nfunction main',1)[0])
def parts(n,minpart=1):
 if n==0:yield ()
 for m in range(minpart,n+1):
  for p in parts(n-m,m):yield (m,)+p
checks=0;cliques=0;patterns=0;mass=0
for k,rows in raw.items():
 k=int(k);expect={tuple(sorted(p,reverse=True)) for p in parts(k) if sum(comb(v,2) for v in p)>=2}
 assert {tuple(r['a']) for r in rows}==expect and len(rows)==len(expect)
 for row in rows:
  a=row['a'];ns=[1]+a;K=sum(comb(n,2) for n in ns);types=sorted(set(ns));pairs=list(combinations(range(len(ns)),2))
  result=defaultdict(Fraction);U=Fraction()
  for z,n,d in row['cert']:
   coeff=Fraction(n,d);assert coeff>=0
   selected=[B for m in range(len(ns)+1) for B in combinations(range(len(ns)),m) if [sum(ns[i]==t for i in B) for t in types]==z]
   assert selected
   for B in selected:
    cliques+=1
    for ij in combinations(B,2):result[ij]+=coeff/len(selected)
   U+=coeff
  for i,j in pairs:
   assert result[i,j]==ns[i]*ns[j]*(K+3-ns[i]-ns[j]),(a,i,j)
   checks+=1
  assert U==Fraction(*row['U']) and K==row['K']
  cc=-K*(K+1)+sum(x*(x-1)**2 for x in ns)
  assert cc==row['cc']
  # Directly count occupancy mappings from k positions to r labeled bins,
  # normalized by identical multiplicity permutations.
  # Dynamic count by disjoint choosing position blocks, no factorial formula.
  v=1;left=k
  for x in a:v*=comb(left,x);left-=x
  m=Counter(a);sym=1
  for t in m.values():sym*=factorial(t)
  assert v%sym==0
  assert v//sym==factorial(k)//(sym*__import__('math').prod(factorial(t) for t in a))
  patterns+=1
 print(k,len(rows))
print('PASS',dict(patterns=patterns,actual_labeled_pair_coefficients=checks,explicit_clique_subsets=cliques))

