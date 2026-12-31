from itertools import combinations_with_replacement
from collections import Counter

def pieces(succ):
    n=len(succ); pred={v:u for u,v in enumerate(succ) if v is not None}
    seen=set(); paths=[]; cycles=[]
    for u in range(n):
        if u in pred: continue
        path=[]
        while u is not None:
            assert u not in seen
            seen.add(u);path.append(u);u=succ[u]
        paths.append(path)
    for u in range(n):
        if u in seen:continue
        cycle=[]
        while u not in seen:
            seen.add(u);cycle.append(u);u=succ[u]
        assert u==cycle[0]
        cycles.append(cycle)
    return paths,cycles

def construct(d,r):
    n=len(d); E=max(d+r)
    s=[None]*n
    for k in range(1,E+1):
        u=[i for i in range(n) if d[i]==k]
        v=[i for i in range(n) if r[i]==k]
        assert len(u)==len(v)
        for i,j in zip(u,v): s[i]=j
    while True:
        paths,cycles=pieces(s)
        swap=None
        for i,c in enumerate(cycles):
            for z in cycles[i+1:]+paths:
                equal=[(u,v) for u in c for v in z if d[u] and d[u]==d[v]]
                if equal: swap=equal[0];break
            if swap:break
        if not swap:break
        u,v=swap;s[u],s[v]=s[v],s[u]
    matrix=[0 if v is None else 1<<v for v in s]
    if not cycles:return matrix,0
    outs=[p for p in paths if len(p)>1]
    assert outs
    p=max(outs,key=lambda p:max(d[v] for v in p))
    maxp=max(d[v] for v in p)
    # Construct Hamilton path terminating P by insertion
    lo=[min(d[v] for v in c) for c in cycles]
    hi=[max(d[v] for v in c) for c in cycles]+[maxp]
    t=len(cycles); ordering=[t]
    while len(ordering)<=t:
        inserted=False
        for c in range(t):
            if c in ordering:continue
            for j,z in enumerate(ordering):
                if lo[c]<hi[z]:
                    if j: assert lo[ordering[j-1]]<hi[c]
                    ordering.insert(j,c);inserted=True;break
            if inserted:break
        assert inserted,(d,r,cycles,paths,ordering)
    for u,v in zip(ordering,ordering[1:]):
        src=min(cycles[u],key=lambda i:d[i]); trg=p if v==t else cycles[v]
        # identify target as successor of maximal-grade domain vertex
        prev=max(trg,key=lambda i:d[i]); dest=s[prev]
        assert dest is not None and r[dest]>d[src]
        matrix[src]^=1<<dest
    return matrix,t

def check(d,r):
    n=len(d); F=sum(1<<i for i,x in enumerate(d) if x)
    G=sum(1<<i for i,x in enumerate(r) if x)
    if any(set(i for i,v in enumerate(d) if v>=j)==set(i for i,v in enumerate(r) if v>=j) and any(v>=j for v in d) for j in range(1,max(d+r)+1)):
        return False,0
    mat,t=construct(d,r)
    def image(x):
        out=0
        for i in range(n):
            if x>>i&1:out^=mat[i]
        return out
    # all vectors in domain, exact injectivity/onto; check literal flag images
    U={x for x in range(1<<n) if x&~F==0}
    W={x for x in range(1<<n) if x&~G==0}
    assert {image(x) for x in U}==W
    for j in range(1,max(d+r)+1):
        f=sum(1<<i for i,v in enumerate(d) if v>=j)
        g=sum(1<<i for i,v in enumerate(r) if v>=j)
        assert {image(x) for x in U if not x&~f}=={x for x in W if not x&~g}
    # Descend to the maximal T-invariant subspace
    st=U
    while True:
        nxt={x for x in st if image(x) in st}
        if nxt==st:break
        st=nxt
    assert st=={0},(d,r,mat,st)
    return True,t

all_count=Counter()
for e,N in [(1,7),(2,7),(3,6),(4,5)]:
    stats=Counter()
    labels=[(i,j) for i in range(e+1) for j in range(e+1)]
    for n in range(1,N+1):
        for p in combinations_with_replacement(labels,n):
            d=tuple(a for a,b in p); r=tuple(b for a,b in p)
            if Counter(d)!=Counter(r):continue
            ok,shears=check(d,r)
            stats['pairs']+=1
            stats['feasible' if ok else 'obstructed']+=1
            if shears:stats['uses_shear']+=1;stats['max_shears']=max(stats['max_shears'],shears)
    print('grades',e,'dimension≤',N,dict(stats))
    all_count.update(stats)
print('total compatible label-multisets',all_count['pairs'],'constructible',all_count['feasible'],'obstructed',all_count['obstructed'],'nontrivial shear',all_count['uses_shear'])
