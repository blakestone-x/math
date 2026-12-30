"""Exact-rational finite diagnostic for the compression lemma, not its proof."""
from fractions import Fraction as F
from random import Random

def distances(V, edges):
    d={(i,j):(F(0) if i==j else None) for i in V for j in V}
    for i,j,w in edges:
        if d[i,j] is None or w<d[i,j]:d[i,j]=d[j,i]=w
    for z in V:
        for x in V:
            for y in V:
                if d[x,z] is not None and d[z,y] is not None:
                    t=d[x,z]+d[z,y]
                    if d[x,y] is None or t<d[x,y]:d[x,y]=t
    return d

def response(d,v,e):
    i,j,w=e
    return min(d[v,i],d[v,j])+w

def comps(V, edges):
    adj={v:set() for v in V}
    for x,y,w in edges:adj[x].add(y);adj[y].add(x)
    unseen=set(V); groups=[]
    while unseen:
        v=min(unseen); C={v}; Q=[v];unseen.remove(v)
        while Q:
            x=Q.pop()
            for y in adj[x]&unseen:
                unseen.remove(y);C.add(y);Q.append(y)
        groups.append(C)
    return groups

def compress(V,edges,p,k,tau):
    S=sum(p);d=distances(V,edges);order=sorted(V,key=lambda x:(-p[x],x))
    H=set(order[:k]);L=set(V)-H;q=max([p[v] for v in L]+[F(0)])
    deleted=[e for e in edges if not any(p[v]>=response(d,v,e) for v in L)]
    residual=[e for e in edges if e not in deleted]
    result=[F(0)]*len(V)
    for u in H:result[u]=p[u]
    local_checks=0
    for C in comps(V,residual):
        ce=[e for e in residual if e[0] in C]
        R=sum(p[v] for v in C&L)
        if not ce:continue
        dd=distances(sorted(C),ce)
        for e in ce:
            assert any(p[v]>=response(dd,v,e) for v in C&L)
            local_checks+=1
        one,c=min((max(response(dd,v,e) for e in ce),v) for v in C)
        assert one<=R+q/2
        if R>tau:
            result[c]=max(result[c],one)
        else:
            if C&H:u=min(C&H);z=u
            else:
                e=next(e for e in deleted if (e[0] in C)!=(e[1] in C))
                z=e[0] if e[0] in C else e[1]
                u=next(v for v in sorted(H) if p[v]>=response(d,v,e))
            assert d[u,z]<=p[u]
            absorb=p[u]+2*R
            assert all(response(d,u,e)<=absorb for e in ce)
            result[u]=max(result[u],absorb)
    assert all(any(result[v]>=response(d,v,e) for v in V) for e in edges)
    assert sum(result)<=S+2*k*tau+q*S/(2*tau)
    assert sum(x>0 for x in result)<=k+S//tau
    return local_checks

rng=Random(1230);cases=checks=0
for n in range(2,10):
    V=list(range(n))
    for _ in range(50):
        ed={}
        for i in range(1,n):ed[rng.randrange(i),i]=F(rng.randrange(1,50),rng.randrange(1,12))
        for i in V:
            for j in range(i+1,n):
                if (i,j) not in ed and rng.random()<.25:ed[i,j]=F(rng.randrange(1,50),rng.randrange(1,12))
        edges=[(i,j,w) for (i,j),w in ed.items()]
        d=distances(V,edges)
        p=[rng.choice([F(0)]+[response(d,v,e) for e in edges]) for v in V]
        for e in edges:
            if not any(p[v]>=response(d,v,e) for v in V):
                v=rng.choice(e[:2]);p[v]=max(p[v],e[2])
        S=sum(p);active=sum(x>0 for x in p)
        for k in range(1,active+1):
            for tau in [S/20,S/5,S, F(1,7),F(rng.randrange(1,20),7)]:
                checks+=compress(V,edges,p,k,tau);cases+=1
print(f"400 connected rational-weight graphs; {cases} compression cases; {checks} residual local-edge checks: PASS")
