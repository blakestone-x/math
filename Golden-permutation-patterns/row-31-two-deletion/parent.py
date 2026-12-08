"""Pinned row-30 ancestor and the exact next-step candidate convention."""
from itertools import combinations
PARENT = (12,25,4,17,30,9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20)
N = len(PARENT)
SCORE = 781_538_861
PROFILE = (1,2,6,24,120,720,5040,40290,349683,2598877,12244541,35177607,
           69333827,104171759,126801898,129133830,111951346,83403013,
           53631815,29789341,14256392,5845500,2035061,593732,142505,27405,
           4060,435,30,1)
assert sum(PROFILE)==SCORE
def candidate(c,g):
    p=PARENT[c:]+PARENT[:c]
    return p[:g]+(N+1,)+p[g:]
def breadth(q,circular=False):
    n=len(q)
    return min(abs(q[i]-q[j])+(min(j-i,n-j+i) if circular else j-i)
               for i in range(n) for j in range(i+1,n))
def circular_deletion_pattern(q,deletion_set):
    a=tuple(x-sum(y<x for y in deletion_set) for x in q if x not in deletion_set)
    i=a.index(1)
    return a[i:]+a[:i]
PAIRS=(((1,2,5),(3,30,31)),((1,2,18),(16,30,31)))
if __name__=="__main__":
    for e in range(N):
        q=candidate(0,e)
        survives=tuple(circular_deletion_pattern(q,a)==circular_deletion_pattern(q,b)
                       for a,b in PAIRS)
        print(e,(PARENT[e-1], PARENT[e]),breadth(q,True), *map(int,survives))
    print("candidate coverage",len({candidate(c,g) for c in range(N) for g in range(N+1)}))
    print("linear failures",sum(breadth(candidate(c,g))<4 for c in range(N) for g in range(N+1)))
