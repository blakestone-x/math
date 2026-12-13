"""Independent diagnostics by decorated paths, not original staircase words."""
from itertools import product
from collections import Counter
from functools import lru_cache
out=Counter()
@lru_cache(None)
def dec(t,mask):
    ed=[(i,i+1) for i in range(t)]
    rows=[[i for i in range(p,t+1,2)] for p in range(2)]
    for j in range(1,t):
        if mask>>(j-1)&1:
            ngh=rows[(j+1)%2]
            ngh.insert(ngh.index(j+1),t+j)
            ed.append((j,t+j))
    # Distances along the spine. A peripheral arm at j uses only j.
    base=[(i,i+1) for i in range(t)]+[(a,a) for a,b in ed[t:]]
    pol=[(0,())]
    for i,(a,b) in sorted(enumerate(base),key=lambda p:p[1]):
        pol.extend([(b+2,M+(i,)) for prev,M in tuple(pol) if prev<=a])
    rho=max(len(M) for _,M in pol)
    S=[M for _,M in pol if len(M)==rho]
    assert all(any(k in M for M in S) for k in {0,t-1})
    assert (rho==1)==(t<=3)
    if t>=2: assert 2*rho<=t
    if t>=4: assert any(0 in M and t-1 in M for M in S)
    return rows,ed,S
def diagrams(T):
    return [(t,m) for t in range(1,T+1) for m in range(1<<(t-1))]
def check(sig):
    h=len(sig)
    L=[dec(t,m) for t,m,r in sig]
    rho=sum(len(S[0]) for rows,edges,S in L)
    if rho<4:return
    out[h]+=1
    if h==1 and sig[0][0]==8:out["fold8"]+=1
    if h==2 and min(z[0] for z in sig)==1:out["regular2"]+=1
    if h==2 and min(z[0] for z in sig)==2:out["star2"]+=1
    # Tag every vertex by its actual tree; h=1 has no external anchors.
    original=[]; skeleton=[]
    for p in range(2):
        for j,(t,m,r) in enumerate(sig):
            orig=[(j,x) for x in L[j][0][p^r]]
            original+=orig;skeleton+=[(j,x) for _,x in orig if x<=t]
    n=len(original);k=len(skeleton)
    a={x:i for i,x in enumerate(original)}
    b={x:i for i,x in enumerate(skeleton)}
    adj={x:[] for x in original}
    for j,(_,E,S) in enumerate(L):
        for x,y in E:
            adj[j,x].append((j,y));adj[j,y].append((j,x))
    def far(x,y):return 1<(b[x]-b[y])%k<k-1
    # terminal tests at each end in both orientations, all jumps
    ends=[]
    for j,(t,m,r) in enumerate(sig):
        if t==1:continue
        for z in (0,t):
            step=1 if z==0 else -1
            P=(j,z);U=(j,z+step);Q=(j,z+2*step)
            T=skeleton[(b[P]-step)%k]
            V=skeleton[(b[U]+step)%k]
            Tp=skeleton[(b[U]-step)%k]
            R=skeleton[(b[Q]+step)%k]
            assert Tp in adj[T]
            assert far(Q,Tp) and far(U,T) and far(Q,T)
            assert len(set([P,U,Q,T,Tp,R]))==6
            # priority from opposite facing endpoint to first remote
            # point: two passages after a mate certify strict <d.
            assert (a[R]-a[T])*step%n>=3
            assert (a[Q]-a[T])*step%n>=2
            assert (a[V]-a[Tp])*step%n>=2
            ends.append((T,P,U,R,step))
    for J in product(*(d[2] for d in L)):
        selected={(j,q) for j,m in enumerate(J) for e in m for q in L[j][1][e]}
        out["max"]+=1
        pfx=[0]
        for q in original*2:pfx.append(pfx[-1]+(q in selected))
        def arc(x,y):
            i=a[x];j=a[y]
            return pfx[j+n*(j<i)]-pfx[i+1]
        for T,P,U,R,step in ends:
            if P in selected:
                out["prescribed"]+=1
                assert U in selected
                z=arc(T,R) if step==1 else arc(R,T)
                assert z<rho-1-int(T in selected and R in selected)
        for i,x in enumerate(skeleton):
            y=skeleton[(i+1)%k]
            assert arc(x,y)<rho-2-int(x in selected and y in selected)
            y=skeleton[(i+2)%k]
            assert arc(x,y)<rho-1-int(x in selected and y in selected)
for shape in ((11,),(8,4),(5,3,2)):
    for labels in product(*(diagrams(n) for n in shape)):
        for orient in product((0,1),repeat=len(shape)-1):
            check([(t,m,r) for (t,m),r in zip(labels,(0,)+orient)])
print(sorted(out.items(),key=str))
