#!/usr/bin/env python3
"""A225021; exact integer certificate, Python3 standard library only."""
from itertools import product,permutations
C=[18,-50,-745,4314,9186,-105283,25054,1280251,-1742965,-8687898,19526759,32128538,-112791204,-46192053,383508114,-96539514,-782622789,556582824,907171190,-1065928104,-465301022,1019495948,-75774692,-460095348,170353464,64111672,-41996720,2265472,1450752,-135168]
R=list(product(range(3),repeat=3))
E=[[] for _ in range(9)]
for i,a in enumerate(R):
 for j,b in enumerate(R):
  ps=[a[k]*b[k+1]+a[k+1]*b[k] for k in range(2)]
  if ps[0]==ps[1]:E[ps[0]].append((i,j))
# Independent literal two-by-two permanent via permutations.
E2=[[] for _ in range(9)]
for i,a in enumerate(R):
 for j,b in enumerate(R):
  ps=[]
  for k in range(2):
   block=[a[k:k+2],b[k:k+2]]
   ps.append(sum(block[0][p[0]]*block[1][p[1]] for p in permutations(range(2))))
  if len(set(ps))==1:E2[ps[0]].append((i,j))
assert E==E2
assert list(map(len,E))==[121,24,57,6,36,2,6,0,1]
print('PASS nine permanent sectors,27 rows each; edge counts',list(map(len,E)))
def act(v,e):
 z=[0]*27
 for i,j in e:z[j]+=v[i]
 return z
V=[]
for e in E:
 vs=[[1]*27]
 for n in range(60):vs.append(act(vs[-1],e))
 V.append(vs)
A=[sum(sum(vs[n]) for vs in V) for n in range(61)]
source=[253,1935,12641,113261,979821,9045373,82894903,768456167,7112825923,65968698193,611639117173,5672921683137,52612656431953,487979068798433,4525916701502467,41977528928082105,389337361830188511]
assert A[1:18]==source
print('PASS all17 canonical terms')
for t,vs in enumerate(V):
 w=[vs[31][i]-sum(C[j-1]*vs[31-j][i] for j in range(1,31)) for i in range(27)]
 assert w==[0]*27
 print('PASS sector',t,'all27 residual coordinates at n31 zero')
assert all(A[n]==sum(C[j-1]*A[n-j] for j in range(1,31)) for n in range(31,61))
for h in (2,3):
 direct=[0]*9
 for bits in product(range(3),repeat=3*h):
  G=[bits[3*i:3*i+3] for i in range(h)]
  vals=[G[i][j]*G[i+1][j+1]+G[i][j+1]*G[i+1][j] for i in range(h-1) for j in range(2)]
  if len(set(vals))==1:direct[vals[0]]+=1
 assert direct==[sum(vs[h-1]) for vs in V]
 print('PASS literal',str(h)+'x3','enumeration',sum(direct),'matrices')
print('ALL CHECKS PASSED')
