import random,itertools
def feasible(jobs,M,k):
    m=len(jobs[0]);caps=[{} for _ in range(m)]
    opts=list(itertools.combinations(range(m),k))
    def dfs(j):
        if j==len(jobs):return True
        for days in opts:
            keys=[(d,t) for d in days for t in range(*jobs[j][d])]
            if all(caps[d].get(t,0)<M for d,t in keys):
                for d,t in keys:caps[d][t]=caps[d].get(t,0)+1
                if dfs(j+1):return True
                for d,t in keys:caps[d][t]-=1
        return False
    return dfs(0)
def clone(jobs,M):
    out=[];start=0
    for j in jobs:
        a,b=j[0];p=b-a
        assert all(y-x==p for x,y in j)
        for _ in range(M+1):out.append(j+[(start,start+p)])
        start+=p
    return out
def pad(jobs):
    out=[];start=0
    for j in jobs:
        a,b=j[0];p=b-a;out.append(j+[(start,start+p)]);start+=p
    return out
rng=random.Random(1522)
checks=bad=0
for _ in range(80):
    n=rng.randrange(1,5);b=rng.randrange(1,4)
    jobs=[]
    for i in range(n):
        p=rng.randrange(1,3);starts=[rng.randrange(0,3) for _ in range(b)]
        jobs.append([(a,a+p) for a in starts])
    for M in (1,2):
        a=feasible(jobs,M,1)
        new=clone(jobs,M)
        assert feasible(new,M,1)==a
        assert all(y-x in (1,2) for j in new for x,y in j)
        assert feasible(pad(new),M,2)==a
        checks+=2;bad+=2*(not a)
print(dict(instances=80,checks=checks,infeasible=bad))
