"""Independent exact integer diagnostic; no third-party packages."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def neg(x):
    return tuple(-a for a in x)

def sub(x,y):
    return add(x,neg(y))

def dp(x,y):
    return sum(a*b for a,b in zip(x,y))

def nn(x):
    return dp(x,x)

def dbl(x):
    return add(x,x)

def sphere(s):
    # All signs independently, including zero.
    assert 0 <= s < 2500
    bysq = defaultdict(set)
    for i in range(-49,50):
        bysq[i*i].add(i)
    return {(a,b,c) for a in range(-49,50) for b in range(-49,50)
            for c in bysq.get(s-a*a-b*b,())}

P,D,C,R,W,Q,B = map(sphere,(32,33,2433,2434,2459,2466,2467))
assert all(dp(d,r) for d,r in product(D,R))
print('full signed lattice spheres',list(map(len,(P,D,C,R,W,Q,B))))
def match(S):
    buckets = defaultdict(set)
    for s in S:
        for p in P:
            buckets[add(s,p)].add(s)
    nbs = {s:set() for s in S}
    for group in buckets.values():
        assert len(group)<=2
        for q,r in permutations(group,2):
            nbs[q].add(r)
    assert all(len(v)<=1 for v in nbs.values())
    out = defaultdict(set)
    ctr = Counter()
    for q,n in nbs.items():
        if not n:
            ctr[0]+=1
            continue
        r, = n
        delta = sub(q,r)
        m = add(q,r)
        assert nn(m)>4*2433
        assert {z for z in S if sub(m,z) in S}=={q,r}
        if nn(delta)==128:
            assert len([p for p in P if sub(p,delta) in P])==1
        out[nn(delta)].add(frozenset((q,r,neg(q),neg(r))))
        ctr[nn(delta)]+=1
    print('isolates (0) and matched endpoint census',sorted(ctr.items()))
    assert all(len(a)==4 for rows in out.values() for a in rows)
    return out

qsets,bsets = match(Q),match(B)
assert {k:len(v) for k,v in qsets.items()}=={64:18,128:12}
assert {k:len(v) for k,v in bsets.items()}=={32:12}

def transverse(S,p):
    return {x for x in S if not dp(x,p)}

def choices(s):
    return {s,neg(s)}

def grid(*sets):
    T = {(0,0,0)}
    for S in sets:
        T = {add(t,s) for t in T for s in S}
    return T

# Generate the whole collision graph between real edge groups,
# not just a preferred starting edge and its partners.
qb,bb = qsets[64],bsets[32]
qq,bbv = set.union(*map(set,qb)),set.union(*map(set,bb))
cross = Counter(add(q,b) for q in qq for b in bbv)
assert Counter(cross.values())=={1:3360,2:48}
partners = {A:{T for T in qb if any(cross[add(x,y)]>1 for x in A for y in T)}
            for A in bb}
assert all(len(v)==1 for v in partners.values())
seen = Counter()
for A,options in partners.items():
    T, = options
    seen[T]+=1
    for x in A:
        h = tuple(0 if abs(t)==3 else 35 if t>0 else -35 for t in x)
        d = tuple(4 if abs(t)==3 else 0 for t in x)
        j = tuple(3 if abs(t)==3 else 0 for t in x)
        v = tuple(0 if abs(t)==3 else t-z for t,z in zip(x,h))
        assert nn(v)==8 and nn(j)==9 and nn(d)==16 and nn(h)==2450
        assert T==grid(choices(h),choices(d))
        assert {y for y in qq if cross[add(x,y)]>1}=={add(neg(h),t) for t in choices(d)}
        for y in T:
            if dp(h,y)>0:
                assert cross[add(x,y)]==1
            else:
                assert sub(x,dbl(h)) in bbv and add(y,dbl(h)) in qq
        possibleB = set().union(*(E for E in bb if T in partners[E]))
        assert possibleB==grid(choices(h),choices(v),choices(j))
        assert {nn(z) for z in grid(T,T)}=={4*t for t in (0,16,2450,2466)}
        assert max(dp(p,h) for p in P)<nn(h)
        assert {p for p in P if add(p,dbl(d)) in P}=={sub(t,d) for t in transverse(sphere(16),d)}
assert Counter(seen.values())=={2:6}
print('high real edge tests / surviving combinations / Q supports',len(qb)*len(bb),len(partners),len(seen))
# All allowable shell-32 supports in the width-two branch.
count = 0
for v in sphere(8):
    groups = defaultdict(set)
    for p in P:
        assert dp(v,p)%8==0
        groups[dp(v,p)//8].add(p)
    assert [len(groups[t]) for t in range(-2,3)]==[1,4,2,4,1]
    L = transverse(sphere(24),v)
    assert groups[1]=={add(l,v) for l in L} and groups[-1]=={sub(l,v) for l in L}
    assert all(sub(s,t) not in grid(L,L) for s,t in permutations(groups[0]))
    for n in range(2,len(P)+1):
        for terms in combinations(P,n):
            hei = {dp(v,q)//8 for q in terms}
            if max(hei)-min(hei)==2 and any(add(q,dbl(v)) in terms for q in terms):
                assert min(hei)==-1 and max(hei)==1
                count+=1
print('nonconstant-factor width-two supports at all v',count)

# Positive differences only. The signed base 256 encoding is injective
# on all differences, since each coordinate has absolute value <= 98.
def pack(point):
    x,y,z = point
    return x*65536+y*256+z

def diffabs(S):
    return {abs(pack(x)-pack(y)) for x in S for y in S}

Cdiff = diffabs(C)
pairs = defaultdict(list)
for x,y in combinations(sorted(map(pack,Q)),2):
    pairs[y-x].append((y,x))
assert sum(map(len,pairs.values()))==720*719//2
Canchors = [(pack(d)+pack(c),pack(d)-pack(c)) for d in D for c in C if not dp(c,d)]
assert len(Canchors)==192

def independent(A):
    # Match mandatory pairs using an explicit forbidden coefficient.
    # A competing representation must itself have no immediate conflict
    # against any mandatory endpoint.
    if any(conflict(x,y) for x,y in combinations(A,2)):
        return 'direct'
    for u,t in combinations(A,2):
        d = abs(u-t)
        if permitted(d):
            continue
        if not any(max(u,t)!=a and all(not conflict(x,z) for x in A for z in (a,b))
                   for a,b in pairs[d]):
            return 'no alternative'
    raise AssertionError(('unresolved mandatory endpoints',A))

def permitted(d):
    return d in Cdiff or d in defects

def conflict(x,y):
    d = abs(x-y)
    return x==-y or (not permitted(d) and len(pairs[d])<=2)

signedQ = {abs(pack(x)) for x in Q}
rows = Counter()
orient = 0
for p,r in permutations(P,2):
    if dp(p,r)!=16:
        continue
    orient+=1
    u = tuple(a//2 for a in add(p,r))
    v = tuple(a//2 for a in sub(p,r))
    G,H = transverse(R,p),transverse(R,r)
    assert len(G)==len(H)==4 and not G&H
    for S,t in ((G,p),(H,r)):
        assert all(transverse(P,g)==choices(t) for g in S)
        assert {nn(m) for m in grid(S,S)}=={4*t for t in (0,256,2178,2434)}
    for S in (Q,B):
        # Classify every simultaneous occurrence in the four product
        # lists by exactly which indices occur, not pairwise bounds.
        bins = defaultdict(set)
        for f in S:
            for i,z in enumerate((p,neg(p),r,neg(r))):
                bins[sub(f,z)].add(i)
        multi = {k:v0 for k,v0 in bins.items() if len(v0)>1}
        if S is Q:
            assert multi=={**{g:{0,1} for g in G},**{h:{2,3} for h in H}}
        else:
            X = {sub(u,w) for w in transverse(W,v)}
            Y = {sub(p,q) for q in B}
            assert multi=={**{neg(x):{0,2} for x in X},**{x:{1,3} for x in X}}
            assert len(X)==4 and X<=Y
            signed = Y|{neg(y) for y in Y}
            assert len(signed)==336
            assert all(len(grid(signed,choices(g)))==672 for g in G)
    defects = diffabs(G)|diffabs(H)
    assert 2*len(Cdiff|defects)-1==25229
    Hanchors = [(pack(t)+pack(h),pack(t)-pack(h)) for t in choices(r) for h in H]
    for b0 in choices(p):
        for g in G:
            F = {pack(b0)+pack(g),pack(b0)-pack(g)}
            for lab,anchors in (('H',Hanchors),('c',Canchors)):
                for x,y in anchors:
                    A = F|{x,y}
                    assert all(abs(a) in signedQ for a in A)
                    rows[lab,independent(A)]+=1
assert orient==48
assert rows=={('H','direct'):96*32,('c','direct'):96*752,('c','no alternative'):96*16}
print('all ordered oblique normals times both first midpoint signs',2*orient)
print('forced frequency rejection',sorted(rows.items()))
print('PASS')
