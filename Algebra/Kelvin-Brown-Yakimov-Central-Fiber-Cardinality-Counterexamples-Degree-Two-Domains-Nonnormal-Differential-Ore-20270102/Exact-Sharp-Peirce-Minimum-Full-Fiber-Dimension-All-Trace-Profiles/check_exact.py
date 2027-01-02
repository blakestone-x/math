"""Exact finite diagnostic for the parity bound, not a proof of it."""
from itertools import combinations
def comps(n,s):
    if s==1:
        yield (n,)
    else:
        for a in range(n+1):
            yield from ((a,)+v for v in comps(n-a,s-1))
total=0
for n in range(2,10):
    count=0; lowest=None
    for s in range(2,6):
        for u,v in combinations(comps(n,s),2):
            if not all(a or b for a,b in zip(u,v)) or not any(a and b for a,b in zip(u,v)): continue
            count+=1
            L=sum(max(a*c,b*d) for a,b in zip(u,v) for c,d in zip(u,v))
            assert L>=n*n+n+(n%2==0), (n,u,v,L)
            lowest=L if lowest is None else min(lowest,L)
    assert lowest==n*n+n+(n%2==0)
    total+=count
    print(n,count,lowest)
print('Exact connected labelled two-row profiles:',total)
