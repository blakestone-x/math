from itertools import combinations
from functools import lru_cache
V=list(range(15))
P=list(combinations(V,2))
def edge(a,b): return tuple(sorted((a,b)))
def pos(k): return 7*k%15
def opposite(e,f):
    u=sorted((*e,*f))
    if len(set(u)) != 4: return ()
    q=(edge(u[0],u[2]),edge(u[1],u[3]))
    return () if e in q else q
for mask in range(256):
    b={i+1 for i in range(8) if mask>>i&1}
    if any(j-i in (1,3) for i,j in combinations(sorted(b),2)): continue
    if int(f'{mask:08b}'[::-1],2)<mask: continue
    U={edge(pos(i-1),pos(i+2)) if i in b else edge(pos(i),pos(i+1)) for i in range(10)}
    A={i for u in U for i in u}
    K={edge(pos(i),pos(i+1)) for i in b|{-1,10}}
    trap={edge(0,10),edge(3,7)}
    assert {edge(0,7),edge(3,10)}<=U or not all(t not in U for t in trap)
    assert not A.intersection({1,2,8,9})
    C=[e for e in P if set(e)&A and e not in U and all(set(opposite(e,u))<=U for u in U)]
    if not K<=set(C):
        print(mask,'impossible'); continue
    def compatible(e,f): return not (opposite(e,f) and not (set(opposite(e,f))&U)) and {e,f}!=trap
    if not all(compatible(e,f) for e,f in combinations(K,2)):
        print(mask,'impossible'); continue
    C=[e for e in C if e not in K and all(compatible(e,f) for f in K)]
    M=[sum(1<<j for j,f in enumerate(C) if j>i and compatible(e,f)) for i,e in enumerate(C)]
    @lru_cache(None)
    def largest(B):
        if not B: return 0
        x=B&-B
        i=x.bit_length()-1
        return max(largest(B^x),1+largest(B&M[i]))
    result=len(K)+largest((1<<len(C))-1)
    print(mask,result,result+4)
