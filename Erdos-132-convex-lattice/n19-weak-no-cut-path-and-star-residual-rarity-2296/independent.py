from itertools import combinations,combinations_with_replacement
from math import comb
from collections import Counter
def setup(t,eps,s):
    n=t+3+eps;A=list(range(n)); R=list(range(s,t+1,2))+[t+1]+([t+3] if eps else [])+list(range(1-s,t+1,2))+[t+2]
    assert set(R)==set(A)
    D=[0]*n
    for v in range(t):
        D[v]|=1<<(v+1);D[v+1]|=1<<v
    D[t+1]=1<<(t+2); D[t+2]=1<<(t+1)
    if eps:D[t+3]=1<<(t+2);D[t+2]|=1<<(t+3)
    ahead={v:R[(i+1)%n] for i,v in enumerate(R)}; back={y:x for x,y in ahead.items()}
    marks=[0]*n
    def ok(u,v):
        for a,b in combinations(A,2):
            if not D[a]>>b&1 or {a,b}&{u,v}:continue
            i,j,k,l=sorted([a,b,u,v],key=R.index)
            if {i,k} in [{u,v},{a,b}]:continue
            if not (D[i]>>k & D[j]>>l & 1):return False
        return True
    for u,v in combinations(A,2):
        if not (D[u]>>v&1) and ok(u,v):
            marks[u]|=1<<v;marks[v]|=1<<u
    assert sum(x.bit_count() for x in marks)==2*(t+2)
    high=[D[u]|marks[u] for u in A]
    nxt=[(1<<ahead[u])|(1<<back[u]) for u in A]
    left=[];right=[]
    for v in A:
        assert not high[v]&nxt[v]
        assert sum(1 for z in A if high[v]>>z&1 and not high[v]>>ahead[z]&1)==1
        a=D[back[v]]&marks[v];b=D[ahead[v]]&marks[v]
        assert a+b==marks[v] and a.bit_count()<2 and b.bit_count()<2
        left.append([a.bit_length()-1] if a else [])
        right.append([b.bit_length()-1] if b else [])
    ctrl=[D[v]&D[ahead[v]] for v in A]
    O=[v for v in A if not ctrl[v]]
    assert len(O)==4
    for x in O:
        y=ahead[x]
        cand=[z for z in O if D[x]>>z&D[y]>>ahead[z]&1 and marks[x]>>ahead[z]&marks[y]>>z&1]
        assert len(cand)==1
        z=cand[0];ctrl[x]=(1<<z)|(1<<ahead[z])
    return n,A,R,D,ahead,back,high,nxt,left,right,ctrl,O
def each(t,eps,s):
    n,A,R,D,after,before,high,nxt,left,right,ctrl,O=setup(t,eps,s)
    adm=[sum(1<<z for z in A if (nxt[z]&high[v]) and not high[v]>>z&1) for v in A]
    hist=Counter();found=[]
    for J in combinations(O,2+eps):
        if eps and sum(t+2 in (v,after[v]) for v in J)!=1:continue
        effects=[(ctrl[v] if v not in J else 0)|(ctrl[before[v]] if before[v] not in J else 0) for v in A]
        end={v:18-j for j,v in enumerate(J)}
        top=19-len(J)
        tails=[left[v]+([end[before[v]]] if before[v] in end else []) for v in A]
        heads=[([end[v]] if v in end else [])+right[v] for v in A]
        iso=range(n,19)
        base=high[:]+[0]*(19-n); baseweak=adm[:]+[0]*(19-n); basectrl=[0]*19
        for v,x in end.items():
            y=after[v]
            base[v]|=1<<x; base[y]|=1<<x
            base[x]=(1<<v)|(1<<y)
            baseweak[x]=(1<<before[v])|(1<<after[y])
            basectrl[x]=ctrl[v]
        for pop in combinations_with_replacement(A,top-n):
            hi=base[:];wk=baseweak[:];co=basectrl[:]
            singles=[[] for _ in A]
            for x,v in enumerate(pop,n):
                singles[v].append(x)
                hi[v]|=1<<x;hi[x]=1<<v
                wk[x]=nxt[v];co[x]=effects[v]
            for x in iso:
                for y in A:
                    if wk[x]>>y&1:wk[y]|=1<<x
                for y in range(x+1,19):
                    if hi[x]&co[y] and hi[y]&co[x]:
                        wk[x]|=1<<y;wk[y]|=1<<x
            for v in A:
                L=0; G=hi[v]^D[v]
                for x in tails[v]+singles[v]+heads[v]:
                    G^=1<<x; trial=wk[x]
                    while trial:
                        bit=trial&-trial;trial^=bit
                        y=bit.bit_length()-1
                        if (L&~hi[y] or y==after[v]) and (G&~hi[y] or y==before[v]):wk[x]^=bit
                    L|=1<<x
                assert not G
            hits=[]
            for u in range(19):
                targets=(wk[u]>>(u+1))<<(u+1)
                while targets:
                    bit=targets&-targets;targets^=bit
                    v=bit.bit_length()-1
                    if wk[v]>>u&1:hits.append((u,v))
            hist[len(hits)]+=1
            if len(hits)>=20:
                assert len(hits)==20
                # Independent cyclic criterion: disjoint chords don't
                # cross iff a closed semicircuit bracket holds both
                # terminals of the other. Use support sequence explicitly.
                rim=[]
                for v in R:
                    rim+=singles[v]
                    if v in end:rim.append(end[v])
                assert sorted(rim)==list(iso)
                F=None;count=0
                for (a,b),(c,d) in combinations([p for p in hits if p[0]>=n],2):
                    if len({a,b,c,d})<4:continue
                    rotate=rim[rim.index(a):]+rim[:rim.index(a)]
                    if (rotate.index(c)<rotate.index(b))==(rotate.index(d)<rotate.index(b)):
                        F=(a,b,c,d);count+=1
                assert F
                found.append((t,eps,s,J,pop,rim,F,count))
    return hist,found
total=0; flips=0
for t in range(4,15):
    for eps in (0,1):
        if t+2*eps>14:continue
        for s in (0,1):
            h,p=each(t,eps,s)
            k=sum(h.values());total+=k;flips+=len(p)
            assert k==comb(16-eps,t+2+eps)*(6-4*eps)
            print(t,eps,s,k,max(h),h[20],flush=True)
            for a,b,c,d,e,f,g,hits in p:
                print('terminal',a,b,c,'selected tails',*d,'singles',*e,'rim',*f,'obstruction',*g,'total conflicts',hits)
print('total',total,flips)
