# Exact integer circle lift vs direct bipartite BFS
# Projective half-circumference P=1000003. Distinct projected positions,
# odd R gives tolerance r=R/2, so no endpoint ambiguities.
import random,bisect
rng=random.Random(8831)
P=1000003
for trial in range(10000):
    n=rng.randrange(1,70)
    R=2*rng.randrange(1,P//2)+1
    xs=rng.sample(range(P),n)
    marks=[rng.randrange(2) for _ in range(n)]
    angles=[x+m*P for x,m in zip(xs,marks)]
    lift=[[],[]]
    for x,m in zip(xs,marks):
        for k in range(-3,4):
            lift[m^(k%2)].append(2*(x+k*P))
    for m in range(2): lift[m].sort()
    bad=False
    for m in range(2):
        p,q=lift[m],lift[1-m]
        for a,b in zip(p,p[1:]):
            if 0<=a<2*P and b-a>R:
                if b-a>=2*R or bisect.bisect_left(q,b-R)>=bisect.bisect_left(q,a+R):
                    bad=True
    color=[-1]*n
    bip=True
    for i in range(n):
        if color[i]>=0: continue
        color[i]=0
        queue=[i]
        while queue and bip:
            u=queue.pop()
            for v in range(n):
                if u==v or 2*abs(abs(angles[u]-angles[v])-P)>=R: continue
                if color[v]<0: color[v]=color[u]^1; queue.append(v)
                elif color[v]==color[u]: bip=False; break
        if not bip: break
    assert bip==bad,(trial,n,R,bip,bad)
print('10000 exact integer tests PASS')
