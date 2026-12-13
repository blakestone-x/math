from itertools import product, combinations
from collections import Counter
import heapq

def partitions(n, lo=2):
    if n == 0:
        yield ()
    for i in range(lo,n+1):
        for seq in partitions(n-i,i):
            yield (i,)+seq

def decode(n,w):
    d=[1]*n
    for x in w:d[x]+=1
    free=[x for x in range(n) if d[x]==1]
    heapq.heapify(free)
    g=[set() for _ in range(n)]
    for x in w:
        v=heapq.heappop(free)
        g[x].add(v);g[v].add(x)
        d[x]-=1
        if d[x]==1:heapq.heappush(free,x)
    i,j=free
    g[i].add(j);g[j].add(i)
    return g

def depth(g,x):
    d={x:0};q=[x]
    for v in q:
        for y in g[v]:
            if y not in d:d[y]=d[v]+1;q.append(y)
    return max(d.values())

parts=sorted(s for s in partitions(8) if len(s)>1)
assert set(parts)=={(2,6),(3,5),(4,4),(2,2,4),(2,3,3),(2,2,2,2)}
print('Disconnected partitions:',parts)
for n in (2,3,4,5,6):
    groups=Counter()
    for w in product(range(n),repeat=n-2):
        g=decode(n,w)
        e=[depth(g,i) for i in range(n)]
        d=max(e)
        if d<=2: assert max(map(len,g))==n-1
        if d==3:
            internal=[i for i,row in enumerate(g) if len(row)>1]
            assert len(internal)==2 and internal[0] in g[internal[1]]
        if d==4 and n==6:
            c,=[i for i,row in enumerate(g) if len(row)==3]
            assert sorted(map(len,g))==[1,1,1,2,2,3] and e[c] in (2,3)
            groups[(d,e[c])]+=1
        else:
            if d==n-1: assert max(map(len,g))<=2
            groups[(d,0)]+=1
    assert sum(groups.values())==n**(n-2)
    print(n,sorted(groups.items()))
