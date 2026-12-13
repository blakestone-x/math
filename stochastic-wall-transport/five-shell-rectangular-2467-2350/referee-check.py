"""Independent 2350 referee check. Standard Python with assertions enabled.

No symmetry reduction of face normals. Simultaneous propagation of all signed
domains, then direct Cartesian test of BOTH proposed cut violations at once.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations, product
from math import isqrt

def sq(x):
    a,b,c=x
    return a*a+b*b+c*c

def dot(x,y):
    a,b,c=x
    d,e,f=y
    return a*d+b*e+c*f

def plus(x,y):
    return tuple(a+b for a,b in zip(x,y))

def minus(x,y):
    return tuple(a-b for a,b in zip(x,y))

def neg(x):
    return tuple(-a for a in x)

def half(x):
    assert all(a%2==0 for a in x)
    return tuple(a//2 for a in x)

@lru_cache(None)
def lattice(t):
    out=set()
    for p in combinations_with_replacement(range(isqrt(t)+1),3):
        if sq(p)==t:
            for z in permutations(p):
                for signs in product((-1,1),repeat=3):
                    out.add(tuple(i*j for i,j in zip(z,signs)))
    return tuple(sorted(out))

P=lattice(2467)
N=len(P)
assert N==168 and all(a%2 for x in P for a in x)
op=[P.index(neg(x)) for x in P]
midpoint=defaultdict(list)
for i,j in combinations(range(N),2):
    if j!=op[i]:
        midpoint[half(plus(P[i],P[j]))].append((i,j))

# For active (i,j) store each alternative diagonal, independently as
# an intersection of the spherical lattice with its reflection about h.
index={p:i for i,p in enumerate(P)}
tbl=[[None]*N for i in P]
for h,pairs in midpoint.items():
    unique=set()
    for i,p in enumerate(P):
        j=index.get(minus(plus(h,h),p))
        if j is not None and i<j:
            unique.add((i,j))
    assert unique==set(pairs)
    for i,j in pairs:
        tbl[i][j]=tbl[j][i]=(sq(h),tuple(sorted(unique-{(i,j)})))

labels=list(product(range(-2,3),repeat=2))
to_id={pair:i for i,pair in enumerate(labels)}
def bit(i):
    return 1<<i

def members(u):
    while u:
        v=u&-u
        yield v.bit_length()-1
        u-=v

@lru_cache(None)
def conjugate(u):
    return sum(bit(24-t) for t in members(u))

# 'same' includes equality of two wildcards as possible incidence.
# 'apart' also allows two wildcards in one factor to represent distinct lines.
same=[]; apart=[]
for a,b in labels:
    same.append(sum(bit(i) for i,(x,y) in enumerate(labels) if x==a or y==b))
    apart.append(sum(bit(i) for i,(x,y) in enumerate(labels)
                     if not (a and a==x) and not (b and b==y)))

@lru_cache(None)
def partners(mask):
    w=0
    for t in members(mask):
        w|=apart[t]
    return w

def close(initial,forced,bound):
    D=initial.copy()
    for y,k in forced.items():
        if not (D[y]&bit(k)):
            return None
        D[y]=bit(k)
    while True:
        changed=False
        nxt=D.copy()
        for x,val in enumerate(D):
            if not val:
                continue
            for y,k in forced.items():
                if x==y or x==op[y] or val&same[k]==val:
                    continue
                power,alternates=tbl[x][y]
                possible=False
                if power<=bound:
                    for a,b in alternates:
                        if partners(D[a])&D[b]:
                            possible=True
                            break
                if not possible:
                    val&=same[k]
                    if not val:
                        if x in forced:
                            return None
                        break
            if val!=D[x]:
                changed=True
                nxt[x]=val
        if not changed:
            assert all(conjugate(D[x])==D[op[x]] for x in range(N))
            return D
        D=nxt

def outsiders(D,core,coord,d):
    result=[]
    for x in range(N//2):
        if x in core or not D[x]:
            continue
        for k in members(D[x]):
            sign=labels[k][coord]
            if abs(sign)!=1 or dot(P[x],d)!=sign*sq(d):
                result.append((x,k))
    return result

def signed(forced):
    return forced|{op[x]:24-k for x,k in forced.items()}

def anchor(d,aa,bb,cc,dd,L,R,axes,counts):
    m=sq(d)
    f,j=axes
    core=signed({aa:to_id[1,1],bb:to_id[L,R],cc:to_id[1,R],dd:to_id[L,1]})
    assert len(core)==8
    all_labels=sum(bit(t) for t,(a,b) in enumerate(labels)
                   if abs(a)<=abs(L) and abs(b)<=abs(R))
    D=close([all_labels if i in core or abs(dot(p,d))<m else 0
             for i,p in enumerate(P)],core,m)
    counts['patterns']+=1
    if D is None:
        counts['contradiction']+=1
        return
    if sum(bool(v) for v in D)==8:
        counts['core']+=1
        return
    lists=[]
    for c,(v,ax) in enumerate(((L,f),(R,j))):
        if v==-1:
            assert all(abs(labels[k][c])==1 and dot(P[x],ax)==labels[k][c]*sq(ax)
                       for x,k in core.items())
            lists.append(outsiders(D,core,c,ax))
    assert lists
    if not all(lists):
        counts['automatic']+=1
        return
    assert len(lists)==2
    counts['two']+=1
    counts['first']+=len(lists[0])
    counts['second']+=len(lists[1])
    for (x,u),(y,v) in product(*lists):
        counts['cartesian']+=1
        if x==y:
            if u!=v:
                counts['inconsistent']+=1
                continue
            counts['same']+=1
        both=core|signed({x:u,y:v})
        assert close(D,both,m) is None
        counts['jointly rejected']+=1

def census():
    allc,sortedc=Counter(),Counter()
    centers=set()
    count=0
    for d,diags in midpoint.items():
        for (a,b),(c,e) in combinations(diags,2):
            f=half(minus(P[a],P[e]))
            j=half(minus(P[a],P[c]))
            assert sq(d)+sq(f)+sq(j)==2467
            assert all(sq(z)>0 for z in (d,f,j))
            assert not (dot(d,f) or dot(d,j) or dot(f,j))
            X=frozenset(minus(P[t],d) for t in (a,b,c,e))
            assert X=={plus(x,y) for x in (f,neg(f)) for y in (j,neg(j))}
            if sq(d)>441:
                centers.add((d,X))
            cnt=Counter()
            for L,R in product((-1,2),repeat=2):
                anchor(d,a,b,c,e,L,R,(f,j),cnt)
            allc.update(cnt)
            count+=1
            if tuple(sorted(map(abs,d)))==d:
                sortedc.update(cnt)
    assert count==2358 and len(centers)==1428
    for title,result in [('signed',allc),('sorted',sortedc)]:
        assert result['cartesian']==result['inconsistent']+result['jointly rejected']
        print(title,sorted(result.items()))
    return {X for d,X in centers}
def residual(rects):
    assert len(rects)==714
    short,largest=0,0
    for X in rects:
        R=sq(next(iter(X)))
        assert all(sq(z)==R for z in X)
        largest=max(largest,R)
        if R<=441:
            # Opposite offsets pin the translation norm, and kill both projections.
            for h in lattice(441-R):
                assert any(dot(h,z)!=0 for z in X)
            short+=1
    print('rectangles, R<=441, max R:',len(rects),short,largest)
    G=lattice(409)
    assert len(G)==192
    floor=None; total=0
    for X in rects:
        R=sq(next(iter(X)))
        a,b=sorted(X)[:2] # one representative of each antipodal pair
        assert X=={a,b,neg(a),neg(b)}
        for g in G:
            r,s=2*dot(a,g),2*dot(b,g)
            val=R+max(abs(r),abs(s))-32
            floor=val if floor is None else min(floor,val)
            assert val>0
            for i,j in product((-1,1),repeat=2):
                dots={i*r,j*s}
                assert not {32-R,R-32}<=dots
                total+=1
    print('minimum ball excess, signed choices with q:',floor,total)
    cases=intermediates=0
    for a,b in combinations(P,2):
        v=half(minus(a,b))
        if 1<=sq(v)<=32:
            cases+=1
            for c in lattice(32-sq(v)):
                if dot(v,c)==0:
                    intermediates+=1
                    assert not any(dot(v,q)==dot(c,q)==0 for q in G)
    print('short v from actual pairs, c candidates:', cases,intermediates)
    for s,t in [(32,2467),(33,2467),(33,441)]:
        vals=[abs(dot(u,q)) for u in lattice(s) for q in lattice(t-s)]
        assert 0 not in vals
        print('transverse',s,t,len(vals),min(vals,default=None))

if __name__=='__main__':
    residual(census())
