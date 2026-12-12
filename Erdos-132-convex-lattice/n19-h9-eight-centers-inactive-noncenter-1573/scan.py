"""All hull vertices active, only 8 allowed not to be a center."""
from collections import Counter
from itertools import combinations

H=range(9)
T=8
edges=list(combinations(H,2))

def pair(i,j):
    return min(i,j),max(i,j)

def crosses(e,f):
    a,b=e
    c,d=f
    return a<c<b<d or c<a<d<b

def fan(i,neighbors):
    return sorted(neighbors,key=lambda j:(j-i)%9)

def graphs(G,tail):
    N=[{a+b-i for a,b in G if i in (a,b)} for i in H]
    if all(N) and all(x==T for i in H for x in fan(i,N[i])[1:-1]):
        yield set(G),N
    for k,e in enumerate(tail):
        a,b=e
        if len((N[a]|{b})-{T})>2 or len((N[b]|{a})-{T})>2:continue
        later=[f for f in tail[k+1:] if set(e)&set(f) or crosses(e,f)]
        yield from graphs(G+[e],later)

def diagonal(e,f,G,need):
    if set(e)&set(f) or crosses(e,f):return True
    a,b,c,d=sorted(e+f)
    return len({(a,c),(b,d)}&G)>=need

def marks(G,N):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for k in range(8,11):
        for seq in combinations(cand,k):
            if not all(diagonal(e,f,G,1) for e,f in combinations(seq,2)):continue
            U=set(seq)
            for i in H:
                hits={a+b-i for a,b in U if i in (a,b)}
                if any(v!=T and v in hits for v in fan(i,N[i]|hits)[1:-1]):break
            else:yield U

def word(E):
    return ''.join(str(i)+str(j) for i,j in sorted(E))

def canonical(G,U):
    # T may move here. All subsequent arguments must allow any T.
    return min(tuple(word({pair((s*i+b)%9,(s*j+b)%9) for i,j in E})
                     for E in (G,U)) for s in (-1,1) for b in H)

count=Counter()
ng=0
for G,N in graphs([],edges):
    ng+=1
    for U in marks(G,N):count[canonical(G,U)]+=1
print('graphs',ng,'labels',sum(count.values()))
for (g,u),n in sorted(count.items()):print(g,u,n)
