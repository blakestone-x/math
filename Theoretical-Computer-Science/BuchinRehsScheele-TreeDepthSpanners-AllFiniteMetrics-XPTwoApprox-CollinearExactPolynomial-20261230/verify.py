from itertools import product,combinations
from fractions import Fraction as F
from functools import lru_cache
import random

def brute(D):
 n=len(D); best=[None]*(n+1)
 for root in range(n):
  for p0 in product(range(n),repeat=n-1):
   p=list(p0);p.insert(root,-1)
   chains=[]
   for i in range(n):
    c=set();v=i
    while v>=0 and v not in c:c.add(v);v=p[v]
    if v>=0:break
    chains.append(c)
   if len(chains)<n: continue
   h=max(map(len,chains)); t=max(min(F(D[i][a]+D[a][j],D[i][j]) for a in chains[i]&chains[j]) for i,j in combinations(range(n),2))
   for k in range(h,n+1):
    if best[k] is None or t<best[k]: best[k]=t
 return best

def line_height(X,t):
 n=len(X)
 def fail(i,j,L,R):
  return all(abs(X[i]-X[a])+abs(X[j]-X[a])>t*(X[j]-X[i]) for a in (L,R) if a not in (-1,n))
 def blocks(i,j,L,R):
  if i>j:return []
  ans=[];s=i
  for a in range(i,j):
   if not fail(a,a+1,L,R):ans.append((s,a,L,R));s=a+1
  return ans+[(s,j,L,R)]
 @lru_cache(None)
 def h(i,j,L,R):
  if i>=j:return int(i==j)
  C=blocks(i,j,L,R)
  if len(C)>1:return max(h(*c) for c in C)
  return 1+min(max((h(*c) for c in blocks(i,r-1,L,r)+blocks(r+1,j,r,R)),default=0) for r in range(i,j+1))
 return h(0,n-1,-1,n)

def virtual_height(D,t):
 n=len(D)
 def blocks(U,A):
  U=set(U); ans=[]
  while U:
   stack=[U.pop()];C=[]
   while stack:
    p=stack.pop();C.append(p)
    nb={q for q in U if all(D[p][a]+D[a][q]>t*D[p][q] for a in A)}
    U-=nb;stack+=list(nb)
   ans.append(tuple(sorted(C)))
  return ans
 @lru_cache(None)
 def h(U,A,m):
  if not U:return True
  if m<=0:return False
  C=blocks(U,A)
  if len(C)>1:return all(h(c,A,m) for c in C)
  if len(U)==1:return True
  return any(all(h(C,tuple(sorted(set(A+(c,)))),m-1) for C in blocks(tuple(u for u in U if u!=c or virtual),A+(c,))) for c in range(n) for virtual in (True,False) if virtual or c in U)
 return [h(tuple(range(n)),(),k) for k in range(n+1)]

rng=random.Random(260922082);lines=metrics=tests=0
for n in range(2,7):
 for j in range(8):
  X=sorted(rng.sample(range(50),n));D=[[abs(x-y) for y in X]for x in X];B=brute(D)
  vals={F(D[p][a]+D[a][q],D[p][q])for p,q in combinations(range(n),2)for a in range(n)}
  for t in vals:
   h=line_height(X,t)
   assert all((B[k] is not None and B[k]<=t)==(h<=k) for k in range(1,n+1)),(X,t,B,h)
   tests+=n
  lines+=1
  D=[[0]*n for _ in range(n)]
  for p,q in combinations(range(n),2):D[p][q]=D[q][p]=rng.randrange(1,30)
  for a in range(n):
   for p in range(n):
    for q in range(n):D[p][q]=min(D[p][q],D[p][a]+D[a][q])
  B=brute(D)
  vals=sorted({F(D[p][a]+D[a][q],D[p][q])for p,q in combinations(range(n),2)for a in range(n)})
  virt=[None]*(n+1)
  for t in vals:
   for k,yes in enumerate(virtual_height(D,t)):
    if yes and virt[k] is None:virt[k]=t
  for k in range(2,n+1):assert virt[k]<=B[k]<=2*virt[k],(D,k,B,virt)
  metrics+=1
print(f'PASS {lines} line instances, {tests} exact depth/threshold decisions; {metrics} arbitrary metric instances all depth bounds 2..n, relaxed optimum <= original optimum <= 2 relaxed optimum')
