"""Finite regression checks; the manuscript proofs establish the general theorem."""
from itertools import combinations, product
from random import Random

def geom(job, g):
    a,l,b=job
    return (g-a,g+l+b),((g-a,g),(g+l,g+l+b))
def overlap(a,b):return max(a[0],b[0])<min(a[1],b[1])
def pair_ok(jobs,u,v,x,y,adj):
    a,p=geom(jobs[u],x);b,q=geom(jobs[v],y)
    return not any(overlap(i,j) for i in p for j in q) and (adj or not overlap(a,b))
def brute(jobs,E):
    total=sum(map(sum,jobs)); n=len(jobs); pairs=list(combinations(range(n),2)); best=total
    for g in product(*(range(a,total-l-b+1) for a,l,b in jobs)):
        if min(g[i]-jobs[i][0] for i in range(n))!=0: continue
        makespan=max(g[i]+jobs[i][1]+jobs[i][2] for i in range(n))
        if makespan>=best:continue
        if all(pair_ok(jobs,u,v,g[u],g[v],(u,v) in E) for u,v in pairs):best=makespan
    return best
def certificate(jobs,E):
    n=len(jobs);L=max(j[1] for j in jobs); total=sum(map(sum,jobs));best=total
    options=[0]+[d for d in range(-L,L+1) if d];pairs=sorted(E)
    for labels in product(options,repeat=len(pairs)):
        H={p:d for p,d in zip(pairs,labels) if d}
        def d(u,v):return H.get((u,v),-H.get((v,u),0))
        if any(not pair_ok(jobs,u,v,0,delta,True) or not overlap(geom(jobs[u],0)[0],geom(jobs[v],delta)[0]) for (u,v),delta in H.items()):continue
        # For n<=4, chordality iff no induced four-cycle.
        if n==4 and len(H)==4 and all(sum(bool(d(i,j)) for j in range(n))==2 for i in range(n)):continue
        ok=True
        for u,v,w in combinations(range(n),3):
            if d(u,v) and d(v,w) and d(w,u) and d(u,v)+d(v,w)+d(w,u):ok=False
        if not ok:continue
        for v in range(n):
            for u,w in combinations([u for u in range(n) if d(u,v)],2):
                if not d(u,w) and overlap(geom(jobs[u],0)[0],geom(jobs[w],d(u,v)+d(v,w))[0]):ok=False
        if not ok:continue
        g={}
        for i in range(n):
            if i in g:continue
            g[i]=0; stack=[i]
            while stack:
                u=stack.pop()
                for v in range(n):
                    if not d(u,v):continue
                    if v in g:assert g[v]==g[u]+d(u,v)
                    else:g[v]=g[u]+d(u,v);stack.append(v)
        saved=0
        for j in range(n):
            span=geom(jobs[j],g[j])[0]
            for t in range(-L,L):
                x=g[j]+t
                if span[0]<=x<span[1] and any(d(i,j)>0 and geom(jobs[i],g[i])[0][0]<=x<geom(jobs[i],g[i])[0][1] for i in range(n)):
                    saved+=1
        best=min(best,total-saved)
    return best
rng=Random(20261230)
count=0
for n,repeat in [(2,90),(3,90),(4,35)]:
    for _ in range(repeat):
        jobs=[(rng.randint(1,2),rng.randint(0,2),rng.randint(1,2)) for i in range(n)]
        E={p for p in combinations(range(n),2) if rng.randrange(2)}
        x=brute(jobs,E);y=certificate(jobs,E)
        assert x==y,(jobs,E,x,y)
        count+=1
# Exhaustive/random clipping tests at every relevant local scale.
clip=0
for L in range(1,6):
    M=4*L+1
    for _ in range(2000):
        jobs=[(rng.randint(1,9*L+4),rng.randint(0,L),rng.randint(1,9*L+4)) for i in range(2)]
        clipped=[(min(a,M),l,min(b,M)) for a,l,b in jobs]
        g=rng.randint(-2*L,2*L)
        assert pair_ok(jobs,0,1,0,g,True)==pair_ok(clipped,0,1,0,g,True)
        assert overlap(geom(jobs[0],0)[0],geom(jobs[1],g)[0])==overlap(geom(clipped[0],0)[0],geom(clipped[1],g)[0])
        clip+=1
print(f'CTS brute schedule versus local certificate: {count} instances')
print(f'Local clipping tests: {clip}')
print('PASS')
