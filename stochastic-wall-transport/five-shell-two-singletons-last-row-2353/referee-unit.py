"""Independent batch-2353 unit-branch checker; Python 3.9+, assertions on.

Doubled vectors represent every half-axis and centered corner. Test all
oriented long faces arithmetically. In the anchor search, omit the geometric
prefilter and test both witnesses simultaneously after synchronous updates.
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

@lru_cache(None)
def lattice(t):
    out=set()
    for p in combinations_with_replacement(range(isqrt(t)+1),3):
        if sq(p)==t:
            for z in permutations(p):
                for signs in product((-1,1),repeat=3):
                    out.add(tuple(i*j for i,j in zip(z,signs)))
    return tuple(sorted(out))

P=lattice(2466)
N=len(P)
assert N==720
op=[P.index(neg(x)) for x in P]
pairs=defaultdict(list)
for i,j in combinations(range(N),2):
    if j!=op[i]:
        pairs[plus(P[i],P[j])].append((i,j))
tbl=[[None]*N for i in P]
for n,H in pairs.items():
    if len(H)>1:
        for i,j in H:
            tbl[i][j]=tbl[j][i]=(sq(n),tuple(z for z in H if z!=(i,j)))
pairs={n:H for n,H in pairs.items() if len(H)>1}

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
        if not (D.get(y,0)&bit(k)):
            return None
        D[y]=bit(k)
    while True:
        nxt={}
        for x,val in D.items():
            for y,k in forced.items():
                if x==y or x==op[y] or val&same[k]==val:
                    continue
                info=tbl[x][y]
                if info and info[0]<=bound:
                    if any(partners(D.get(a,0))&D.get(b,0) for a,b in info[1]):
                        continue
                val&=same[k]
                if not val:
                    if x in forced:
                        return None
                    break
            if val:
                nxt[x]=val
        if nxt==D:
            assert all(conjugate(v)==D[op[x]] for x,v in D.items())
            return D
        D=nxt

def outsiders(D,core,coord,d):
    result=[]
    for x,dom in D.items():
        if x in core or x>=N//2:
            continue
        for k in members(dom):
            sign=labels[k][coord]
            if abs(sign)!=1 or 2*dot(P[x],d)!=sign*sq(d):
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
    D=close({i:all_labels for i,p in enumerate(P) if i in core or 2*abs(dot(p,d))<m},core,m)
    counts['patterns']+=1
    if D is None:
        counts['contradiction']+=1
        return
    if len(D)==8:
        counts['core']+=1
        return
    lists=[]
    for c,(v,ax) in enumerate(((L,f),(R,j))):
        if v==-1:
            assert all(abs(labels[k][c])==1 and 2*dot(P[x],ax)==labels[k][c]*sq(ax)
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

def faces():
    stats=Counter()
    signed=normed=0
    long=long_normed=0
    exceptions=Counter()
    normal_ex=Counter()
    for n,H in sorted(pairs.items()):
        normalized=n==tuple(sorted(map(abs,n)))
        for (a,b),(c,d) in combinations(H,2):
            signed+=1
            l=n
            f=minus(P[a],P[d]); j=minus(P[a],P[c])
            assert sq(l)+sq(f)+sq(j)==4*2466
            assert not (dot(l,f) or dot(l,j) or dot(f,j))
            assert all(sq(z) for z in (l,f,j))
            r=minus(P[a],P[b]); s=minus(P[c],P[d])
            R=sq(r)
            assert R==sq(s)
            assert {r,neg(r),s,neg(s)}=={plus(u,v) for u in (f,neg(f)) for v in (j,neg(j))}
            if normalized:
                normed+=1
                for L,Rlab in product((-1,2),repeat=2):
                    anchor(n,a,b,c,d,L,Rlab,(f,j),stats)
            if sq(n)<=4*441:
                continue
            long+=1
            long_normed+=normalized
            if R<=132:
                # Translation h/2 must have h perpendicular to both offsets.
                for h in lattice(132-R):
                    if dot(h,r)==dot(h,s)==0:
                        assert any(t%2 for z in [r,s] for t in plus(h,z))
            for q in lattice(1):
                A,B=4*dot(q,r),4*dot(q,s)
                for i,k in product((-1,1),repeat=2):
                    assert not {128-R,R-128}<={i*A,k*B}
                if R+max(abs(A),abs(B))<=128:
                    if dot(q,n):
                        assert A or B
                        continue
                    assert plus(q,q) in (f,j,neg(f),neg(j))
                    exceptions[sq(n),R]+=1
                    if normalized:
                        normal_ex[sq(n),R]+=1
    assert signed==68454 and normed==3124
    print('rectangles total / normalized / long / normalized long',signed,normed,long,long_normed)
    print('anchor closures and simultaneous counterpairs',sorted(stats.items()))
    print('in-plane survivors signed',sorted(exceptions.items()))
    print('in-plane survivors normalized',sorted(normal_ex.items()))

def chords():
    # Actual doubled high differences and all integral candidates for 2h.
    short={minus(y,x) for x,y in combinations(P,2) if sq(minus(y,x))<=128}
    mids=0
    for v in short:
        if sq(v)<128:
            for h in lattice(128-sq(v)):
                if dot(h,v)==0:
                    mids+=1
                    assert not any(dot(v,q)==dot(h,q)==0 for q in lattice(409))
    print('distinct unsigned short differences / orthogonal midpoint candidates',len(short),mids)

if __name__=='__main__':
    faces()
    chords()
