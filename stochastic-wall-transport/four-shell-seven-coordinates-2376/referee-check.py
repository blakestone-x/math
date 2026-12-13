"""Independent exact integer audit for the four-shell seven-coordinate obstruction."""
from collections import Counter,defaultdict
from itertools import combinations,combinations_with_replacement,permutations,product


def add(x,y):
    return tuple(a+b for a,b in zip(x,y))


def neg(x):
    return tuple(-a for a in x)


def sub(x,y):
    return add(x,neg(y))


def dbl(x):
    return add(x,x)


def dp(x,y):
    return sum(a*b for a,b in zip(x,y))


def sq(x):
    return dp(x,x)


def pair(x):
    return {x,neg(x)}


def plus(A,B):
    return {add(a,b) for a,b in product(A,B)}


def both(A):
    return set(A)|{neg(a) for a in A}


def tr(t,x):
    return {q for q in S[t] if not dp(x,q)}


S = {k:set() for k in (1,16,17,32,33,409,425,441,2434,2450,2466,2467)}
for x in combinations_with_replacement(range(50),3):
    n = sq(x)
    if n in S:
        for y in permutations(x):
            S[n].update(tuple(a*b for a,b in zip(y,c)) for c in product((-1,1), repeat=3))
P,D,A,Q = [S[n] for n in (32,33,441,2466)]
assert (1,21,45) in S[2467]
assert [len(z) for z in (P,D,A,Q)]==[12,48,270,720]
print('full spheres and perpendicular pad',len(P),len(D),len(A),len(Q),sq((1,21,45)))
u,v,j,e = (4,0,0),(0,4,0),(0,0,4),(0,0,1)
p,r = add(u,v),sub(u,v)
X,Y = tr(2450,v),tr(2450,u)
assert len(X)==len(Y)==12 and not X&Y
assert all(c[1] for c in D)
assert min(sq(sub(q,t)) for q,t in combinations(X,2))>4*33
for d in S[16]:
    E,F = tr(16,d),tr(17,d)
    assert plus(E,E)&plus(F,F)=={(0,0,0)}|{dbl(s) for s in E}
    for t in E:
        assert not tr(409,d)&tr(409,t)
    assert all(tr(16,w)==pair(d) for w in tr(2450,d))
print('all edge directions and transverse tests',len(S[16]))


def neighbors(high,low):
    groups = defaultdict(set)
    for q,t in product(high,low):
        groups[add(q,t)].add(q)
    lookup = {q:set() for q in high}
    for group in groups.values():
        for q,r0 in permutations(group,2):
            lookup[q].add(r0)
    return lookup


# Pack positive differences with a balanced base. A component ranges
# from -98 through 98, so equality of packed differences is exact.
def code(x):
    return x[0]*65536+x[1]*256+x[2]


high = {code(x):x for x in Q}
R = defaultdict(list)
for x,y in combinations(sorted(high),2):
    R[y-x].append((y,x))
assert sum(map(len,R.values()))==258840


def unique_sum(x,y):
    return len(R[abs(code(x)+code(y))])==2


links = neighbors(Q,P)
assert all(len(T)<=1 for T in links.values())
arms = set()
counts = Counter()
for q,T in links.items():
    if not T:
        counts[0]+=1
        continue
    t, = T
    w = sq(sub(q,t))
    assert unique_sum(q,t)
    counts[w]+=1
    if w==64:
        arms.add(q)
        axis = tuple(a//2 for a in sub(q,t))
        c = sub(q,axis)
        assert axis in S[16] and c in tr(2450,axis)
    else:
        assert w==128 and len([x for x in P if add(x,sub(q,t)) in P])==1
assert counts=={0:600,64:72,128:48}
side = neighbors(arms,D)
extra = 0
for q in arms:
    for t in side[q]-links[q]:
        a,b,c = sorted(range(3),key=lambda i:abs(q[i]))
        assert (abs(q[a]),abs(q[b]),abs(q[c]))==(4,7,49)
        assert t[c]==q[c] and 4*t[a]==7*q[a] and 7*t[b]==4*q[b]
        assert all(unique_sum(i,k) for i,k in product({q}|links[q],{t}|links[t]))
        extra+=1
assert extra==48
print('mixed-sum graph census / axial extra incidences',sorted(counts.items()),extra)
# The 32-box directions that survive the low-edge projection.
f,g0 = (2,2,0),(2,-2,0)
box = plus(pair(j),plus(pair(f),pair(g0)))
assert len(box)==8 and box<=P
boxgraph = neighbors(Q,box)
for q,T in boxgraph.items():
    for z in T:
        d = sub(q,z)
        if sq(d)==64:
            assert d in {dbl(v0) for v0 in S[16]}
            if d not in pair(dbl(j)):
                candidates={b for b in box if add(b,d) in box}
                assert len(candidates)==2
                assert all(dp(c,d)<0 and abs(dp(c,j))==16 for c in candidates)


def oriented(delta):
    key=code(delta)
    assert key!=0
    if key>0:
        return R[key]
    return [(y,x) for x,y in R[-key]]


def screen(allowed):
    D0 = {abs(code(a)) for a in allowed}
    assert 0 in D0 and not D0&{2*abs(x) for x in high}
    adj = {}
    def constraint(a):
        if a not in adj:
            adj[a]={z for z in high if z!=-a and
                    (abs(z-a) in D0 or len(R[abs(z-a)])>=3)}
        return adj[a]
    def check(anchors):
        assert anchors<=high.keys()
        V = set.intersection(*(constraint(a) for a in anchors))
        turn = 1
        while anchors<=V:
            nextV=V.copy()
            # Recount from scratch on the current induced subset; a
            # forbidden singleton difference cannot be used by Z.
            freq=Counter(b-a for a,b in combinations(sorted(V),2))
            for z in V:
                for a in anchors:
                    d=abs(z-a)
                    if d not in D0 and freq[d]<=1:
                        nextV.discard(z)
            if nextV==V:
                return 0,{high[x] for x in V}
            V=nextV
            turn+=1
        return turn,set()
    return check


prune=screen(plus(X,X)|plus(Y,Y))
box_count = Counter()
for x,y,t in product(X,Y,pair(u)):
    anchors = {code(z) for z in plus({v},pair(x))|plus({t},pair(y))}
    box_count[prune(anchors)[0]]+=1
assert box_count=={1:288}
print('box mandatory assignments',sorted(box_count.items()))

# Collect all simultaneous low Fourier shifts using indices of actual
# product bins, so a third possible contributor is not ignored.
for r0 in (r,(4,0,4)):
    group=defaultdict(set)
    for q in Q:
        for i,z in enumerate((p,neg(p),r0,neg(r0))):
            group[sub(q,z)].add(i)
    common = {z:t for z,t in group.items() if len(t)>1}
    expected = {z:{0,1} for z in tr(2434,p)}
    expected.update({z:{2,3} for z in tr(2434,r0)})
    if r0==r:
        for pool,t,ij,ji in ((X,u,{0,2},{1,3}),(Y,v,{0,3},{1,2})):
            for c in pool:
                z = sub(c,t)
                assert z not in expected and neg(z) not in expected
                expected[z]=ij
                expected[neg(z)]=ji
    assert common==expected
    act = {q for q,L in neighbors(Q,pair(p)|pair(r0)).items() if L}
    check=screen(plus(act,act)-{dbl(x) for x in act})
    ng=neighbors(act,D)
    census=Counter()
    for g in tr(2434,p):
        assert tr(32,g)==pair(p)
        assert unique_sum(add(g,p),sub(g,p))
        anchors={code(x) for x in plus({p},pair(g))}
        phase,V = check(anchors)
        assert not phase and V<=act
        census[len(V)]+=1
        assert all(ng[add(g,z)]=={sub(g,z)} for z in pair(p))
        assert {d for d in D if add(d,dbl(p)) in D}==plus({neg(p)},pair(e))
    assert census==({62:4} if r0==r else {14:4})
    print('diameter active set / remaining signed support',r0,len(act),sorted(census.items()))

# Every potential off-list term, retaining conjugate polarizations.
ap,ar = plus(A,pair(p)),plus(A,pair(r))
assert len(ap|ar)==976 and not (ap|ar)&plus(ap|ar,{dbl(e)})
Lp,Lr = tr(409,p),tr(409,r)
assert not Lp&ar and not Lr&ap
assert len(Lp)==len(Lr)==4 and all(abs(l[2])==11 for l in Lp|Lr)
assert all(tr(32,l)==pair(p) for l in Lp)
assert all(abs(q[2]) not in (6,14,18,38) for q in Q)
terms = Counter()
for g in tr(2434,p):
    assert not plus({g},pair(r))&Q
    for l in Lp:
        # The real third-plane support uses BOTH signs of 2p.
        modes = pair(l)|plus(pair(dbl(p)),pair(l))
        competitors = {sub(add(g,l),x) for x in modes}
        assert len(competitors)==6
        for z in competitors:
            if z==g:
                continue
            source_p = plus({z},pair(p))&Q
            source_r = plus({z},pair(r))&Q
            assert not source_r
            if z in plus({g},pair(dbl(p))):
                t = p if z==add(g,dbl(p)) else neg(p)
                assert source_p=={add(g,t)}
                # In planes 1 and 3 the original g+t carries
                # polarization sign(t), which shifts by -t, not +t.
                assert sub(add(g,t),t)==g!=z
                terms['requires wrong polarization, '+('plus' if t==p else 'minus')]+=1
            else:
                assert not source_p and abs(z[2]) in (6,38)
                terms['vertical exclusion']+=1
print('off-list competitors',sorted(terms.items()))

# Mixed axial case: enumerate the nonempty subsets of each slice.
def slices(L,coord):
    d=defaultdict(set)
    for t in L:
        d[t[coord]].add(t)
    return d


I,J = plus(X,{neg(u)}),plus(Y,{neg(v)})
Irows,Jrows = slices(I,0),slices(J,1)
assert set(Irows)==set(Jrows)=={-53,-39,-11,3,31,45}
mixed = [plus(I0,J0) for I0 in (I,{neg(x) for x in I})
                     for J0 in (J,{neg(y) for y in J})]
pure = plus(X,X)|plus(Y,Y)
assert all(not Z&pure for Z in mixed)
assert sum(map(len,mixed))==len(set.union(*mixed))
allow = pure|set.union(*mixed)
assert len(allow)==667
test = screen(allow)
slices3=set()
for xx,yy in product(Irows.values(),Jrows.values()):
    for h in (1,2):
        for chosen in combinations(yy,h):
            low=min(chosen,key=lambda t:t[2])
            top=max(chosen,key=lambda t:t[2])
            for x in xx:
                slices3.add((x,top,low))
assert len(slices3)==216
passes=Counter()
for x,y,z in slices3:
    for l1,l2 in product(oriented(add(x,y)),oriented(sub(x,z))):
        passes[test(set(l1+l2))[0]]+=1
assert passes=={1:2288,2:920,3:16}
print('mixed axial extreme choices and induced-subset deletion',len(slices3),sorted(passes.items()))

# Rebuild 33-interference using product-sum buckets even before
# restricting the third coordinate to a supported height.
dgraph = neighbors(Q,D)
K1,K2 = plus(D,{neg(p)}),plus(D,{neg(r)})
plane=plus(X,pair(v))
signed_choices = Counter()
for w in X:
    edge=plus({w},pair(v))
    assert unique_sum(*edge)
    more=set.union(*(dgraph[q] for q in edge))-edge
    assert not more&plane
    for z in more:
        h=z[1]
        assert abs(h) in (1,7)
        candidates = {q for q in Q if q[1]==h}
        chords = defaultdict(list)
        for a,b in permutations(candidates,2):
            chords[sub(a,b)].append((a,b))
        for d0,opts in chords.items():
            assert len(opts)<=2
            if len(opts)==1:
                assert d0 not in plus(X,X)
            else:
                (s1,t1),(s2,t2)=opts
                assert add(s1,t2)==add(t1,s2)==(0,2*h,0)
        room = {x for x in candidates if sub(x,z) in plus(X,X)}
        tri = edge|{z}
        assert not tri&{neg(k) for k in tri}
        outside=(plane|both(room))-tri
        assert all(not dgraph[q]&outside for q in tri)
        V3 = plus(D,{sub(sub(w,z),u)})
        # At each coefficient the two linear equations are invertible;
        # a lone K1 or K2 input needs both f and R, and f is real.
        single = (K1^K2)&V3
        supp_f = single|(K1&K2)
        real = supp_f&{neg(q) for q in supp_f}
        assert real==pair(e)
        assert not V3&((K1&K2)|real)
        signed_choices[h]+=1
assert sum(signed_choices.values())==32
for s in pair(p)|pair(r):
    assert tr(32,e)==pair(p)|pair(r)
    assert all(abs(x[2])==16 and x[1] for x in tr(2434,s))
print('third-plane signed heights',sorted(signed_choices.items()))
print('PASS')
