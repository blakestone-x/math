"""Exact finite diagnostics for the structural construction."""
from itertools import combinations, product
from random import Random

def fano_and_lift():
    lines={tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,8),2)}
    missing=(1,2,3)
    retained=lines-{missing}
    sol=[s for s in product((0,1),repeat=7) if all(sum(s[x-1] for x in c)==1 for c in retained)]
    assert sol==[(1,1,1,0,0,0,0)]
    lifted=[]
    for c in sorted(retained):
        x,y,z=c
        lifted.extend(((x,i),(y,j),(z,(i+j)%8)) for i in range(8) for j in range(8))
    seen=set(); deg={}
    for c in lifted:
        for v in c: deg[v]=deg.get(v,0)+1
        for p in combinations(sorted(c),2):
            assert p not in seen; seen.add(p)
    assert all(d in (16,24) for d in deg.values())
    assert all(sum(sol[0][v-1] for v,i in c)==1 for c in lifted)
    return len(lifted),len(seen)

def line_vc(n,E):
    adj=[set() for _ in range(n)]
    for u,v in E: adj[u].add(v);adj[v].add(u)
    if any(len(x)>3 for x in adj) or any(adj[u]&adj[v] for u,v in E): return False
    S=next(set(c) for k in range(n+1) for c in combinations(range(n),k) if all(u in c or v in c for u,v in E))
    # Find required orientation explicitly by exhaustive internal-edge orientations.
    internal=[e for e in E if set(e)<=S]
    orientation=None
    for b in product((0,1),repeat=len(internal)):
        arcs=[e if d else e[::-1] for e,d in zip(internal,b)]
        out={v:[] for v in S}
        for u,v in arcs: out[u].append(v)
        if all(len(w)!=1 or not out[w[0]] for w in out.values()):
            orientation=arcs;break
    assert orientation is not None
    assigned={}
    for e in E:
        if e in internal: assigned[e]=(e if e in orientation else e[::-1])[1]
        else: assigned[e]=next(x for x in e if x in S)
    assert set(assigned.values())==S
    local=[]
    for x in range(n):
        star=[e for e in E if x in e]
        a=[e for e in star if assigned[e]==x]
        if len(a)<=1:
            if len(star)>=2: local.append(tuple(star))
        elif len(a)==len(star): pass
        else:
            assert len(star)==3 and len(a)==2
            e=next(e for e in star if e not in a)
            local.extend(((e,a[0]),(e,a[1])))
    # Construct actual simple root via Krausz labels, padding edges with private endpoints.
    membership={e:[] for e in E}
    for i,Q in enumerate(local):
        for e in Q: membership[e].append(i)
    nxt=len(local); root={}
    for e in E:
        L=membership[e]
        assert len(L)<=2
        while len(L)<2: L.append(nxt);nxt+=1
        root[e]=tuple(L)
    assert len({tuple(sorted(x)) for x in root.values()})==len(E)
    for e,f in combinations(E,2):
        incident=bool(set(root[e])&set(root[f]))
        same=assigned[e]==assigned[f]
        assert not (incident and same)
        assert (incident or same)==bool(set(e)&set(f))
    return True

def high_degree():
    rng=Random(681); tests=0
    for _ in range(250):
        q=rng.randrange(1,6); n=rng.randrange(15,100); E=[]; used=[set() for _ in range(n)]
        for a,b in combinations(range(n),2):
            if rng.random()<.08:
                colors=list(set(range(q))-used[a]-used[b])
                if colors:
                    c=rng.choice(colors); used[a].add(c);used[b].add(c);E.append((a,b,c))
        N=[{i} for i in range(len(E))]
        for i,j in combinations(range(len(E)),2):
            a,b,c=E[i];d,e,f=E[j]
            if c==f or {a,b}&{d,e}:N[i].add(j);N[j].add(i)
        for i in range(len(E)):
            if len(N[i])-1>=4*q-2:
                extracted={j for j in range(len(E)) if len(N[i]&N[j])>2*q}
                assert extracted=={j for j in range(len(E)) if E[j][2]==E[i][2]}
                tests+=1
    return tests

if __name__=='__main__':
    print('Fano exact assignments: 128; unique satisfying assignment')
    n,p=fano_and_lift();print('Lifted clauses:',n,'distinct variable pairs:',p)
    total=0
    for n in range(1,7):
        es=list(combinations(range(n),2))
        total+=sum(line_vc(n,[e for j,e in enumerate(es) if mask>>j&1]) for mask in range(1<<len(es)))
    print('Triangle-free subcubic labelled graphs n<=6, explicit colored roots:',total)
    print('High-degree recovered color classes:',high_degree())
