from generate import *
import sys
from functools import lru_cache
def sign(i,j,x):
 return 0 if x in (i,j) else 1 if (x-i)%n<(j-i)%n else -1
def bit(i,j,s):return 1<<(epos[(i,j)]+(s+1)*len(edges))
unit=(1<<len(edges))-1
def valid(M):return (M|(M>>len(edges))|(M>>(2*len(edges))))&unit==unit
@lru_cache(None)
def face(V):
 M=0
 for i,j in edges:
  S=[sign(i,j,x) for x in V];f=set(S)-{0}
  if {-1,1}<=f or S.count(0)>=2:f.add(0)
  for s in f:M|=bit(i,j,s)
 return M
def constraints(U):
 A=sorted(set(sum(U,())))
 N={a:{x+y-a for x,y in U if a in (x,y)} for a in A}
 R={}
 for a in A:
  S=N[a];r=[]
  for w in sorted(S):
   if (w-1)%n in S:continue
   t=w
   while t in S:t=(t+1)%n
   b=(w-1)%n
   V=tuple((b+j)%n for j in range((t-b)%n+1))
   e=edge(b,t);M=face(V)
   for s in (-1,0,1):
    if s!=sign(*e,w):M &= ~bit(*e,s)
   near=set();marks=set()
   for step in (1,-1):
    L=[(a+j*step)%n for j in range(1,((w-a)*step)%n) if (a+j*step)%n not in S]
    if len(L)>8:near.add(-1)
    if len(L)==8:near.add(L[0]);marks.add(edge(a,L[-1]))
   r.append((M,near,marks,n-1-len(S)-len(L)))
  for i,j in U:
   if a in (i,j):continue
   W=tuple(x for x in range(n) if sign(i,j,x)!=sign(i,j,a))
   reg=[face(W)]
   if {i,j}&S:reg.append(face(tuple(sorted((a,i,j)))))
   r=[(M&X,p,q,l) for M,p,q,l in r for X in reg if valid(M&X)]
  R[a]=r
 def forbid(a,Z):
  return sum(1<<i for i,(u,v) in enumerate(edges) if a not in (u,v) and not N[a]&{u,v} and not Z&bit(u,v,-sign(u,v,a)))
 old=0;profiles=[]
 for a in A:
  for M,P,Q,l in R[a]:
   if not P:profiles.append((None,0,sum(1<<epos[e] for e in Q),forbid(a,M),((a,l,-1),)))
 for a,b in combinations(A,2):
  signs=set()
  for M,P,Q,l in R[a]:
   for X,Y,Z,r in R[b]:
    if not valid(M&X): continue
    I={s for s in (-1,0,1) if bit(a,b,s)&M&X}
    signs|=I
    if P<={b} and Y<={a}:
     for s in I:profiles.append(((a,b),s,sum(1<<epos[e] for e in Q|Z),forbid(a,M&X)|forbid(b,M&X),((a,l,b),(b,r,a))))
  old+=max(len(signs-{0}),int(bool(signs)))
 return min(2*(19-n),19-n+old),sorted(set(profiles),key=str)
def score(profiles):
 S=False;T={}
 for ab,s,m,f,g in profiles:
  if ab is None:S=True
  else:T.setdefault(ab,set()).add(s)
 v=sum(max(1,len(Y-{0})) for Y in T.values())
 return min(2*(19-n),19-n+v if S else 2*v)
def simultaneous(U,P):
 degree=Counter(sum(U,()))
 ub=score(P)
 opts=sorted({(g,s) for ab,s,m,f,g in P},key=lambda x:-len(x[0]))
 H={a:[] for a in degree}
 used=set()
 def legal(a):
  L=H[a]; k=len(L); t=n-1-degree[a]
  if k==0:return True
  low=min(j for j,b in L); high=max(j for j,b in L)
  f=high+k-1; r=t-low+k-1
  if max(f,r)>8:return False
  if f==8 and (high,(a+1)%n) not in L:return False
  if r==8 and (low,(a-1)%n) not in L:return False
  return True
 best=0
 def go(first,slots,value):
  nonlocal best
  best=max(best,value)
  if not slots or best==ub:return
  for i in range(first,len(opts)):
   g,s=opts[i]
   if value+slots*len(g)<=best:break
   if len(g)==2:
    a,b=g[0][0],g[1][0]
    if any((a,b,t) in used for t in (0,1,-1) if not s or t in (0,s)):continue
    used.add((a,b,s))
   for a,j,b in g:H[a].append((j,b))
   if all(legal(a) for a,j,b in g):go(i,slots-1,value+len(g))
   for a,j,b in g:H[a].pop()
   if len(g)==2:used.remove((g[0][0],g[1][0],s))
   if best==ub:return
 go(0,19-n,0)
 return best
def evaluate(U,L=None):
 old,P=constraints(U); new=score(P); joint=simultaneous(U,P)
 if L is None:L=fullmasks(U,20-old)
 e=Counter()
 F=[0]*len(edges); G=[0]*len(edges)
 for k,(ab,s,m,f,g) in enumerate(P):
  for i in range(len(edges)):
   if m>>i&1:G[i]|=1<<k
   if f>>i&1:F[i]|=1<<k
 cache={0:new}
 def get(mask):
  if mask not in cache:cache[mask]=score([p for j,p in enumerate(P) if not mask>>j&1])
  return cache[mask]
 for X in L:
  z=20-len(X)
  if z>new:e['cap']+=1;continue
  q=f=0
  for x in X:
   i=epos[x];q|=1<<i;f|=F[i]
  miss=sum(1<<k for k,(_,_,m,_,_) in enumerate(P) if m&~q)
  if z>get(miss):e['mark']+=1
  elif z>get(miss|f):e['dd']+=1
  elif z>joint:e['joint']+=1
  else:e['pass']+=1
 e['total']=len(L)
 if L and not e['pass']:e['closed']=1
 if L and len(L)==e['cap']:e['capclosed']=1
 return old,new,joint,e
if __name__=='__main__':
 import json
 tot={};stats=Counter()
 for j,U in enumerate(solve(6)):
  A=Counter(sum(U,()))
  if len(A)!=8:continue
  d=max(A.values())
  if d not in (3,4):continue
  if len(sys.argv)>1 and d!=int(sys.argv[1]):continue
  old,new,joint,e=evaluate(U)
  tot.setdefault(d,Counter()).update(e)
  stats[d,new,joint]+=1
  print(json.dumps([j,d,U,old,new,joint,dict(e)]),flush=True)
 print(tot,stats,file=sys.stderr)
