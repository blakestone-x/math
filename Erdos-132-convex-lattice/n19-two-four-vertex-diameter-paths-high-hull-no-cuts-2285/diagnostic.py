"""Independent verification supplement for two four-vertex paths.
Compress each list of singles to its extremes, retaining exact weights."""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from fractions import Fraction as Q
from math import comb

if not __debug__:
    raise RuntimeError('Assertions required')


def guards():
    # 3.14159 < pi < 3.14160. Taylor lower terms through degree 14.
    def coslow(x):
        y=v=Q(1)
        for k in range(1,8):
            v=-v*x*x/((2*k-1)*(2*k))
            y+=v
        return y
    pi=Q(314159,100000)
    PI=Q(31416,10000)
    inv=Q(578,1000)
    assert 3*inv*inv>1
    D=Q(28,25)
    assert coslow(Q(328,1000))>(1+1/D)/2
    assert coslow(Q(465,1000))>1/D
    assert 4*Q(793,1000)>PI
    w=Q(58,1000)
    assert Q(21,20)**2-1<w*w+Q(1732,1000)*w
    assert 2>1+(9+2*PI)*w
    for a,b,t,s,h in [(1050,1080,218,309,93),(1080,1120,273,387,137)]:
        x,y,u,v,k=[Q(j,1000) for j in (a,b,t,s,h)]
        assert coslow(u)>(1+1/x)/2 and coslow(v)>1/x
        g=PI-4*u-2*v
        assert y*y-1<k*k+Q(1732,1000)*k
        assert pi*x*(1-g*g/24)>1+(9+2*PI)*k
    p=D*D-1
    assert D*D<2-p and D*D<Q(9,4)*(1-p)
    # For NZ > NX use wider constants directly against sigma/2.
    u=Q(4,5)
    assert 2*(1-D*inv)>u*u
    assert Q(1,2)+inv*p/(2*u)<Q(3,5)
    assert (inv*(D+1)-1)/(2*u*u)<Q(1,2)
    print('directional, perimeter and exterior radial inequalities passed')


guards()
V=tuple(range(8))
labels=set(V)
def e(a,b):
    return min(a,b),max(a,b)


def diag(pair,side):
    if not set(pair).isdisjoint(side): return set()
    a,b,c,d=sorted(pair+side)
    crosses={(a,c),(b,d)}
    return set() if pair in crosses else crosses


def distinct():
    # One abstract order: the first path starts at 0. Place the other
    # seven labels on the octagon, and canonicalize the resulting graph.
    types=set()
    total=0
    for perm in permutations(V[1:]):
        q=(0,)+perm
        g={e(q[j],q[j+1]) for j in (0,1,2,4,5,6)}
        if any(diag(d,t) for d,t in combinations(g,2)): continue
        types.add(min(tuple(sorted(e((s*a+j)%8,(s*b+j)%8) for a,b in g))
                      for j in V for s in (1,-1)))
        total+=1
    assert total==8 and len(types)==1
    D=set(types.pop())
    assert D=={(0,3),(0,4),(1,5),(1,6),(2,6),(3,7)}
    return D


D=distinct()
marks={p for p in combinations(V,2) if p not in D and all(diag(p,d)<=D for d in D)}
assert len(marks)==6
pre={x:(x-1)%8 for x in V}
nxt={v:k for k,v in pre.items()}
sides={e(x,nxt[x]) for x in V}
assert not (D|marks)&sides


def hood(x,P):
    return {a+b-x for a,b in P if x==a or x==b}


def masks():
    laws=[]
    for three in combinations(D,3):
        six=sorted(set().union(*three))
        if len(six)!=6: continue
        for u in six:
            for r in (-1,1):
                p,q,v,s,t=[six[(six.index(u)+k*r)%6] for k in range(1,6)]
                assert {e(u,v),e(p,s),e(q,t)}==set(three)
                need={e(u,p),e(v,s),e(p,q)}
                if need<=sides: laws.append((need,{e(u,s),e(p,v)}))
    ordinary={g for g in sides if not (hood(g[0],D)&hood(g[1],D))}
    assert ordinary=={(0,1),(2,3),(4,5),(6,7)}
    seen=Counter()
    weak=[]
    for m in range(7):
        for rows in combinations(sorted(marks),m):
            M=set(rows)
            for j in range(9-m,9):
                for S in combinations(sorted(sides),j):
                    J=set(S)
                    if any(need<=J and M&ban for need,ban in laws): continue
                    for i in range(12-j):
                        b=11-i
                        if m+j+b<20: continue
                        seen[i]+=1
                        if J<=ordinary: weak.append((M,J,i))
    assert seen=={0:346,1:38} and len(weak)==12
    print('fixed-origin embeddings 8; masks',sorted(seen.items()),'weak',len(weak))
    return weak


rows=masks()

# Code k at support j is digit j of its base-three expansion.
# Bits indexed by these codes represent families of simultaneous tests.
def digit(k,j):
    return k//(3**j)%3


K=3**8
allbits=(1<<K)-1
single=lambda w,t: 16+2*w+t
corner={e(x,nxt[x]):8+x for x in V}
occ={single(w,t):sum(1<<k for k in range(K) if digit(k,w)>t)
     for w in V for t in range(2)}


def price(M,J,i):
    high=D|M
    supp={corner[g]:set(g) for g in J}
    supp.update({single(w,t):{w} for w in V for t in range(2)})
    universe=sorted(labels|set(supp))
    alive={v:occ.get(v,allbits) for v in universe}
    hoodH={w:hood(w,high) for w in V}
    hoodH.update({v:set(c) for v,c in supp.items()})
    for v,c in supp.items():
        for w in c: hoodH[w].add(v)
    def highneighbors(w):
        return hoodH[w]&labels
    def flank(w):
        targets=highneighbors(w)
        assert len([v for v in targets if pre[v] not in targets])==1
        return {x for v in targets for x in (pre[v],nxt[v]) if x not in targets}
    sideset={v:flank(v) for v in universe}
    # Derive bounds of all arcs from centers, not from row numbers.
    ctrl={}
    opposite={}
    for g in sides:
        a,b=g
        c=hood(a,D)&hood(b,D)
        if not c:
            # Pair to another side using the crossed diameters.
            z=[(r,s) for r in hood(a,D) for s in hood(b,D)
               if e(r,s) in sides and e(a,s) not in D and e(b,r) not in D]
            assert len(z)==1
            r,s=z[0]
            assert {e(a,s),e(b,r)}&M
            if {e(a,s),e(b,r)}<=M and g in J and e(r,s) in J:
                opposite[g]=e(r,s)
            c={r,s}
        ctrl[g]=c
    if i: assert set().union(*J)==labels
    control={}
    for v,base in supp.items():
        if len(base)==2: control[v]=ctrl[tuple(sorted(base))]
        else: control[v]=set().union(*(cs for g,cs in ctrl.items() if base<=set(g) and g not in J))
    live={}
    for x,y in combinations(universe,2):
        if y in hoodH[x]: continue
        if x in labels and x not in sideset[y]: continue
        if y in labels and y not in sideset[x]: continue
        if x not in labels:
            if not (control[x]&supp[y] and control[y]&supp[x]): continue
        live[x,y]=alive[x]&alive[y]
    # Scan rows from each side for every fixed possible partner.
    for w in V:
        l,r=pre[w],nxt[w]
        a=hood(w,M)&hood(l,D)
        b=hood(w,M)&hood(r,D)
        assert sorted(a|b)==sorted(hood(w,M)) and len(a)<=1 and len(b)<=1
        unit=set(hoodH[w])-hood(w,D)
        row=[*a,corner[e(l,w)],single(w,0),single(w,1),corner[e(w,r)],*b]
        row=[v for v in row if v in unit]
        assert set(row)==unit and len(row)==len(unit)
        for pin in universe:
            avail={v:0 for v in row}
            for walk,end in [(row,r),(row[::-1],l)]:
                if pin==end: continue
                empty=allbits
                for v in walk:
                    if v in hoodH[pin]: continue
                    avail[v]|=empty
                    empty &= ~alive[v]
            for v in row:
                t=e(pin,v)
                if t in live: live[t]&=avail[v]
    live={k:v for k,v in live.items() if v}
    # Count all costs in parallel.
    cls={2*i:allbits}
    for column in live.values():
        dest=Counter()
        for j,chunk in cls.items():
            dest[j+1]|=chunk&column
            dest[j]|=chunk&~column
        cls={j:z for j,z in dest.items() if z}
    ok=0
    for w,n,r,s,t in [(0,1,4,5,3),(3,2,7,6,0)]:
        if opposite.get(e(w,n))!=e(r,s): continue
        for u in (single(w,0),single(w,1)):
            for v in (single(t,0),single(t,1)):
                ok|=live.get(e(u,n),0)&live.get(e(u,v),0)
    results=Counter()
    amount=11-i-len(J)
    for cost,chunk in cls.items():
        while chunk:
            bit=chunk&-chunk
            chunk-=bit
            k=bit.bit_length()-1
            l=[digit(k,w) for w in V]
            left=amount-sum(l)
            more=l.count(2)
            if left<0 or (left and not more): continue
            mult=comb(left+more-1,left) if more else 1
            assert cost<20 or (cost==20 and ok&bit)
            results[cost]+=mult
    assert sum(results.values())==comb(amount+7,7)
    return results


hist=Counter()
for M,J,i in rows: hist.update(price(M,J,i))
print('all weighted costs',sorted(hist.items()))
assert sum(hist.values())==51480 and hist[20]==30 and max(hist)==20
