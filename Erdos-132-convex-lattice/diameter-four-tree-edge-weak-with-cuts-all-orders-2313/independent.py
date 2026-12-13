"""Independent polygon and incidence scan. Python 3, assertions required."""
from itertools import combinations, permutations
from collections import Counter
assert __debug__
def pair(a,b):return tuple(sorted((a,b)))
def cross(P,Q):
    a,b=sorted(P);c,d=sorted(Q)
    return len({a,b,c,d})<4 or (a<c<b)!=(a<d<b)
def diam(r):return {(a,a+1) for a in range(1,5)}|{(6,7),(0,r)}
def base(r):
    a=[1,3,5,6,2,4,7]
    a.insert(a.index(r+1),0)
    return a
def gapcheck(r):
    D=diam(r);V=range(8)
    count=0;cuts=0
    for rest in permutations(range(1,8)):
        a=(0,)+rest
        index={v:2*j for j,v in enumerate(a)}
        def to(p):return tuple(index[v] for v in p)
        if not all(cross(to(p),to(q)) for p,q in combinations(D,2)):continue
        count+=1
        for j,k in combinations(range(8),2):
            if not all(cross((2*j+1,2*k+1),to(p)) for p in D):continue
            cuts+=1
            # Normalize by path reversal, swapping twin leaves if needed, and cyclic reflection.
            s=[(a[z],a[(z+1)%8]) for z in (j,k)]
            keep=[x for x in V if len([p for p in D if x in p])>=2]
            P=next(x for x in keep if sum(x in p for p in D)==3)
            ray=sorted([sum(e)-P for e in D if P in e],key=lambda v:(index[v]-index[P])%16)
            leaf=ray[1]
            assert sum(leaf in p for p in D)==1
            leaves=set(range(6))-{leaf}
            for start in leaves:
                if sum(start in p and leaf not in p for p in D)!=1:continue
                path=[start]
                while len(path)<5:
                    path.append(next(v for v in leaves if v not in path and pair(path[-1],v) in D))
                done=False
                for a6,a7 in ((6,7),(7,6)):
                    mapping={v:i for i,v in enumerate([leaf]+path+[a6,a7])}
                    if {pair(mapping[p],mapping[q]) for p,q in s}!={(2,6),(1,7)}:continue
                    H=[mapping[v] for v in a]
                    expect=base(mapping[P])
                    if any([H[(H.index(1)+u*d)%8] for u in V]==expect for d in (-1,1)):
                        done=True;break
                if done:break
            assert done
    return count,cuts

from itertools import product
def recover(r,c,X,Y,cuts):
    C=set(X+Y)
    A,B=100,101
    H=base(r)
    H[H.index(6)+1:H.index(6)+1]=X;H.extend(Y)
    pre={x:H[j-1] for j,x in enumerate(H)}
    suc={b:a for a,b in pre.items()}
    D=diam(r)
    # Derive actual marks by crossing disjoint cuts and strict diagonal sums.
    def chord(a):return tuple(H.index(v) for v in a)
    M=set()
    for xy in combinations(range(8),2):
        if xy in D or not cross(chord(xy),chord((X[0],Y[0]))):continue
        for uv in D:
            if cross(chord(xy),chord(uv)):continue
            a,b,l,k=sorted(uv+xy,key=H.index)
            if not {pair(a,l),pair(b,k)}<=D:break
        else:M.add(xy)
    assert len(M)==4
    main=cuts|D|M|{(6,Y[0]),(2,Y[-1]),(7,X[0]),(1,X[-1]),(5,A),(6,A),(4,B),(7,B)}
    assert len(main)==17+c
    # Build one potential extra single at each retained position.
    extras={v:101+v for v in range(1,8)}
    high=main|set(extras.items())
    nb={u:set() for u in H+[A,B]+list(extras.values())}
    for a,b in high:nb[a].add(b);nb[b].add(a)
    targets={}
    for u in nb:
        tg=set()
        for perm in (pre,suc):
            frontier=[perm[v] for v in nb[u] if v in pre and perm[v] not in nb[u]]
            assert len(frontier)==1
            tg.update(frontier)
            if u>=8 and 0 in tg and frontier==[0]:tg.add(perm[0])
        targets[u]=tg
    for v,e in extras.items():
        assert targets[e]=={pre[v],suc[v]}|({2*r-v} if abs(r-v)==1 else set())
    mutual={pair(a,b) for a in H for b in targets[a] if a in targets[b]}
    strip=mutual&{pair(a,b) for a in [6]+X+[2] for b in [7]+Y+[1]}
    if c>2:
        assert len(strip)<=c-1 and (1,6) not in strip and (2,7) not in strip
        squares={pair(x,y) for x in X for y in Y if (x,y) not in cuts and
                 any({(x+i,y),(x,y+j),(x+i,y+j)}<=cuts for i,j in ((1,-1),(-1,1)))}
        assert squares=={p for p in strip if set(p)<=C}
    else:assert strip=={(1,6),(2,7)}
    raw=(mutual-strip)|{pair(a,b) for b in (A,B) for a in targets[b]}
    assert len(raw)==(13 if r==3 else 11)
    # Costs of residual pairs with no singles and with one formal extra.
    live=raw.copy()
    blockers={p:set() for p in raw}
    for v in range(8):
        contacts=nb[v]-{a for a in nb[v] if pair(v,a) in D}
        entry=[]
        for u in (pre[v],suc[v]):
            hh=contacts&set(H)&nb[u]
            ee=contacts&{A,B}&nb[u]
            assert len(hh)<=1 and len(ee)<=1
            for z in hh:
                assert pair(z,u) in D or (u in C and z in C and pair(z,u) in cuts)
            entry.append(list(hh)+list(ee))
        for include in (False,True):
            row=entry[0]+([extras[v]] if v and include else [])+entry[1][::-1]
            assert len(row)==len(contacts)-int(bool(v) and not include)
            if include:assert set(row)==contacts
            for t in H+[A,B]:
                line=[w for w in row if w not in nb[t]]
                excluded=line[1:] if t==pre[v] else line[:-1] if t==suc[v] else line[1:-1]
                for w in excluded:
                    p=pair(t,w)
                    if p in raw:
                        if include: blockers[p].add(v)
                        else:live.discard(p)
    # Recover the effective column blockers, without fixing the fallback labels.
    forced={}
    for u,v in ((r-1,r+1),(r+1,r-1)):
        for z in nb[0]-{r}:
            if pair(z,v) in D and pair(z,u) in live:
                forced[pair(z,u)]=(u,v,z)
    assert forced
    profile=Counter(tuple(sorted(blockers[p]))+(int(p in forced),) for p in live)
    return (tuple(sorted(profile.items())),len(strip))

def check_profile(r,profile):
    # All nonempty sizes at ordinary columns can be collapsed to 1, all
    # extreme sizes >=3 to 3: after subtracting s_v these costs cannot rise.
    out=Counter()
    for k in product(*(range(4 if abs(v-r)==1 else 2) for v in range(1,8))):
        occ={w+1 for w,t in enumerate(k) if t}
        fixed=sum(m for key,m in profile if occ.isdisjoint(key[:-1]))
        free=sum(m*key[-1] for key,m in profile if occ.isdisjoint(key[:-1]))
        singles=sum((2 if t else 0)+(min(t,2) if abs(v-r)==1 else 0)
                    for v,t in enumerate(k,1))
        surplus=fixed+singles-sum(k)-10
        assert surplus<=1
        out[surplus]+=1
        if surplus>0:
            assert free>=surplus and k[r-2] in (1,2) and k[r] in (1,2)
            # To evade both kinds of obstruction, at least one necessary
            # active edge or one extreme receiver requirement would be lost.
    return out
for r in (2,3,4):
    profiles=Counter()
    count=0
    for c in range(2,14):
        for m in range(1,c):
            X=list(range(10,10+m));Y=list(range(50,50+c-m))
            for steps in combinations(range(c-2),m-1):
                cuts=set()
                for k in range(c-1):
                    i=sum(j<k for j in steps)
                    cuts.add((X[i],Y[k-i]))
                p,sz=recover(r,c,X,Y,cuts)
                profiles[p]+=1
                count+=1
    assert count==4095
    print('pivot',r,'orders and designated gaps',*gapcheck(r),'stairs',count,'profiles',len(profiles))
    for p in profiles:
        out=check_profile(r,p)
        print('occupancies',sum(out.values()),'max raw surplus',max(out),'critical',out[1])
# Polynomial calculations over integers, t=cos(u/2), sin^2(u/2)=1-t^2.
def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out
def add(a,b):return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def scale(a,k):return [v*k for v in a]
t=[0,1];s2=[1,0,-1];C=[-1,0,2];ss=[0,2]
cos3=[0,-3,0,4];sin3=[-1,0,4] # sine divided by sin(u/2)
assert add([1],scale(C,2))==sin3
assert mul(t,ss)==add([1],C)
assert add(cos3,scale(mul(mul(ss,sin3),s2),-2))==mul(t,add([1],scale(mul(mul(ss,ss),s2),-4)))
print('three signed terminal identities: exact coefficient checks')
