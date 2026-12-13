from itertools import permutations, combinations
def cert(p):
    m=len(p)
    reps={}; bits={}; amb={}
    for k in range(m+1):
        for X in combinations(range(m),k):
            vals=tuple(p[x] for x in X)
            a=tuple(sorted(vals).index(v) for v in vals)
            b=sum(1<<x for x in X)
            if a not in reps: reps[a]=b; amb[a]=0
            bits[b]=a
            for z in range(m):
                mask=(1<<z)-1
                if (b&mask).bit_count()!=(reps[a]&mask).bit_count():
                    amb[a]|=1<<z
    R=set(reps.values()); up=set(); down=0
    for X in R:
        for z in range(m):
            Y=X^(1<<z)
            if Y in R: continue
            if Y<X: down+=1; continue
            a=bits[Y]; key=(a,z)
            assert amb[a]&(1<<z) and key not in up
            up.add(key)
    assert len(up)-down==sum(m-2*b.bit_count() for b in R)
    return sum(x.bit_count() for x in amb.values()),len(up),down

if __name__=='__main__':
    for n in range(1,8):
        count=0; best=(0,1)
        for p in permutations(range(1,n+1)):
            s,u,d=cert(p); count+=1
            if d*best[1]>best[0]*s: best=(d,s)
        print(n,count,*best)
    assert cert((3,1,2))==(3,3,4)
    assert cert((6,3,1,7,4,2,5))==(67,20,111)
