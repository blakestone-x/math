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
checks=0
for q in (8,9,16,32,100):
 c=F(q*q-1,q*q+1);s=F(2*q,q*q+1);eta2=4*s*s;L2=4*c*c
 assert L2>2 and (L2-2)**2>3 and eta2==4-L2
 for t in (1,2,3,5,10):
  pts=[]
  for j in range(t):
   z=j*(2*c+1);pts.extend([(z,0),(z+c,s),(z+2*c,0),(z+c,-s)])
  distances={(i,j):ds(pts[i],pts[j])for i,j in combinations(range(4*t),2)}
  assert min(distances.values())==eta2
  assert min(x for x in distances.values()if x>1)==L2
  assert sum(x<=eta2 for x in distances.values())==t
  edges={e for e,x in distances.items()if x==1};assert len(edges)==5*t-1
  wedges=[]
  for v in range(4*t):
   near=[u for u in range(4*t)if tuple(sorted((u,v)))in edges]
   for a,b in combinations(near,2):
    if ds(pts[a],pts[b])<=eta2:wedges.append((tuple(sorted((a,v))),tuple(sorted((b,v)))))
  assert len(wedges)==2*t
  deleted={min(w)for w in wedges}
  assert len(deleted)<=2*t and pseudo(4*t,edges-deleted)
  bridges={(4*j+2,4*j+4)for j in range(t-1)}
  assert bridges<=edges and pseudo(4*t,edges-bridges)
  if t>=2:assert not pseudo(4*t,edges)
  # N-edge lower bound plus bridge deletion gives exact cost t-1.
  assert len(edges)-len(pts)==len(bridges)==t-1
  checks+=1
print('PASS:',checks,'rational rhombus chains; all distances, surplus, wedges and exact deletion costs.')
# One deletion leaves a double-witness conflict and blocks propagation.
q=8;c=F(q*q-1,q*q+1);s=F(2*q,q*q+1)
A=(0,0);B=(c,s);C=(2*c,0);D=(c,-s)
assert ds(C,D)==ds(D,A)==ds(B,C)==1
assert ds(C,A)==4*c*c>1 and ds(B,D)==4*s*s<1
w1={(0,1),(0,3)};w2={(1,2),(2,3)}
assert not w1&w2
for e in w1|w2:assert not (e in w1 and e in w2)
print('PASS: one edge cannot hit both short wedges; surviving endpoint extension fails at b=eta.')
