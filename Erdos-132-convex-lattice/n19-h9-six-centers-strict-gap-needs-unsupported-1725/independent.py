from itertools import combinations
from collections import Counter
H=set(range(9))
V=list(combinations(H,2))
def allowed(e,f):
    i,j=e;u,v=f
    return i in f or j in f or (i<u<j)!=(i<v<j)
def cap(t):
    return sum(1<<i for i,e in enumerate(V) if allowed(t,e))
L=[cap(e) for e in V]
def extend(mask,T):
    if len(T)>=4:yield T
    while mask:
        j=mask.bit_length()-1
        mask^=1<<j
        yield from extend(mask&L[j],T+[V[j]])
pairs=lambda A:combinations(A,2)
def inside(a,b,x):
    return 0<(x-a)%9<(b-a)%9
def both(a,b,A):
    return any(inside(a,b,x) for x in A) and any(inside(b,a,x) for x in A)
score=Counter();cut=Counter();raw=Counter();cases=Counter()
for T in extend((1<<len(V))-1,[]):
    A=set(x for p in T for x in p)
    if len(A)<8:continue
    N={x:set() for x in H}
    for i,j in T:N[i].add(j);N[j].add(i)
    # A prospective center cannot have diameter partners on both sides in another site's fan.
    candidates={x for x in A if not any(both(p,x,N[p]) for p in N[x])}
    if len(candidates)<6:continue
    for c in combinations(candidates,6):
        C=set(c);Z=H-A;z=len(Z)
        F={x for x in A if not C&N[x]}
        if len(C&F) not in [1,2]:continue
        a,b,d=sorted(H-C)
        orig=a==0 and b<=d-b<=9-d
        assert all(not N[x]&N[y] for x,y in T)
        assert all(len(N[x]&N[y])<2 for x,y in pairs(A))
        s=max((sum(sum(a in N[b] for a in e for b in f)==0 for e,f in pairs(Q))
               for Q in combinations(T,3) if len(set().union(*Q))==6),default=-1)
        assert s>=2
        for f in F:
            if len(N[f])!=1:continue
            P,=N[f]
            assert all(both(P,R,C-N[P]) for R in (C&N[P])-{f})
        M=[{x,y} for x,y in pairs(A-F) if (x-y)%9 in (1,8) and len(N[x])==1 and N[x]==N[y]]
        k=len(M)+z
        assert k<=3
        raw[k]+=1
        if orig:score[s]+=1
        if k!=3:continue
        f,=F
        assert all(both(x,y,C) for x,y in T)
        if any(u&v for u,v in pairs(M)):load='shared'
        elif any(len(N[p])>=2 and not (N[p] in M and N[p]<=C) for p in A-F):load='pivot'
        else:
            assert z==1 and len(N[f])>=2
            load='q'
        cases[load,z]+=1
        if orig:cut[load,z]+=1
print('all placements',sum(raw.values()),'by k',sorted(raw.items()))
print('all equality',sum(cases.values()),sorted(cases.items()))
print('compressed',sum(score.values()),sorted(score.items()),sum(cut.values()),sorted(cut.items()))
