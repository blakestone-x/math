from collections import deque,Counter
from math import sqrt
def run(m,ls,rs):
 N=m+3
 # terminals index tuple (i,0), interior (i,1/2)
 adj={(i,0):[] for i in range(-N,N+1)}
 for i in range(-N,N):
  a,b,x,y=(i,0),(i+1,0),(i,1),(i,2)
  adj[x]=[]; adj[y]=[]
  edges=[(a,x),(x,b),(a,y),(y,b)] if (ls if i<0 else rs)=='D' else [(a,x),(x,b),(a,y),(y,x)]
  for z,w in edges:adj[z].append(w);adj[w].append(z)
 c=Counter({(0,0):m});u=Counter();q=deque([(0,0)]);inq={(0,0)}
 while q:
  x=q.popleft();inq.remove(x)
  if x in [(-N,0),(N,0)]:raise ValueError('sink')
  z=c[x]//len(adj[x]);c[x]-=z*len(adj[x]);u[x]+=z
  for y in adj[x]:
   c[y]+=z
   if c[y]>=len(adj[y]) and y not in inq:q.append(y);inq.add(y)
 assert sum(c.values())==m
 assert all(0<=v<len(adj[x]) for x,v in c.items())
 f=[i for (i,j),v in u.items() if j==0 and v>0]
 if not f:return None
 L,R=-min(f),max(f);C=[sum(c[i,j] for j in [0,1,2]) for i in range(-L,R)]
 cd={'D':4,'T':4.5};r={'D':1,'T':5/3};b=sqrt(r[rs]*cd[rs]/(r[ls]*cd[ls]));a=b/(cd[ls]*b+cd[rs]);d=1/(cd[ls]*b+cd[rs])
 assert abs(m-cd[ls]*L-cd[rs]*R)<20
 for l,h,typ in [(-L+4,-1,ls),(1,R-4,rs)]:
  if h<=l:continue
  patterns=[(c[i,0],c[i,1],c[i,2]) for i in range(l,h)];reg={(2,1,1)} if typ=='D' else {(2,2,0),(2,2,1)}
  assert sum(p not in reg for p in patterns)<5
  if typ=='T':assert all(a!=b for a,b in zip(patterns,patterns[1:]) if a in reg and b in reg)
 return abs(L-a*m),abs(R-d*m),m-cd[ls]*L-cd[rs]*R
worst=0;cases=0
for ls in 'DT':
 for rs in 'DT':
  for m in list(range(10,100,7))+[100,137,199]:
   v=run(m,ls,rs)
   if v:worst=max(worst,v[0],v[1]);cases+=1
print('exact integer stabilization PASS',cases,'cases; max endpoint error',worst)
