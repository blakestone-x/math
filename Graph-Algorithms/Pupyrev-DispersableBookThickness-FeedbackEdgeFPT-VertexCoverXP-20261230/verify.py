from itertools import combinations
from random import Random
R=Random(121230)
def sweep(events, k, forb):
    # Pair labels 0..r-1 occur twice. Neutral events None.
    order=[]; new_edges=[]; last={}; active=[]; seen=set(); A=None; count=0
    def block(labels, colors):
        nonlocal count
        fresh={}
        for d in labels:
            v=('new',count); count+=1; order.append(v); fresh[d]=v
        for d in labels:
            new_edges.append((last[d],fresh[d],colors[d]))
        last.update(fresh)
    for i,d in enumerate(events):
        x=('old',i); p=R.choice([c for c in range(k) if c not in forb[i]])
        ending=d is not None and d in seen
        starting=d is not None and d not in seen
        if active and A==p:
            B=R.choice([c for c in range(k) if c!=A])
            active=active[::-1]; block(active,{e:B for e in active}); A=B
        if ending and active[-1]!=d:
            B,C=R.sample([c for c in range(k) if c!=A],2)
            active=[d]+[e for e in active[::-1] if e!=d]
            block(active,{e:B if e==d else C for e in active})
            active=active[::-1]; block(active,{e:A for e in active})
        order.append(x)
        if ending:
            assert active[-1]==d
            new_edges.append((last.pop(d),x,p)); active.pop()
        active=active[::-1]
        if starting:
            seen.add(d); active=[d]+active; last[d]=x
        if active:
            block(active,{e:p for e in active}); A=p
        else:A=None
    assert not active and not last
    return order,new_edges
def conflicts(edges,order):
    p={x:i for i,x in enumerate(order)}
    for (a,b,c),(d,e,f) in combinations(edges,2):
        if c!=f:continue
        if len({a,b,d,e})<4:return (a,b,c),(d,e,f),'matching'
        a,b=sorted((p[a],p[b]));d,e=sorted((p[d],p[e]))
        if a<d<b<e or d<a<e<b:return (a,b,c),(d,e,f),'cross'
    return None
n=0; maxnew=0
for _ in range(15000):
    r=R.randint(1,8); neutral=R.randrange(3)
    # At most 2r vertices; neutral corresponds to paths not reconnected.
    events=[d for d in range(r) for _ in (0,1)]+[None]*neutral
    R.shuffle(events);k=R.randrange(3,8)
    forb=[set(R.sample(range(k),2 if x is None else 1)) for x in events]
    a,edges=sweep(events,k,forb)
    assert conflicts(edges,a) is None
    # Every actual old edge individually must be compatible with all new ones:
    # place the other endpoint on either exterior side, on each forbidden color.
    for i,F in enumerate(forb):
        for c in F:
            for side in ('L','R'):
                z=('external',side,i,c)
                full=([z]+a if side=='L' else a+[z])
                pos={v:j for j,v in enumerate(full)};a0,b0=sorted((pos[('old',i)],pos[z]))
                for u,v,pg in edges:
                    if pg!=c:continue
                    assert ('old',i) not in (u,v)
                    a1,b1=sorted((pos[u],pos[v]));assert not (a0<a1<b0<b1 or a1<a0<b1<b0)
    # Each paired endpoint is joined by exactly one path, neutral isolated.
    adj={v:[] for v in a}
    for u,v,c in edges:
        adj[u].append(v);adj[v].append(u)
    for d in range(r):
        i,j=[i for i,e in enumerate(events) if d==e]
        start=('old',i); target=('old',j); prev=None;v=start
        while v!=target:
            nxt=[w for w in adj[v] if w!=prev]; assert len(nxt)==1
            prev,v=v,nxt[0]
        assert len(adj[v])==1
    for i,d in enumerate(events):
        if d is None: assert not adj[('old',i)]
    n+=1;maxnew=max(maxnew,len(a)-len(events))
print(f'{n} seeded regional sweep layout checks passed; max new vertices {maxnew}')
