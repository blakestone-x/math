"""At least two eligible hinges and at least seven marks."""
from collections import Counter
from itertools import combinations
H=range(9)
C=set(range(8))
T=8
edges=list(combinations(H,2))

def graphs(G,tail):
    N=[{a+b-i for a,b in G if i in (a,b)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E))
count=Counter()
for G,N in graphs((),edges):
    active=bool(N[T])
    count[active,'graphs']+=1
    hinges=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
    if len(hinges)<2:continue
    count[active,'hinges',len(hinges)]+=1
    if not active:
        assert len(hinges)==2
        hubs={i for i in C if len(N[i])==2}
        assert len(hubs)==2 and all(len(N[i])==1 for i in C-hubs)
        assert all(N[i]<=C-hubs for i in hubs)
        assert {tuple(sorted(N[i])) for i in hubs}==set(hinges)
        print('inactive',show(G),show(hinges))
        continue
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    count[active,'candidate pairs',len(cand)]+=1
    assert len(cand)<7
print(sorted(count.items()))
