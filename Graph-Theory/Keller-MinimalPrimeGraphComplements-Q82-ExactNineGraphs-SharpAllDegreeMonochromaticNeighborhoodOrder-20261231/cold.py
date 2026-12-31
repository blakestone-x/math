from collections import Counter
from itertools import permutations
def graph(mask):
    items=[(i//6,i%6+1) for i in range(12) if mask>>i&1]
    n=4+len(items)
    adj=[set() for _ in range(n)]
    def add(i,j): adj[i].add(j);adj[j].add(i)
    for j in (1,2,3):add(0,j)
    for i,(p,t) in enumerate(items,4):
        for j in range(3):
            if t>>j&1:add(i,j+1)
    for i,(p,t) in enumerate(items,4):
        for j,(q,u) in enumerate(items,4):
            if i<j and p!=q and not t&u:add(i,j)
    return adj
def colorable(adj,k):
    n=len(adj);order=sorted(range(n),key=lambda x:-len(adj[x]));c=[-1]*n
    def dfs(i):
        if i==n:return True
        v=order[i];used={c[w] for w in adj[v]}
        for col in range(k):
            if col not in used:
                c[v]=col
                if dfs(i+1):return True
        c[v]=-1
        return False
    return dfs(0)
def sat(adj):
    for i in range(len(adj)):
        for j in range(i+1,len(adj)):
            if j in adj[i] or adj[i]&adj[j]:continue
            adj[i].add(j);adj[j].add(i)
            ok=colorable(adj,3)
            adj[i].remove(j);adj[j].remove(i)
            if ok:return False
    return True
def key(mask):
    vals=[]
    for perm in permutations(range(3)):
        for swap in range(2):
            m=0
            for i in range(12):
                if not mask>>i&1:continue
                p,t=i//6,i%6+1
                u=sum(1<<perm[j] for j in range(3) if t>>j&1)
                m|=1<<((p^swap)*6+u-1)
            vals.append(m)
    return min(vals)
s=[];count=0; reps={}
for mask in range(4096):
    a=graph(mask)
    if min(map(len,a))<3 or len({frozenset(x) for x in a})<len(a) or colorable(a,2):continue
    count+=1
    if sat(a):
        s.append(mask)
        reps[key(mask)]=tuple(sorted(map(len,a)))
print(count,len(s),Counter(len(graph(m)) for m in s))
print(sorted(reps.items()))
assert count==157 and len(s)==44 and sorted(reps)==[248,360,504,715,1530,2031,2046,2047,4095]
assert len(set(reps.values()))==9
