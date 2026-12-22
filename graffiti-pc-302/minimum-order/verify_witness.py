"""Independent exact check of the previously submitted 18-vertex witness.
Source: tearlostnethersea, immutable 24e5be477d7c041803a0d757fd94e2ca6aa3802b.
This verifies sharpness only; the manuscript proves the lower bound analytically.
Python 3.10+, standard library only.
"""
from itertools import combinations
from collections import deque
n = 18
labels = ['a']+[f'b{i}' for i in range(1,4)]+[f'c{i}' for i in range(1,4)]+['x','t']+[f'{z}{i}' for i in range(1,4) for z in ('u','y','z')]
idx = {x:i for i,x in enumerate(labels)}
adj = [0]*n
def add(x,y):
    i,j=idx[x],idx[y]
    adj[i] |= 1<<j
    adj[j] |= 1<<i
for x,y in combinations(labels[:7],2): add(x,y)
add('a','t')
for i in range(1,4):
    u,y,z,b,c=(f'{s}{i}' for s in ('u','y','z','b','c'))
    for p,q in [('x',u),(u,'a'),(u,y),(y,z),(y,b),(z,c)]: add(p,q)
full=(1<<n)-1
def is_td(S):
    x=0
    for v in S:x|=adj[v]
    return x==full
for k in range(1,n+1):
    witness=next((S for S in combinations(range(n),k) if is_td(S)),None)
    if witness is not None:
        gamma=k;break
def even_count(s):
    dist=[-1]*n;dist[s]=0;todo=deque([s])
    while todo:
        i=todo.popleft()
        for j in range(n):
            if adj[i]>>j&1 and dist[j]<0:dist[j]=dist[i]+1;todo.append(j)
    assert min(dist)>=0
    return sum(d%2==0 for d in dist)
def clique(mask):
    if mask==0:return 0
    v=(mask&-mask).bit_length()-1
    return max(clique(mask&~(1<<v)),1+clique(mask&adj[v]))
ev=[even_count(i) for i in range(n)]
lam=[clique(full&~(adj[i]|(1<<i))) for i in range(n)]
print('order',n,'edges',sum(x.bit_count() for x in adj)//2)
print('total domination number',gamma,'witness',[labels[i] for i in witness])
print('even counts',ev,'minimum',min(ev))
print('local complement independence values',lam,'max frequency',lam.count(max(lam)))
assert gamma==7 and min(ev)==5 and lam.count(max(lam))==1 and max(lam)==7
assert sum(x.bit_count() for x in adj)//2==40
print('PASS')
