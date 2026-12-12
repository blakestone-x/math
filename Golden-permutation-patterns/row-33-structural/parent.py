"""Pinned row-32 ancestor and the literal next greedy candidate convention."""
from itertools import combinations
PARENT=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
N=len(PARENT)
SCORE=3_253_746_652
PROFILE=(1, 2, 6, 24, 120, 720, 5040, 40314, 358599, 3083439, 18868450, 70017136, 169622989, 302450260, 429769835, 508196433, 511942833, 445181845, 336655883, 222177948, 128034733, 64297865, 28013479, 10514146, 3365546, 906181, 201376, 35960, 4960, 496, 32, 1)
assert sum(PROFILE)==SCORE
def candidate(c,g):
    p=PARENT[c:]+PARENT[:c]
    return p[:g]+(N+1,)+p[g:]
def breadth(q,circular=False):
    n=len(q)
    return min(abs(q[i]-q[j])+(min(j-i,n-j+i) if circular else j-i)
               for i in range(n) for j in range(i+1,n))
def circular_deletion_pattern(q,D):
    w=tuple(x-sum(y<x for y in D) for x in q if x not in D)
    j=w.index(1)
    return w[j:]+w[:j]
PAIRS=(((1,2,5),(3,32,33)),((1,2,18),(16,32,33)))
if __name__=="__main__":
    for e in range(N):
        q=candidate(0,e)
        ok=tuple(circular_deletion_pattern(q,a)==circular_deletion_pattern(q,b) for a,b in PAIRS)
        print(e,(PARENT[e-1],PARENT[e]),breadth(q,True),*map(int,ok))
    print("coverage",len({candidate(c,g) for c in range(N) for g in range(N+1)}))
    print("linear failures",sum(breadth(candidate(c,g))<4 for c in range(N) for g in range(N+1)))
    print("circular failures",sum(breadth(candidate(c,g),True)<4 for c in range(N) for g in range(N+1)))
