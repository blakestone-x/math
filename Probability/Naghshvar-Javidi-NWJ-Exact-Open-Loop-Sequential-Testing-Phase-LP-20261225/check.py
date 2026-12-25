import numpy as np,itertools as it,heapq
from scipy.optimize import linprog
from random import Random
rng=Random(5255)
cases=0
for M in (2,3,4):
 for _ in range(10):
  pairs=list(it.permutations(range(M),2));K=2
  d=np.array([[rng.randint(1,4) for a in range(K)] for pair in pairs])
  w=np.array([rng.randint(1,4) for i in range(M)])
  opts=[]
  for order in it.permutations(range(M)):
   coeff=[sum(w[i] for i in order[r:]) for r in range(M) for a in range(K)]
   rows=[]
   for r,i in enumerate(order):
    for j in range(M):
     if j==i:continue
     rows.append([-d[pairs.index((i,j)),a] if h<=r else 0 for h in range(M) for a in range(K)])
   z=linprog(coeff,A_ub=rows,b_ub=-np.ones(len(rows)),bounds=(0,None),method='highs')
   assert z.success
   opts.append((z.fun,order,z.x))
  V,order,x=min(opts,key=lambda z:z[0])
  L=4
  # Exact dynamic programming of discrete action-rate hitting with rational integer weights.
  start=(0,)*len(pairs); goal=(L,)*len(pairs);D={start:0};pq=[(0,start)]
  while pq:
   cost,state=heapq.heappop(pq)
   if D[state]!=cost:continue
   if state==goal:break
   coststep=sum(int(w[i]) for i in range(M) if any(state[l]<L for l,pair in enumerate(pairs) if pair[0]==i))
   for a in range(K):
    s=tuple(min(L,state[j]+int(d[j,a])) for j in range(len(pairs)))
    if cost+coststep<D.get(s,float('inf')):
     D[s]=cost+coststep;heapq.heappush(pq,(D[s],s))
  # Explicit rounded schedule direct exact hit cost.
  st=np.zeros(len(pairs),dtype=int); obj=0
  for r in range(M):
   for a in range(K):
    for _ in range(int(np.ceil(L*x[r*K+a]-1e-10))):
     obj+=sum(int(w[i]) for i in range(M) if any(st[l]<L for l,pair in enumerate(pairs) if pair[0]==i))
     st=np.minimum(L,st+d[:,a])
  assert np.all(st==L)
  assert D[goal]+1e-7>=L*V and D[goal]<=obj and obj<=L*V+M*K*sum(w)+1e-7
  cases+=1
print('Random finite rational drift-array schedules:',cases,'LP vs exact discrete optimal hitting and rounded upper passed')
