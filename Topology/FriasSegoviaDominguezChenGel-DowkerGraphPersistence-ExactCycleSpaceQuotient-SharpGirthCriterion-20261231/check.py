from itertools import combinations
from collections import deque

def distances(adj):
    out=[]
    n=len(adj)
    for s in range(n):
        d=[n+1]*n;d[s]=0;q=deque([s])
        while q:
            i=q.popleft()
            for j in adj[i]:
                if d[j]>d[i]+1:d[j]=d[i]+1;q.append(j)
        if max(d)>n:return None
        out.append(d)
    return out

def count_bars(ds,L):
    simplices=[]
    for dim in range(3):
      for sig in combinations(L,dim+1):
        t=min(max(d[l] for l in sig) for d in ds)
        simplices.append((t,dim,sig))
    simplices.sort()
    idx={x[2]:i for i,x in enumerate(simplices)}
    red={}; births=set(); bars=0
    for j,(t,d,sig) in enumerate(simplices):
        col=0
        if d:
            for i in range(len(sig)): col ^= 1 << idx[sig[:i]+sig[i+1:]]
        while col:
            p=col.bit_length()-1
            if p in red: col ^= red[p]
            else: break
        if not col:
            if d==1: births.add(j)
            continue
        p=col.bit_length()-1
        red[p]=col
        if p in births and d==2:
            births.remove(p)
            if simplices[p][0]<t: bars+=1
    assert not births
    return bars

def smallcycle(adj):
    for v in range(len(adj)):
      for a,b in combinations(adj[v],2):
        if b in adj[a]: return True
        if (adj[a]&adj[b])-{v}: return True
    return False

ngraph=nset=npos=nneg=0
for n in range(1,6):
  possible=list(combinations(range(n),2)); ne=len(possible)
  for mask in range(1<<ne):
    adj=[set() for i in range(n)]
    for k,(u,v) in enumerate(possible):
      if mask>>k&1:adj[u].add(v);adj[v].add(u)
    ds=distances(adj)
    if ds is None:continue
    ngraph+=1; g=mask.bit_count()-n+1
    good=not smallcycle(adj); maxbars=0
    for k in range(1,n+1):
      for L in combinations(range(n),k):
        count=count_bars(ds,L);nset+=1
        assert count<=g,(adj,L,count,g)
        if not good:assert count<g,(adj,L,count,g);nneg+=1
        else:npos+=1
        if k==n and good:assert count==g,(adj,L,count,g)
        maxbars=max(maxbars,count)
    assert (maxbars==g)==good
print("PASS",ngraph,"connected labeled graphs n≤5",nset,"landmark subsets",npos,"girth≥5/forest",nneg,"short-cycle")
