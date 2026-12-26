from itertools import product

def block_cost(v, sign):
    n=len(v)
    if all(x==sign for x in v):
        return n
    i=next(i for i in range(n) if v[i]!=sign)
    cost=0
    run=0
    for j in range(1,n+1):
        if v[(i+j)%n]==sign:
            run+=1
        else:
            cost+=(run+1)//2
            run=0
    return cost

cases=extreme=0
for N in range(3,12):
    for v in product((-1,0,1),repeat=N):
        if 1 not in v or -1 not in v:
            continue
        r=max(block_cost(v,1),block_cost(v,-1))
        if N<=2*r:
            continue
        I=[i for i,x in enumerate(v) if x]
        gaps=[(j-i)%N for i,j in zip(I,I[1:]+I[:1]) if v[i]!=v[j]]
        assert len(gaps)<=2*r
        cases+=1
        if len(gaps)==2*r:
            assert 4*r*max(gaps)>=N
            extreme+=1
print(cases,extreme)
