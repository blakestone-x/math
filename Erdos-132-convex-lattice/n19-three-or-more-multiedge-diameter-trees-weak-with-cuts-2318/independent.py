"""Independent exact diagnostic for 2318; Python 3, assertions on."""
from itertools import product, combinations
from collections import Counter, defaultdict
assert __debug__
def pair(x,y):return (x,y) if x<y else (y,x)
counts=Counter()
stats=defaultdict(Counter)
details=Counter()
def mategraph(edges,sites):
    h={s:set() for s in sites}
    for x,y in edges:
        h[x].add(y); h[y].add(x)
    return h
def chords(P,Q):
    a,b=sorted(P);c,d=sorted(Q)
    return len({a,b,c,d})<4 or (a<c<b)!=(a<d<b)
def marks(a,D,holes):
    # Test every active pair against disjoint diameters and fixed cuts.
    slots=set()
    for z in combinations(range(a),2):
        if z in D:continue
        if not all(chords(z,c) for c in holes):continue
        for h in D:
            if not chords(z,h):
                x,y,t,u=sorted(z+h)
                if not {(x,t),(y,u)}<=D:break
        else:slots.add(z)
    return slots
def paths(lengths):
    # Choose alternating runs and optionally stretch a single original run.
    for heads in product((0,1),repeat=3):
        for rep in [None]+[(k,z) for k,h in enumerate(lengths) for z in range(1,h)]:
            letters=[]
            for k,n in enumerate(lengths):
                row=[heads[k]]
                for j in range(1,n):
                    row.append(row[-1] if rep==(k,j) else 1-row[-1])
                letters.append(row)
            yield letters
def local(a,D,M,gaps,occ):
    # Inspect consecutive original *polygon* labels at each end of each
    # vacancy. No prior detection of repeated terminal steps required.
    ans=0
    for j,(x,p,y,z) in enumerate(gaps):
        if j in occ:continue
        for W,N,R,S,s in ((x,p,y,z,1),(y,z,x,p,1),(p,x,z,y,-1),(z,y,p,x,-1)):
            Z,V=(W-s)%a,(R-s)%a
            seq=(W,N,V,R,S,Z)
            if len(set(seq))<6:continue
            need={pair(W,R),pair(N,S),pair(R,Z),pair(Z,V)}
            unit={pair(W,S),pair(N,R),pair(W,V)}
            if not need<=D or not unit<=M:continue
            idx=[(s*(v-W))%a for v in seq]
            assert idx==sorted(idx)
            allpairs=set(combinations(sorted(seq),2))
            assert allpairs&D==need and allpairs&M==unit
            assert {pair(W,N),pair(R,S)}=={pair(x,p),pair(y,z)}
            ans+=1
    details['oriented full readings']+=ans
    return ans>0

def diagrams():
    for t in range(3,9):
        a=t+6
        for i,j in combinations(range(1,t),2):
            L=(i,j-i,t-j)
            for rails in paths(L):
                b=3+sum(R.count(0) for R in rails)
                x,y=0,b
                D=set();gaps=[]
                for R in rails:
                    D.add((x,y))
                    for bit in R:
                        x+=bit==0;y+=bit==1
                        D.add((x,y))
                    gaps.append((x,x+1,y,(y+1)%a))
                    x+=1;y+=1
                assert (x,y)==(b,a) and len(D)==a-3
                A=range(a)
                assert all(chords(p,q) for p,q in combinations(D,2))
                h=mategraph(D,A)
                omitted={v for w in A for v in sorted(h[w],key=lambda x:(x-w)%a)[1:-1]}
                assert len(omitted)<=1 and all(len(h[v])==1 for v in omitted)
                blocks=[];unseen=set(A)
                while unseen:
                    cc={min(unseen)}
                    while any(h[z]-cc for z in cc):
                        cc|=set.union(*(h[z] for z in cc))
                    blocks.append(cc);unseen-=cc
                assert len(blocks)==3
                notstar=[k for k,z in enumerate(blocks) if max(len(h[v]) for v in z)<len(z)-1]
                for occ in ({2},{0,2},{1,2}):
                    budget=2-len(occ)-len(omitted)
                    if budget<0:continue
                    holes=[(gaps[k][0]+.5,gaps[k][2]+.5) for k in occ] # exact halves
                    slots=marks(a,D,holes)
                    assert len(slots)==a-3-len(omitted)-2*len(occ)
                    for lost in [None]+(list(slots) if budget else []):
                        rem=budget-int(lost is not None)
                        if a+6-rem>19:continue
                        M=slots-{lost}
                        if not notstar:
                            counts['stars']+=1;continue
                        if len(notstar)==1 and len(blocks[notstar[0]])==4:
                            counts['P4']+=1;continue
                        if local(a,D,M,gaps,occ):
                            counts['local']+=1;continue
                        assert rem==0 and len(notstar)==1
                        k=notstar[0];p=len(blocks[k])
                        assert 5<=p<=7 and a==p+6
                        hit={k,(k+2)%3}&occ
                        if len(occ)==2:
                            cat='A';assert len(hit)==2 and not omitted and lost is None
                        else:
                            assert len(hit)==1
                            cat='C' if omitted else 'B'
                            rr=rails[k] if k not in occ else rails[k][::-1]
                            jx=k if k not in occ else (k-1)%3
                            wx,nx,ry,sy=gaps[jx]
                            if cat=='C':assert rr[-1]==rr[-2] and lost is None
                            else:
                                assert rr[-1]!=rr[-2] and lost
                                if lost not in [pair(wx,sy),pair(nx,ry)]:
                                    e,f=(wx,ry) if k not in occ else (nx,sy)
                                    sign=1 if k not in occ else -1
                                    assert lost in {pair(e,(f-sign)%a),pair(f,(e-sign)%a)}
                        counts[cat]+=1
                        yield cat,p,a,omitted,D,M,gaps,occ

def compositions(n,k):
    if k==1:yield (n,);return
    for i in range(n+1):
        for tail in compositions(n-i,k-1):
            yield (i,)+tail
def stairs(x,y):
    if len(x)==len(y)==1:
        yield {pair(x[0],y[0])};return
    for nx,ny in [(x[1:],y),(x,y[1:])]:
        if nx and ny:
            for s in stairs(nx,ny):yield s|{pair(x[0],y[0])}
def allsites(cat,p,a,omitted,D,M,gaps,occ):
    supports=sorted(set(range(a))-omitted)
    # Each of the remaining <=2 points goes to a shore or a single list.
    for ar in compositions(7-p,2*len(occ)+len(supports)):
        nxt=a;slots=iter(ar)
        add={};base=D|M
        words=[]
        doubles={}
        for k,(x,u,y,v) in enumerate(gaps):
            if k not in occ:continue
            for w in [x,y]:
                t=1+next(slots);add[w]=list(range(nxt,nxt+t));nxt+=t
            X,Y=add[x],add[y]
            base|={pair(x,Y[0]),pair(u,Y[-1]),pair(y,X[0]),pair(v,X[-1])}
            words.append(list(stairs(X,Y)))
        H=[z for w in range(a) for z in [w]+add.get(w,[])]
        for k,(x,u,y,v) in enumerate(gaps):
            if k in occ:continue
            assert {pair(x,v),pair(y,u)}&M
            for w,z,l,m in [(x,u,y,v),(y,v,x,u)]:
                assert w not in omitted and z not in omitted
                base|={pair(w,nxt),pair(z,nxt)}
                doubles[nxt]={l,m};nxt+=1
        singles={v:[] for v in range(a)}
        for w in supports:
            for _ in range(next(slots)):
                singles[w].append(nxt)
                base.add(pair(w,nxt));nxt+=1
        assert nxt==19
        for steps in product(*words):
            details['placements']+=1
            high=base.union(*steps)
            assert len(high)==a-3+20
            m=survivors(H,a,omitted,D,high,doubles,singles)
            stats[cat,p][m]+=1

def survivors(H,a,omitted,D,high,doubles,singles):
    A=set(range(a));V=set(range(19));E=V-set(H)
    hit=mategraph(high,V);mates=mategraph(D,V)
    prev={z:H[k-1] for k,z in enumerate(H)}
    nxt={y:x for x,y in prev.items()}
    remain=set(combinations(range(19),2))-high
    assert len(high)+len(remain)==171
    # Reconstruct an admissible witness at each side directly from ranks.
    for x in H:
        y=nxt[x]
        assert y not in hit[x]
        if any((z in mates[x])==(z in mates[y]) for z in hit[x]&hit[y]):continue
        assert any(z!=w and z not in mates[y] and w not in mates[x] and z not in mates[w]
                   for z in hit[x]-E for w in hit[y]-E)
    for v in V:
        highs=hit[v]-E
        assert sum(nxt[w] not in highs for w in highs)==1
        # Direct scans from every possible starting ray (diameter for A,
        # unit for others). Exterior pin can only truncate these searches.
        allres=[]
        for start in (mates[v] if v in A else highs):
            choices=set()
            for advance in (prev,nxt):
                w=advance[start]
                while w in highs:w=advance[w]
                choices.add(w)
                if v not in A and w in omitted:
                    choices.add(advance[w]);details['skip incidences']+=1
            allres.append(choices)
        assert all(r==allres[0] for r in allres)
        if v in E:
            # For any exterior angular cut-open position, walking from a high
            # ray can reach only a prefix; explicitly confirm every break.
            for start in highs:
                for advance in (prev,nxt):
                    w=start
                    seen=set()
                    while True:
                        details['oriented exterior prefixes']+=1
                        assert seen<=allres[0]
                        w=advance[w]
                        if w in highs:continue
                        seen.add(w)
                        if w in omitted:continue
                        assert seen<=allres[0]
                        break
        for w in set(H)-allres[0]:remain.discard(pair(v,w))
    # Test each double as a target, reconstructing its controllers from
    # the opposite polygon side in the two possible orientations.
    for t,ctrl in doubles.items():
        u,v=tuple(hit[t])
        if nxt[u]!=v:u,v=v,u
        assert nxt[u]==v
        possible={(z,w) for z in mates[u] for w in mates[v] if nxt[z]==w}
        assert len(possible)==1 and set(next(iter(possible)))==ctrl
        z,w=next(iter(possible))
        assert w in hit[u] or z in hit[v]
        details['one-leg controllers' if (w in hit[u])!=(z in hit[v]) else 'both-leg controllers']+=1
        for s in (V-mates[u]-mates[v]-hit[z]-hit[w]):
            if pair(s,t) in remain:details['direct controller deletions']+=1
            remain.discard(pair(s,t))
    # Build the unit row solely by incidence with adjacent vertices,
    # not by indexed positions in the diameter block.
    for w in A:
        unit=hit[w]-mates[w]
        sides=[]
        for nb in (prev[w],nxt[w]):
            ext=unit&hit[nb]-E
            double=unit&hit[nb]&E
            assert len(ext)<=1 and len(double)<=1
            for q in ext:
                assert nb in mates[q] if q in A else nb not in A and nb in hit[q]
            sides.append(list(ext)+list(double))
        row=sides[0]+singles[w]+sides[1][::-1]
        assert set(row)==unit and len(row)==len(unit)
        for v in V:
            line=[z for z in row if z not in hit[v]]
            if v==prev[w]:block=line[1:]
            elif v==nxt[w]:block=line[:-1]
            else:block=line[1:-1]
            for z in block:remain.discard(pair(v,z))
    return len(remain)
for d in diagrams():allsites(*d)
print('Diagrams',sum(counts.values()),sorted(counts.items()))
for key,hist in sorted(stats.items()):
    print(*key,sum(hist.values()),max(hist),sorted(hist.items()))
    assert max(hist)<=19
print('Diagnostics',sorted(details.items()))
