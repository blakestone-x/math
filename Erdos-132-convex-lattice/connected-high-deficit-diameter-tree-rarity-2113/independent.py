"""Independent cyclic-flank ownership test. No planar realizability asserted."""
from itertools import combinations,product,chain
from collections import Counter
def stair(s,r):
    if not s:
        yield [];return
    for stops in combinations(range(s+r-2),s-1):
        x=y=0
        cells=[(x,y)]
        for i in range(s+r-2):
            x+=i in stops;y+=i not in stops;cells.append((x,y))
        yield cells
def one(t,s,r,cells):
    path={1:'PQ',4:'PUQTR',6:'PUQVZTR',7:'PUQVWZRT'}[t]
    # Insert intermediate leaf at the midpoint of opposite row.
    l,r0=path[::2],path[1::2]
    if t==6:l=l[:2]+'W'+l[2:]
    A=set(l+r0)
    X=list(range(s)); Y=[~j for j in range(r)]
    cycle=list(l)+X+list(r0)+Y
    diameter=list(zip(path,path[1:]))+([('W','V')] if t==6 else [])
    cut=[(X[j],Y[k]) for j,k in cells]
    units={1:[],4:['PT','UR'],6:['PV','UW','VR','TW'],7:['PV','UW','VR','TW']}[t]
    # endpoints of the two opposed lists by directed order
    L=[l[-1]]+X+[r0[0]]; R=[r0[-1]]+Y+[l[0]]
    if s: units+= [(X[0],R[0]), (X[-1],R[-1]), (Y[0],L[0]),(Y[-1],L[-1])]
    else: units+= [(L[0],R[-1]),(L[-1],R[0])]
    H={p:set() for p in cycle};V={p:set() for p in cycle}
    for u,v in cut+diameter+units:
        H[u].add(v);H[v].add(u)
    for u,v in units:
        V[u].add(v);V[v].add(u)
    # Derive possible target locations by displacing the actual high sets.
    steps={p:{cycle[(j-1)%len(cycle)],cycle[(j+1)%len(cycle)]} for j,p in enumerate(cycle)}
    frontier={p:set.union(*(steps[q] for q in H[p]))-H[p]-{p} for p in cycle}
    cand=[(x,y) for j,x in enumerate(cycle) for y in cycle[j+1:] if x in frontier[y] and y in frontier[x]]
    n=len(cycle)
    if t==1:
        assert len(cand)<=n-1
        if min(s,r)>1:
            assert len(set(map(frozenset,cand)) & set(map(frozenset,[('Q',X[1]),('P',Y[1])])))<=1
            assert len(set(map(frozenset,cand)) & set(map(frozenset,[('Q',Y[-2]),('P',X[-2])])))<=1
        return (len(cand)-n,0)
    internal=[];assign=[]
    # Vacancy pairs complementary by diameter, explicitly reconstruct.
    if not s:
        ordinary=[{(l[0],r0[-1]),(r0[0],l[-1])},{(r0[-1],l[0]),(l[-1],r0[0])}]
    for x,y in cand:
        if (x in L and y in R) or (x in R and y in L):
            internal.append((x,y));continue
        slots={(w,q) for p,q in [(x,y),(y,x)] for w in V[p]&A&steps[q]}
        assert slots or t==7 and {x,y}=={'Q','Z'}, (t,s,r,x,y)
        assign.append(slots)
    assert len(internal)<=s+r-(s+r>=3)
    S={(x,y) for x in A for y in steps[x]}
    banned=set({4:'Q',6:'QZV',7:'QZVW'}[t])
    m=-1000
    for b in range(1<<len(assign)):
        active=[j for i,j in enumerate(assign) if b>>i&1]
        U=set().union(*active)
        if len(U)<sum(map(len,active)):continue
        # Twice possible mu minus twice the number of E sites.
        val=2*(len(internal)+len(active))
        avail={(p,q) for p,q in S-U if p not in banned}
        val+=sum(2 if q in A else 1 for p,q in avail)
        if not s: val-=2*sum(side<=avail for side in ordinary)
        m=max(m,val-2*n)
    assert m<=0,(t,s,r,m,cand)
    return m,len(assign)
for t in [1,4,6,7]:
    counts=Counter()
    for s,r in chain(([(0,0)] if t>=6 else []),product(range(1,8),repeat=2)):
        if (t,s,r)==(4,1,1):continue
        for cells in stair(s,r): counts[one(t,s,r,cells)]+=1
    print('path',t,'cases',sum(counts.values()),'slack labels',sorted(counts.items()))