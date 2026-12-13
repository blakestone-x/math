"""Independent interval check: W-horizontal frame, fixed-point balls, no repeated votes."""
from math import isqrt
from itertools import combinations, product
from collections import Counter

assert __debug__
Q=2**46
class Impossible(Exception):pass
class B:
    __slots__=('m','r')
    def __init__(s,m,r=0):s.m,s.r=m,r
    def lo(s):return s.m-s.r
    def hi(s):return s.m+s.r
    def __add__(s,t):return B(s.m+t.m,s.r+t.r)
    def __neg__(s):return B(-s.m,s.r)
    def __sub__(s,t):return B(s.m-t.m,s.r+t.r)
    def __mul__(s,t):
        a,b=s.m,t.m
        err=abs(a)*t.r+abs(b)*s.r+s.r*t.r
        return B(a*b//Q,(err+Q-1)//Q+1)
    def squared(s):
        return ball(max(0,abs(s.m)-s.r)**2//Q, ((abs(s.m)+s.r)**2+Q-1)//Q)
    def half(s):return ball(s.lo()//2,(s.hi()+1)//2)
    def inv(s):
        assert s.lo()>0
        return ball(Q**2//s.hi(),(Q**2+s.lo()-1)//s.lo())
    def sqrt(s):
        if s.hi()<0: raise Impossible
        return ball(isqrt(Q*max(0,s.lo())),1+isqrt(Q*s.hi()))
    def cap(s,l,h):return ball(max(l,s.lo()),min(h,s.hi()))
def ball(a,b):
    if a>b:raise Impossible
    return B((a+b)//2,(b-a+1)//2)
one=B(Q);zero=B(0)
def R(v):return (one-v.half().squared()).sqrt()
def dist(P,T):return (P[0]-T[0]).squared()+(P[1]-T[1]).squared()
labels=(0,1,2,3,4,5,7,8,9)
high={(0,4),(1,4),(1,5),(2,5),(3,7),(0,5),(2,4),(0,3),(4,7),(3,8),(4,8),(0,9),(7,9)}
lows=set(combinations(labels,2))-high
assert len(lows)==23
def evaluate(h,domain):
    x,s,r=(ball(*h0) for h0 in domain)
    x=x.cap(max(s.lo(),r.lo()),Q)
    s=s.cap(Q//128,x.hi());r=r.cap(Q//128,x.hi())
    p=(s*r).cap(Q//16384,(Q+2)//3)
    k=(p*x.inv()).cap(Q//128,min(s.hi(),r.hi()))
    ys=[None]*4;ys[h]=x;ys[h^1]=k;other=2 if h<2 else 0;ys[other:other+2]=s,r
    y,u,z,t=ys
    a,b=(y+u).half(),(z+t).half()
    g,f=R(y-u),R(z-t)
    d2=one+p
    H=(d2-y.half().squared()).sqrt()
    rz,rt=R(z),R(t)
    # One vote per low pair. Replace nine by their exact closed formulas,
    # using both copies of the equal long-path chord.
    v={(4,5):y.squared(),(0,2):u.squared(),(3,4):z.squared(),(0,7):t.squared(),
       (0,1):u.half().squared()+(H-g).squared(),
       (0,8):t.half().squared()+(f-rz).squared(),
       (4,9):z.half().squared()+(f-rt).squared(),
       (8,9):(rz+rt-f).squared()}
    v[1,2]=v[0,1]
    # W horizontal: A=(b,-f); U=(C,-S). 
    s2=d2.inv()
    C=(a*b-g*f)*s2;S=(a*f+b*g)*s2
    P={0:(b,-f),1:(y.half()*C+H*S,H*C-y.half()*S),
       2:(b-u*C,u*S-f),3:(z,zero),4:(zero,zero),5:(y*C,-(y*S)),
       7:((z-t).half(),-f),8:(z.half(),-rz),9:(z.half(),rt-f)}
    for i,j in lows-set(v):v[i,j]=dist(P[i],P[j])
    assert set(v)==lows
    # Select a disjoint family in decreasing lower-end order.
    intervals=[(max(Q//16384,a.lo()),min(Q,a.hi())) for a in v.values()]
    if any(lo>hi for lo,hi in intervals):raise Impossible
    top,number=Q+1,0
    for lo,hi in sorted(intervals,reverse=True):
        if hi<top:
            top=lo;number+=1
            if number==8:raise Impossible

def run(h):
    start=((Q//128,Q),)*3;todo=[(start,0)];levels=Counter();leaves=0
    while todo:
        box,d=todo.pop()
        levels[d]+=1
        try:evaluate(h,box)
        except Impossible:
            leaves+=1
            continue
        assert d<16,(box,h,d)
        choices=[]
        for l,u in box:
            a=(l+u)//2
            choices.append(((l,a),(a,u)))
        todo.extend((c,d+1) for c in product(*choices))
    visits=sum(levels.values())
    assert 7*visits+1==8*leaves
    print('yuzt'[h],visits,leaves,max(levels),list(levels.values()),flush=True)
    return visits,leaves,max(levels)
def discrete():
    from itertools import permutations
    V=range(8); D={(0,4),(1,4),(1,5),(2,5),(3,6),(3,7)}
    M={(0,3),(0,5),(2,4),(2,6),(3,5),(4,7)}
    ans=0;witness=0;rows=Counter()
    for order in permutations(V):
        ix={v:2*j for j,v in enumerate(order)}
        def meet(p,q):
            a,b=sorted(p);c,d=sorted(q)
            return not {a,b}.isdisjoint((c,d)) or (a<c<b)!=(a<d<b)
        def lift(pair):return tuple(ix[x] for x in pair)
        if not all(meet(lift(p),lift(q)) for p,q in combinations(D,2)):continue
        ans+=1
        # The canonical orbit has the full cardinality by the order check.
        tags=[]
        for a,b in product((0,1),repeat=2):
            s=list(V)
            if a:s[0],s[2],s[4],s[5]=2,0,5,4
            if b:s[6],s[7]=7,6
            for sign in (1,-1):
                k=s.index(order[0])
                if tuple(s[(k+sign*j)%8] for j in V)==order:tags.append((s,sign))
        assert len(tags)==1
        s,sign=tags[0]
        possible=set()
        for e in set(combinations(V,2))-D:
            bad=False
            for d in D:
                if meet(lift(d),lift(e)):continue
                p,q,r,t=sorted(d+e,key=ix.get)
                if not {tuple(sorted((p,r))),tuple(sorted((q,t)))}<=D: bad=True
            if not bad:possible.add(e)
        assert possible=={tuple(sorted((s[u],s[v]))) for u,v in M}
        gaps={2*j+1:tuple(sorted((order[j],order[(j+1)%8]))) for j in V}
        seams={g for g in gaps.values() if any(all(tuple(sorted((u,a))) in D for u in g) for a in V)}
        assert len(seams)==4
        allcuts=[c for c in combinations(gaps,2) if all(meet(c,lift(d)) for d in D)]
        assert len(allcuts)==2
        for c in allcuts:
            witness+=1
            for p in c:
                z=sum(c)-p
                assert set(gaps[z])=={u for u in V if all(meet((p,ix[u]),lift(d)) for d in D)}
            marks={e for e in possible if meet(c,lift(e))}
            doubles=set(gaps.values())-seams-{gaps[g] for g in c}
            assert len(marks)==4 and len(doubles)==2
            # Fit the canonical seven retained vertices by directed traversal.
            fits=0
            for k,direction,leaf in product(range(7),(-1,1),(6,7)):
                kept=[v for v in order if v!=leaf]
                actual=[kept[(k+direction*j)%7] for j in range(7)]
                actual.insert(6,leaf)
                def project(edges):
                    return {tuple(sorted((actual.index(g),actual.index(h)))) for g,h in edges if actual[6] not in (g,h)}
                if project(D)!={(0,4),(1,4),(1,5),(2,5),(3,7)}: continue
                if project(marks)!={(0,5),(2,4),(0,3),(4,7)}: continue
                if project(doubles)!={(3,4),(0,7)}: continue
                fits+=1;rows[actual[6]]+=1
            assert fits==1
    assert (ans,witness)==(64,128)
    print('orders, cut assignments, omitted leaves',ans,witness,sorted(rows.items()))
if __name__=='__main__':
    discrete()
    results=[run(h) for h in range(4)]
    print('totals',sum(x for x,y,z in results),sum(y for x,y,z in results),max(z for x,y,z in results))
