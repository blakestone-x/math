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
 ok=[i for i,(a,b) in enumerate(edges) if min(b-a,n-(b-a))>=n-9]; valid=0;orb={};typ=Counter()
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
   typ[('c' if cycle else 'f',len(verts)-m,cover)]+=1;return
  while len(a)+len(avail)>=m:
   i,*avail=avail;cl(a+[i],[j for j in avail if allowed(edges[i],edges[j])])
 cl([],ok);print(m,valid,len(orb),sorted(typ.items()),sum(orb.values()),flush=True)
if __name__=='__main__':
 for m in [8,9]:solve(m)
