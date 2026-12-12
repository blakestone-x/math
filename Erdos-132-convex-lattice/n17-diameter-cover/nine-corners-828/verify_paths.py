"""Combinatorics of the saturated 5 by 5 active diameter path."""
from itertools import product
from collections import Counter
paths=Counter();saturated=Counter()
for steps in product((0,1),repeat=8):
    if sum(steps)!=4:continue
    i=j=0;path=[(0,0)]
    for s in steps:
        if s:i+=1
        else:j+=1
        path.append((i,j))
    T=sum(a!=b for a,b in zip(steps,steps[1:]))
    missing=set()
    for a,b,c in zip(path,path[1:],path[2:]):
        if a[0]!=c[0] and a[1]!=c[1]:
            missing.add((a[0]+c[0]-b[0],a[1]+c[1]-b[1]))
    edge=set(path)
    both={(i,j) for i in range(5) for j in range(5) if (i,j) not in edge
        and any((i,e) in edge for e in (j-1,j+1))
        and any((e,j) in edge for e in (i-1,i+1))}
    assert both==missing and len(both)==T
    paths[T]+=1
    if T>=6:saturated[T]+=1
print("valid active paths by turns:",dict(sorted(paths.items())))
print("after at most six nonextreme incidences:",dict(sorted(saturated.items())))
# Symbolic endpoint-order consequences for a strictly coordinatewise increasing D.
opts=[]
for p,bp,qq,bq in product((0,1),repeat=4):
    first=(p,bq);second=(bp,qq)
    if first!=second and (all(x<=y for x,y in zip(first,second)) or all(x>=y for x,y in zip(first,second))):continue
    opts.append((p,bp,qq,bq))
assert len(opts)==6
assert sorted(map(sum,opts))==[0,2,2,2,2,4]
print("allowed endpoint patterns in order A1,B5,A5,B1:",opts)
