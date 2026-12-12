from fractions import Fraction as F
from itertools import combinations
from fractions import Fraction as F
from itertools import combinations

def ds(a,b):return sum((x-y)**2 for x,y in zip(a,b))
def pseudo(n,edges):
 adj=[[]for _ in range(n)]
 for a,b in edges:adj[a].append(b);adj[b].append(a)
 seen=set()
 for v in range(n):
  if v in seen:continue
  seen.add(v);stack=[v];vs=deg=0
  while stack:
   u=stack.pop();vs+=1;deg+=len(adj[u])
   for w in adj[u]:
    if w not in seen:seen.add(w);stack.append(w)
  if deg//2>vs:return False
 return True


def check(pts,L2):
 n=len(pts);eta2=4-L2
 D=[[ds(x,y)for y in pts]for x in pts]
 assert L2>2 and (L2-2)**2>3
 assert all(not 1<D[i][j]<L2 for i in range(n)for j in range(i))
 E={(i,j)for i,j in combinations(range(n),2)if D[i][j]==1}
 adj=[{j for j in range(n)if D[i][j]==1}for i in range(n)]
 straight={i for i in range(n)if any(D[x][y]>1 for x,y in combinations(adj[i],2))}
 bent=set(range(n))-straight
 seen=set()
 for a in bent:
  if a in seen:continue
  component={a};stack=[a];seen.add(a)
  while stack:
   v=stack.pop()
   for w in adj[v]&bent-seen:seen.add(w);component.add(w);stack.append(w)
  assert all(D[x][y]<=1 for x in component for y in component)
  assert pseudo(n,{e for e in E if set(e)<=component})
 for a in straight:
  b=next(iter(adj[a]));C={x for x in adj[a]if D[x][b]<=1};T=adj[a]-C
  assert C and T
  for group in (C,T):
   assert all(D[x][y]<=1 and D[x][y]<=L2*eta2 for x in group for y in group)
   assert all(D[x][y]<=eta2 for x in group for y in group if x in straight or y in straight)
  assert all(D[x][y]>=L2 for x in C for y in T)
 for a in bent:
  for b in adj[a]&straight:assert all(D[b][d]<=eta2 for d in adj[a])
count=0
for q in (8,9,16,32,100):
 c=F(q*q-1,q*q+1);s=F(2*q,q*q+1)
 for t in (1,2,3,5,10):
  pts=[]
  for j in range(t):
   z=j*(2*c+1);pts.extend([(z,0),(z+c,s),(z+2*c,0),(z+c,-s)])
  check(pts,4*c*c);count+=1
check([(0,0),(F(3,5),F(4,5)),(F(5,13),F(12,13)),(0,1)],F(4));count+=1
for n in range(2,15):check([(i,0)for i in range(n)],F(4));count+=1
print('PASS:',count,'exact rational cases for bent components, straight classes and small-neighbor attachments.')
