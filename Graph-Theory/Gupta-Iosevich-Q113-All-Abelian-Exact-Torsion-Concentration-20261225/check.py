from itertools import product, permutations
from random import Random
from math import lcm, gcd
from collections import Counter
rng=Random(1133)
checks=groups=orders=0
for n in range(2,7):
 for _ in range(15):
  A=[[rng.randrange(-4,5) for j in range(n)] for i in range(n)]
  r=list(map(sum,A));c=[sum(A[i][j] for i in range(n)) for j in range(n)];total=sum(r)
  B=[[n*n*A[i][j]-n*r[i]-n*c[j]+total for j in range(n)] for i in range(n)]
  assert all(sum(row)==0 for row in B) and all(sum(B[i][j] for i in range(n))==0 for j in range(n))
  D=sum(x*x for row in B for x in row);pat=Counter()
  for i,j,k,l in product(range(n),repeat=4):pat[(i==k,j==l)]+=B[i][j]*B[k][l]
  assert pat[(1,1)]==D and pat[(1,0)]==-D and pat[(0,1)]==-D and pat[(0,0)]==D
  checks+=4
for mod in [(2,),(3,),(4,),(6,),(2,2),(2,3),(2,4),(3,3),(2,2,3),(2,2,2),(3,4),(2,6)]:
 G=list(product(*(range(m) for m in mod)));n=len(G);D=lcm(*mod)
 for t in G:
  q=lcm(*(m//gcd(m,i) for i,m in zip(t,mod)))
  cnt=Counter(sum(a*x*(D//m) for a,x,m in zip(alpha,t,mod))%D for alpha in G)
  assert len(cnt)==q and all(v==n//q for v in cnt.values())
  assert set(cnt)==set(range(0,D,D//q))
  orders+=1
 for m in range(1,13):
  im={tuple(m*x%k for x,k in zip(t,mod)) for t in G}
  ker=[t for t in G if all(m*x%k==0 for x,k in zip(t,mod))]
  assert len(im)*len(ker)==n and len(im)>=D//gcd(D,m)
 groups+=1
print('exact rectangular signed overlap identities',checks,'character evaluations',orders,'group image/kernel checks',groups*12)
