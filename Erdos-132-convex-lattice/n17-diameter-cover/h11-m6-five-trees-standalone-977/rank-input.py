"""Independent rank-8 and rank-7 mark count on eleven strict hull vertices.
Usage: python3 rank-input.py DIAMETERS. No third-rank/terminal step.
"""
from itertools import combinations
from collections import Counter
n=11
edges=list(combinations(range(n),2)); epos={e:i for i,e in enumerate(edges)}
def edge(a,b):return tuple(sorted((a%n,b%n)))
group=[[1<<epos[edge(a+sg*x,a+sg*y)] for x,y in edges] for sg in (1,-1) for a in range(n)]
def allowed(e,f):
 a,b=e;c,d=f
 return len(set(e+f))<4 or (a<c<b)!=(a<d<b)
def solve(m):
 ok=[i for i,(a,b) in enumerate(edges) if min(b-a,n-(b-a))>=n-9]; valid=0;orb={};typ=Counter();kept=[]
 def cl(a,avail):
  nonlocal valid
  if len(a)==m:
   mask=sum(1<<i for i in a)
   for i in a:
    x,y=edges[i]
    if (x-y)%n==n-9:x,y=y,x
    if (y-x)%n==n-9 and (not mask>>epos[edge(x,y+1)]&1 or not mask>>epos[edge(x-1,y)]&1):return
   valid+=1;ca=min(sum(g[i] for i in a) for g in group)
   if ca in orb:orb[ca]+=1;return
   orb[ca]=1
   verts=set(t for i in a for t in edges[i]);d=list(range(n))
   def f(k):
    while k!=d[k]:k=d[k]
    return k
   cycle=False
   for i in a:
    u,v=map(f,edges[i]);cycle|=u==v;d[u]=v
   cover=any(all(j in s or k in s for j,k in [edges[i] for i in a]) for s in combinations(verts,3))
   typ[('c' if cycle else 'f',len(verts)-m,cover)]+=1
   if not cover:kept.append(tuple(edges[i] for i in a))
   return
  while len(a)+len(avail)>=m:
   i,*avail=avail;cl(a+[i],[j for j in avail if allowed(edges[i],edges[j])])
 cl([],ok);return kept

def masks(U,minimal):
 S=set(U)
 def X(e,f):return len(set(e+f))<4 or allowed(e,f)
 def diagonals(e,f):
  a,b,c,d=sorted(e+f);return (a,c),(b,d)
 def tip(a,b,c,d):
  return any(edge(t,c) not in S and edge(t,d) not in S for t in range(n) if 0<(t-a)%n<(b-a)%n)
 Q=[e for e in edges if e not in S and all(X(e,f) or all(p in S for p in diagonals(e,f)) for f in U)]
 active=set(t for e in U for t in e)
 Q=[(a,b) for a,b in Q if a in active or b in active or min((a-b)%n,(b-a)%n)>=n-8]
 needs={}
 for a,b in Q:
  if a in active or b in active:continue
  if (a-b)%n>(b-a)%n:a,b=b,a
  if (b-a)%n==8:needs[edge(a,b)]={edge(a,b-1),edge(a+1,b)}
 forced=set()
 for e in U:
  for a,b in (e,e[::-1]):
   for i,j in combinations(range((b-a)%n+1),2):
    if i==0 and j==(b-a)%n:continue
    p=edge(a+i,a+j)
    if j-i>8 or (j-i==8 and p not in S):return 0
    if j-i>=7 and p not in S:forced.add(p)
 if not forced.issubset(Q):return 0
 forbid=set()
 for e,f in combinations(U,2):
  if len(set(e+f))<4:continue
  a,b,c,d=sorted(e+f)
  if tip(a,b,c,d) and tip(c,d,a,b):forbid.add(frozenset((edge(a,d),edge(b,c))))
  if tip(b,c,a,d) and tip(d,a,b,c):forbid.add(frozenset((edge(a,b),edge(c,d))))
 def compat(e,f):
  return frozenset((e,f)) not in forbid and (X(e,f) or any(p in S for p in diagonals(e,f)))
 if any(not compat(e,f) for e,f in combinations(forced,2)):return 0
 q=[e for e in Q if e not in forced and all(compat(e,f) for f in forced)]
 def enum(q,selected):
  sz=len(selected)
  if sz+len(q)<minimal:return 0
  if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))
  e,*rest=q;return enum(rest,selected)+enum([f for f in rest if compat(e,f)],selected|{e})
 return enum(q,forced)
if __name__=="__main__":
 import sys
 from collections import defaultdict
 m=int(sys.argv[1]);st=defaultdict(lambda:[0,0])
 for u in solve(m):
  verts=set(x for e in u for x in e);f={}
  def find(x):
   while x in f:x=f[x]
   return x
  cycle=False
  for a,b in u:
   a,b=find(a),find(b)
   if a==b:cycle=True
   else:f[a]=b
  k=('c' if cycle else 'f')+str(len(verts)-m)
  z=masks(u,0);a=st[k];a[0]+=1;a[1]+=z
 print('sector, cover-admissible diameter orbits, eligible hull second-rank markings; no spoke test')
 for k in sorted(st):print(k,*st[k])
