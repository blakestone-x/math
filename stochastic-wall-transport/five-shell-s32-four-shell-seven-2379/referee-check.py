"""Internal independent finite tests of the shell-32 singleton obstruction.
Standard library only, Python 3.9+ with assertions on.
"""
from itertools import combinations,combinations_with_replacement,permutations,product
from collections import Counter,defaultdict


def neg(x):
    return tuple(-z for z in x)


def add(x,y):
    return tuple(a+b for a,b in zip(x,y))


def sub(x,y):
    return add(x,neg(y))


def signed(X):
    return set(X)|{neg(x) for x in X}


def pair(x):
    return {x,neg(x)}


def halve(x):
    assert all(z%2==0 for z in x)
    return tuple(z//2 for z in x)


def dp(x,y):
    return sum(a*b for a,b in zip(x,y))


def n(x):
    return dp(x,x)


def pos(x):
    return min(x,neg(x))


def twice(x):
    return add(x,x)


def plus(X,Y):
    return {add(x,y) for x in X for y in Y}


def minus(X,Y):
    return plus(X,{neg(y) for y in Y})


def orbit(x):
    return {tuple(c*t for c,t in zip(s,y)) for s in product((-1,1),repeat=3)
            for y in permutations(x)}


# Generate by absolute coordinates in nondescending order.
S=defaultdict(set)
for x in combinations_with_replacement(range(50),3):
    if n(x) in (1,7,8,16,17,25,32,33,320,409,416,424,425,433,440,441,2435,2450,2458,2459,2466,2467):
        S[n(x)].update(orbit(x))
D,A,Q,H=[S[t] for t in (33,441,2466,2467)]
assert [len(L) for L in (D,A,Q,H)]==[48,270,720,168]
zero=(0,0,0)


def sl(r,d):
    return {w for w in S[r] if not dp(w,d)}


def M(m,v):
    return sl(m-n(v),v)


for p in S[32]:
    assert len(sl(1,p))==2 and not sl(2435,p)
    assert len(sl(409,p))==4 and all(0 not in x for x in sl(409,p))
print('all transverse scalar tests',len(S[32]))

# Form incidence by mixed products (q-b) rather than lookup edges.
blocks=defaultdict(list)
for q,b in product(H,D):
    blocks[sub(q,b)].append((q,b))
ad={q:set() for q in H}
used=[]
for group in blocks.values():
    for (q,b),(r,c) in permutations(group,2):
        assert q!=r and b!=c
        ad[q].add(r)
        used.append((q,r,b,c))
core=[(-9,19,45),(-1,21,45),(1,21,45),(9,19,45)]
edge=[(3,33,37),(3,37,33)]
singleton=[(17,33,33)]


def transforms(T):
    # Return the common signed coordinate permutation of a whole list.
    for s,perm in product(product((-1,1),repeat=3),permutations(range(3))):
        yield tuple(tuple(u*t[j] for u,j in zip(s,perm)) for t in T)


seen=set()
sizes=Counter()
pair_sums=Counter(add(x,y) for x,y in combinations_with_replacement(H,2))
for T in (core,edge,singleton):
    for seq in transforms(T):
        if seq[0] in seen:
            continue
        sizes[len(T)]+=1
        assert not seen.intersection(seq)
        seen.update(seq)
        for i,x in enumerate(seq):
            assert ad[x]=={y for j,y in enumerate(seq) if abs(i-j)==1}
        assert all(pair_sums[add(x,y)]==1 for x,y in combinations(seq,2))
        # A site b of D can contribute at most one ordered q,r.
        occ=Counter(b for q,r,b,c in used if q in seq)
        assert all(j==1 for j in occ.values())
assert seen==H and sizes=={1:24,2:24,4:24}
print('signed high components and directed tests',sorted(sizes.items()),len(used))
u,v,w=(1,0,0),(0,2,-2),(4,1,0)
K=[(0,4,4),(5,0,0),(0,0,4)]
V=[u,v,w]
L1={(0,y,z) for y,z in product((-4,4),repeat=2)}
H1={(0,y,z) for x,y,z in orbit((0,21,45)) if x==0}
H8={(a,b,b) for a,b in product((-3,3),(-35,35))}
H17=plus(pair((5,-20,0)),pair((0,0,45)))
for direction,lo,hi in zip(V,[L1,pair(K[1]),pair(K[2])],[H1,H8,H17]):
    assert M(33,direction)==lo and M(2467,direction)==hi
    if direction==v:
        assert not M(2466,direction) and not S[7]
    else:
        assert not M(441,direction)
directions={halve(sub(x,y)) for x in H for y in ad[x]}
assert directions==set.union(*(orbit(a) for a in V))

# Every rectangular face is contained in a list of diagonals at the
# same midpoint, fixing the entire box after adjoining negatives.
rectangles=defaultdict(list)
for x,y in combinations(H,2):
    if neg(x)!=y:
        rectangles[halve(add(x,y))].append((x,y))
boxes=set()
for pairs in rectangles.values():
    for (x,y),(s,t) in combinations(pairs,2):
        box=frozenset(signed((x,y,s,t)))
        assert len(box)==8
        boxes.add(box)
profiles=Counter()
for box in boxes:
    c=[(x,y) for x,y in combinations(box,2) if y in ad[x]]
    if not c:
        profiles[0]+=1
        continue
    assert len(c)==4 and len({t for pq in c for t in pq})==8
    delta,={pos(halve(sub(x,y))) for x,y in c}
    assert delta in directions
    profiles[n(delta)]+=1
print('complete signed boxes by permitted half-difference',sorted(profiles.items()))

# The middle-site collision in a three-vertex path.
h1=halve(sub(core[0],core[1]))
h2=halve(sub(core[1],core[2]))
low=[plus(M(33,T),{s}) for T in (h1,h2) for s in (T,neg(T))]
assert len(set.union(*low))==sum(map(len,low))
assert {(i,j) for i,j in product(range(4),repeat=2)
        if any(d[0]==-5 for d in minus(low[i],low[j]))}=={(0,3),(2,1)}
for side in (-4,4):
    Mside=[s for s in M(33,h2) if s[1]==side]
    p1=minus(plus(Mside,{h2}),low[1])
    p2=minus(low[0],plus(Mside,{neg(h2)}))
    assert all(a[1]==-1+side for a in p1)
    assert all(a[1]==-1-side for a in p2)
    assert not p1&p2
print('three ordered vertices, both transverse signs checked')

# High rank: every occupied low vertex must interact.
def P(a):
    return plus(M(33,a),pair(a))


for a,b in combinations(directions,2):
    if a==neg(b) or not P(a)&P(b):
        continue
    assert n(a)!=8 and n(b)!=8
    assert len({i for x in P(a)|P(b) for i in range(3) if abs(x[i])==1})==1
assert len(plus(M(2467,u),M(33,u)))==len(M(2467,u))*len(M(33,u))
cube=P(u)
graph=defaultdict(set)
for x in H:
    for y in ad[x]:
        if sub(x,y) in minus(cube,cube):
            graph[x].add(y)
assert len(graph)==48 and all(len(A0)==1 for A0 in graph.values())
arms=sorted({tuple(sorted(signed((x,*ys)))) for x,ys in graph.items()})
assert len(arms)==12
def axis(a):
    return halve(sub(a[0],next(iter(graph[a[0]]))))
counts=Counter()
tested=0
mixed=set()
for length in range(2,13):
    for part in combinations(arms,length):
        tested+=1
        dirs={pos(axis(T)) for T in part}
        narrow={a for a in dirs if n(a)==17}
        if len(set().union(*(P(a) for a in narrow)))>6:
            continue
        pts=set().union(*(set(_a) for _a in part))
        sums=Counter(add(x,y) for x,y in combinations(pts,2))
        if any(all(sums[add(x,y)]==1 for x,y in product(a,b))
               for a,b in combinations(part,2)):
            continue
        if not narrow:
            cat='unit'
        elif dirs==narrow:
            assert len(narrow)==1
            cat='long'
        else:
            cat='mixed'
            mixed.add(frozenset(pts))
        counts[cat,length]+=1
assert tested==4083 and counts=={('unit',2):6,('unit',3):4,('unit',4):1,
    ('long',2):4,('mixed',4):4}
r,s,t=(20,5,0),(0,21,0),(1,-4,0)
base=(0,0,45)
layer=plus(pair(r),pair(t))|plus(pair(s),pair(u))
template=signed(plus(layer,{base}))
assert mixed=={frozenset(cols) for cols in transforms(template) if all(a in graph for a in cols)}
top=Counter(add(a,b) for a,b in combinations_with_replacement(layer,2))
assert all(top[add(a,b)]==1 for a,b in product(plus(pair(r),pair(t)),plus({s},pair(u))))
assert {(a,b) for a,b in product(layer,repeat=2) if sub(a,b)==twice(r)}=={
      (add(r,c),sub(c,r)) for c in pair(t)}
print('high-rank pair-subsets',tested,sorted(counts.items()))

# Low rank: all signed directions and real transverse factors.
for d in S[1]:
    assert {x for x in D if abs(dp(x,d))==1}==P(d)
    for k in M(33,d):
        assert sl(1,k)==pair(d)
for k0,v0 in zip(K[1:],V[1:]):
    G=plus(pair(k0),pair(v0))
    a0=set(D)
    for N in product(range(-1,2),repeat=3):
        width=max(2*abs(dp(N,k0))+2*abs(dp(N,v0)),2*max(map(abs,N)))
        a0={b for b in a0 if all(dp(N,sub(b,q))<=width for q in G)}
    assert a0==G

# Record all genuine ordered representations for a scalar difference.
diffs=defaultdict(list)
for x,y in permutations(H,2):
    diffs[sub(x,y)].append((x,y))
def anchor_screen(keys,Y):
    # Maintain exact difference multiplicities on the remaining
    # support after removing all opposites of required points.
    possible=H-{neg(y) for y in Y}
    while Y<=possible:
        lost=set()
        for a in possible:
            for b in Y:
                d=sub(a,b)
                if d in keys:
                    continue
                if sum(x in possible and y in possible for x,y in diffs[d])<2:
                    lost.add(a)
                    break
        if not lost:
            return False
        possible-=lost
    return True


branch=Counter()
for k0,v0 in zip(K[1:],V[1:]):
    X=M(2467,v0)
    for d in sl(n(v0),k0)-pair(v0):
        Y=M(2467,d)
        assert not X&Y
        assert all(sl(n(v0),x)==pair(v0) for x in X)
        assert all(sl(n(v0),y)==pair(d) for y in Y)
        keys=plus(X,X)|plus(Y,Y)
        assert all(twice(h) not in keys for h in H)
        for h,g,first,second in product(X,Y,pair(v0),pair(d)):
            Y0=plus({first},pair(h))|plus({second},pair(g))
            assert len(Y0)==4 and Y0<=H and anchor_screen(keys,Y0)
            branch[n(v0)]+=1
print('twisted alternatives, all signs including simultaneous conjugation',sorted(branch.items()))

# Two low pairs: build full signed collision bins.
def lists(k,v,r):
    classes=defaultdict(dict)
    p0,p1=add(k,v),sub(k,v)
    for i,b in enumerate((p0,neg(p0),p1,neg(p1))):
        for x in S[r]:
            classes[sub(x,b)][i]=x
    return classes


for k0,v0 in zip(K,V):
    for m in (2467,441):
        actual={l:tuple(c) for l,c in lists(k0,v0,m).items() if len(c)>=2}
        zs={sub(x,k0):(0,2) for x in M(m,v0)}
        zs.update({add(x,k0):(1,3) for x in M(m,v0)})
        if m==441:
            for x in M(m,k0):
                zs[sub(x,v0)]=(0,3)
                zs[add(x,v0)]=(1,2)
        assert zs==actual
assert not M(441,u) and not M(441,w)
k=K[0]
for p in sl(32,u):
    target=plus(pair(u),sl(409,p))
    options={x for l,c in lists(k,u,441).items() if len(c)>1 or l in target
                 for i,x in c.items() if i in (0,2)}
    assert options==plus({k},M(441,k))
    assert {(abs(x[0]),x[1],x[2]) for x in options}=={(11,16,-8),(11,-8,16)}
Aq={(0,16,-8),(0,-8,16)}
timings=Counter()
for a,b in permutations(M(2467,u),2):
    if a==neg(b):
        continue
    choices={(q,j,s) for q,j,s in product(Aq,sl(320,u),(-1,1))
             if sub(q,a)==tuple(s*z for z in sub(j,b))}
    assert len(choices)<=1
    timings[len(choices)]+=1
print('nonzero defect matched horizontal centers',sorted(timings.items()))

# Unit branch: build every real Fourier test as a pair of signed rows;
# keep one occurrence of each summand rather than coalescing columns.
def check_keys(xset,yset):
    byrow=defaultdict(list)
    for i,T in [('U',U),('V',Vk),('t',A)]:
        high=yset if i=='t' else xset
        for low in T:
            for freq in carriers(low) if i=='V' else (low,):
                for highpt in high:
                    d=sub(freq,highpt)
                    assert d!=zero
                    byrow[d].append((i,low))
                    byrow[neg(d)].append((i,low))
    live={(i,z) for i,T in [('U',U),('V',Vk),('t',A)] for z in T}
    while True:
        killed={row[0] for row in byrow.values() if len(row)==1}
        if not killed:
            return live,byrow
        live-=killed
        byrow={e:[x for x in row if x in live] for e,row in byrow.items() if len(row)>=2}


def carriers(g):
    return (add(sub(k0,v0),g),sub(add(k0,v0),g))


mono=Counter()
off=Counter()
remaining=[]
for k0,v0 in zip(K,V):
    U,Vk,M0=M(441,v0),M(441,k0),M(2467,v0)
    z={b for g in Vk for b in carriers(g)}
    assert len(z)==2*len(Vk) and not signed(z)&U and len(signed(z))==2*len(z)
    assert all(dp(k0,l)==n(k0) for l in z)
    for x in M0:
        for y in H-plus(pair(x),pair(v0)):
            keep,_=check_keys([x],[y])
            assert all(t=='t' for t,l in keep)
            mono[n(v0)]+=1
    levels=defaultdict(set)
    for y in H:
        if dp(y,v0)>=0 and dp(y,v0)!=n(v0):
            levels[dp(y,v0)].add(y)
    for h,Y in levels.items():
        allowed=minus(Y,Y)
        for q in range(2,len(M0)+1):
            for subset in combinations(M0,q):
                dif=Counter(sub(x,y) for x,y in permutations(subset,2))
                if any(d not in allowed and c==1 for d,c in dif.items()):
                    continue
                assert q==2
                for z1,z2 in combinations(Y,2):
                    if sub(z1,z2) not in dif:
                        continue
                    off[n(v0)]+=1
                    keep,rows=check_keys(subset,{z1,z2})
                    if any(t!='t' for t,l in keep):
                        remaining.append((set(subset),{z1,z2},keep,rows))
assert off=={1:36,8:4,17:12}
(X0,Y0,keep,rows),=remaining
assert X0=={(0,-21,45),(0,45,-21)} and Y0=={(17,-33,33),(17,33,-33)}
correspond={(-11,-12,12):{(5,-20,4),(5,-4,20)},(-11,12,-12):{(5,20,-4),(5,4,-20)}}
tleft=set.union(*correspond.values())
assert keep=={('V',g) for g in correspond}|{('t',z) for z in tleft}
for row in rows.values():
    if row:
        assert len(row)==2
        (a,b),(c,d)=sorted(row)
        assert a=='V' and c=='t' and d in correspond[b]
assert sum(sub(x,y)==(0,40,-8) for x,y in permutations(tleft,2))==1
assert (0,40,-8) not in minus(correspond,correspond)
print('signed product columns, monomial and unequal heights',sorted(mono.items()),sorted(off.items()))

# Equal height branch: use a direct signed sum table to find alternatives.
def last(l):
    return {i for i,t in ((3,v0),(4,neg(v0))) if add(l,t) in A}


def entry(J):
    return tuple(1 if i==J else 0 for i in range(1,5))


def bar(a):
    return tuple(a[i].conjugate() for i in (1,0,3,2))


def pairing(a,b):
    return sum(a[i]*b[i^1] for i in range(4))


hits=Counter()
for k0,v0 in zip(K,V):
    TT=plus(A,pair(v0))
    U,Vk=M(441,v0),M(441,k0)
    R0=signed(U|{q for g in Vk for q in carriers(g)})
    assert R0<=TT and all(last(l) for l in TT)
    for a,b in combinations({pos(x) for x in M(2467,v0)},2):
        G=pair(a)|pair(b)
        reps=defaultdict(list)
        for h,l in product(G,TT):
            reps[add(h,l)].append((h,l))
        collisions=defaultdict(set)
        alt=defaultdict(set)
        for row in reps.values():
            if len(row)<2:
                continue
            for h,l in row:
                collisions[l].add(h)
                alt[l].update(l1 for h1,l1 in row if h1!=h)
        assert all(not collisions[l] for l in U)
        for g in Vk:
            L=carriers(g)
            f1,f2=L
            if not all(collisions[l] for l in L):
                continue
            hits[n(v0)]+=1
            for l in L:
                assert len(collisions[l])==2 and len(signed(collisions[l]))==4
            assert last(f1)=={3} and last(f2)=={4}
            if n(v0)!=8:
                assert collisions[f2]=={neg(t) for t in collisions[f1]}
                # The real-form conjugate swaps both pairs of slots.
                assert pairing(entry(1),bar(entry(1)))==1
                assert pairing(entry(3),bar(entry(4)))==0
            else:
                assert collisions[f2]==collisions[f1]
                for l in L:
                    lp,=alt[l]
                    assert lp not in R0
                    assert last(lp)=={3,4}-last(l)
                    assert collisions[lp]=={neg(t) for t in collisions[l]}
                    i,=last(lp)
                    assert bar(entry(i))==entry(7-i)
assert hits=={1:4,8:2,17:2}
print('equal height carrier pairs and conjugate alternatives',sorted(hits.items()))
print('PASS')
