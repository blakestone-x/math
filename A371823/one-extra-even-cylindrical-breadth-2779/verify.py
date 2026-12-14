"""Threshold plus one: exhaustive diagnostics, not a premise for t>=3."""
from itertools import combinations, permutations
from math import factorial

def breadth_ok(pos,r):
    m=len(pos)
    return all(j-i+min(abs(pos[j]-pos[i]),m-abs(pos[j]-pos[i]))>=r
               for i,j in combinations(range(m),2))

def words(m,r):
    p=[0]*m
    total=(1<<m)-1
    masks={}
    def dfs(i,used):
        if i==m:
            yield tuple(p)
            return
        left=total^used
        for d in range(1,min(r-2,i)+1):
            b=p[i-d]
            key=d,b
            if key not in masks:
                masks[key]=sum(1<<x for x in range(m)
                               if d+min(abs(x-b),m-abs(x-b))>=r)
            left&=masks[key]
        while left:
            bit=left&-left
            left^=bit
            p[i]=bit.bit_length()-1
            yield from dfs(i+1,used|bit)
    yield from dfs(1,1)

def predicted(t):
    N=2*t*t
    for pi_tail in permutations(range(1,t)):
        pi=(0,)+pi_tail
        for sign in (-1,1):
            p=[sign*(i+2*t*pi[i%t])%N for i in range(N)]
            assert len(set(p))==N and breadth_ok(p,2*t)
            yield tuple(p)+(N,)
            yield (0,)+tuple(x+1 for x in p[1:])+(1,)

for t in (2,3,4,5):
    N=2*t*t
    expect=set(predicted(t))
    seen=set(words(N+1,2*t))
    assert expect==seen and len(seen)==4*factorial(t-1)
    for p in seen:
        assert p[0]==0 and p[-1] in (1,N)
        assert breadth_ok(p,2*t)
        reduced=tuple(x-(x>p[-1]) for x in p[:-1])
        assert breadth_ok(reduced,2*t)
    print("even threshold",2*t,"length",N+1,"normalized words",len(seen),"all max-deletable")

odd=list(words(6,3))
assert len(odd)==10
assert sum(breadth_ok(tuple(x-(x>p[-1]) for x in p[:-1]),3) for p in odd)==6
print("negative low odd control: length 6, only 6 of 10 max-deletable")
