from functools import lru_cache
from itertools import combinations, product

@lru_cache(None)
def value(s,d):
    if not s:
        return 0 if d==0 else -1
    return max(value(s[:i]+s[i+1:],d-x) if x<d else
               -value(s[:i]+s[i+1:],x-d) for i,x in enumerate(s))

@lru_cache(None)
def all_pass(s,d):
    if not s:
        return True
    if s[0]<d:
        return False
    return all(all_pass(s[:i]+s[i+1:j]+s[j+1:],abs(d+y-x))
               for i,x in enumerate(s) for j,y in enumerate(s) if i<j) and all(
               all_pass(s[:i]+s[i+1:j]+s[j+1:],abs(d+x-y))
               for i,x in enumerate(s) for j,y in enumerate(s) if i<j)

def width_star(s):
    r=len(s)//2
    return sum(s[r+1:])-sum(s[1:r])

count=0
for size in (2,4,6):
    for s in combinations(range(1,10),size):
        for d in range(s[0]+2):
            assert all_pass(s,d)==(s[0]>=d+width_star(s))
            count+=1
print(count,"exact legal all-group height checks")

count=0
for L in range(3,36):
    for g in range(2,41):
        s=(L,L+1,L+g,L+g+1)
        for d in range(L+1):
            if d==0: pred=0
            elif d==1: pred=1 if L<=g else -1
            elif d==2: pred=0 if g==2 or L<=g+1 else -1
            elif d<L: pred=-1
            elif 2*g==L: pred=0
            else: pred=1 if L<2*g and g<=L else -1
            assert value(s,d)==pred
            if d==1 and pred==1:
                def start(i):
                    x=s[i]
                    return -value(s[:i]+s[i+1:],x-d)
                assert [i for i in range(4) if start(i)==1]==[1]
            count+=1
        value.cache_clear()
print(count,"two-pair exact values with independent single-pick minimax")

def cutoff(gaps):
    f=[0,1]
    for gap in gaps:
        f.append(f[-1]+1 if gap<=f[-1]+1 else f[-2])
    return f[-1]

count=0
for r in range(1,5):
    for gaps in product((2,3,5,10),repeat=r-1):
        A=[0]
        for gap in gaps: A.append(A[-1]+gap)
        S=tuple(x+j for x in A for j in (0,1))
        for d in range(r+3):
            L=max(1,d+width_star(S))
            B=tuple(x+L for x in S)
            f=cutoff(gaps)
            expect=1 if d==0 and r%2 else 0 if (d+r)%2==0 and d<=f else -1
            assert value(B,d)==expect
            assert value(tuple(x+100 for x in B),d)==expect
            count+=1
        value.cache_clear()
print(count,"paired boundary and high-translate value comparisons")
