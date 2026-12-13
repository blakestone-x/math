"""Supplementary independent checks for two occupied jumps.
The identity uses formal Laurent coefficients, not sampled angles.
The combinatorial tests supplement the unbounded-length proof.
"""
from fractions import Fraction as Q
from collections import Counter
from itertools import product, combinations

if not __debug__:
    raise RuntimeError("Enable assertions.")


def polynomial():
    # x,y stand for exp(i alpha), exp(i beta), respectively.
    def autocorr(terms):
        ans=Counter()
        for (i,(x,y)),(j,(u,v)) in product(enumerate(terms),repeat=2):
            ans[x-u,y-v]+=(-1)**(i+j)
        return ans
    v=[(0,0),(1,0),(1,1),(2,1),(2,2)]
    three=autocorr(v[:3])
    assert three==autocorr(v[1:4])
    five=autocorr(v)
    residual=Counter(five)
    residual.subtract(three)
    h=Counter({(0,0):1})
    h.subtract(three)
    for a in [-1,1]:
        for (x,y),c in h.items():
            residual[x+a,y+a]+=c
    assert all(c==0 for c in residual.values())
    print("Laurent coefficient residual: zero")


def margins():
    # Endpoints in D; keep rational bounds on square roots.
    D=Q(6,5)
    assert 12*(2-D)**2>(1+D)**2
    assert (2*Q(5,6)**2-1)**2<1-Q(11,12)**2
    assert 2*D*D<3
    a=Q(9,10)
    b=1+a*a*(D-1)
    assert a*a*D<1 and b<Q(117,100)
    assert b*b-a*a<1
    assert D*b<2*a*Q(4,5)
    assert Q(4,5)**2<=1-(D/2)**2
    assert D-1<D/2 and D**2<2
    assert (3-D)/D>Q(122,100)**2
    assert 0<2-D*D and 2-D*D>(Q(194,100)-D)**2
    assert (1+D)<Q(114,100)*Q(194,100)
    assert Q(87,100)**2>Q(3,4)
    # The bare-edge pair budget with every possible clipped count.
    for left,right in product(range(7),repeat=2):
        for ext in range(3):
            for mix in range(5):
                if 2*ext+mix<=4 and mix<=2*(left+right):
                    assert ext+mix<=2+left+right
    print("guard and bare-edge inequalities: passed")


def pair(x,y):
    return min(x,y),max(x,y)


def paths(bits):
    # Each cut is a lattice point on a connected monotone chain.
    # Track the first coordinate by its prefix sum.
    return [(sum(bits[:j]),j-sum(bits[:j])) for j in range(len(bits)+1)]


def test(r,first,last):
    # Labels 1..r, A=r+1, V=r+2. Each following label is a cut site.
    A,V=r+1,r+2
    odd=list(range(1,r+1,2))
    even=list(range(2,r+1,2))
    R,L=odd[-1],even[-1]
    hi={pair(j,j+t) for t in (1,3) for j in range(1,r+1-t)}
    hi.add((A,V))
    def insert(c,start,sides):
        x,y=c[-1]
        U=list(range(start,start+x+1))
        F=list(range(start+x+1,start+x+y+2))
        a,b,f,g=sides
        hi.update(pair(U[i],F[j]) for i,j in c)
        hi.update([pair(a,F[0]),pair(b,F[-1]),pair(f,U[0]),pair(g,U[-1])])
        return U,F
    X,Y=insert(first,V+1,(R,A,L,V))
    Z,T=insert(last,Y[-1]+1,(A,2,V,1))
    vertices=odd+X+[A]+Z+even+Y+[V]+T
    prev={w:vertices[j-1] for j,w in enumerate(vertices)}
    nxt={v:k for k,v in prev.items()}
    high={w:set() for w in vertices}
    for a,b in hi:
        high[a].add(b)
        high[b].add(a)
    flank={}
    for w,t in high.items():
        assert w not in t and {prev[w],nxt[w]}.isdisjoint(t)
        lo,=[x for x in t if prev[x] not in t]
        up,=[x for x in t if nxt[x] not in t]
        flank[w]={prev[lo],nxt[up]}
    potential={pair(x,y) for x,nb in flank.items() for y in nb if x in flank[y]}
    total=len(potential)
    for left,right,num,legs in [([R,*X,A],[L,*Y,V],len(first),{pair(R,V),pair(A,L)}),
                                ([A,*Z,2],[V,*T,1],len(last),{pair(A,1),pair(V,2)})]:
        internal=potential & {pair(a,b) for a in left for b in right}
        assert len(internal)<=num+int(num==1)
        assert not (legs & internal) or num==1
        assert num>1 or (internal<=legs)
        potential-=internal
    remaining=len(potential)
    five={pair(i,i+5) for i in range(1,r-4)}
    assert five<=potential
    potential-=five
    # Assign the slots from cut endpoints: W is an active unit
    # neighbor of one end and a cyclic neighbor of the other.
    uses=set()
    for i,j in potential:
        slots=set()
        for u,v in [(i,j),(j,i)]:
            for w in (prev[v],nxt[v]):
                if u>V and w<=V and w in high[u]:
                    slots.add((w,v))
        if i<=r or j<=r:
            assert len(slots)==1
            assert slots<={(1,3),(2,4),(r-1,r-3),(r,r-2)}
        else:
            assert len(slots)==2 and all(w in [A,V] for w,_ in slots)
            assert pair(i,j) in {pair(X[-1],T[0]),pair(Y[-1],Z[0])}
        assert uses.isdisjoint(slots)
        uses.update(slots)
    return total,remaining


def checks():
    count=total=residual=0
    for n in range(9):
        for word in product((0,1),repeat=n):
            for k in range(n+1):
                p,q=paths(word[:k]),paths(word[k:])
                for r in [6,7,8,9,10,11,12,13,14,23,24]:
                    t,b=test(r,p,q)
                    count+=1
                    total+=t
                    residual+=b
    print("finite diagnostic: cases, mutual flanks, exterior pairs",count,total,residual)
    long=[paths([0]*91),paths([1]*91),paths([0,1]*63),paths([1]*60+[0]*38)]
    for r,x,y in product([6,7,48,49,102,103],long,long):
        test(r,x,y)
    print("96 additional long-chain stress cases: passed")


polynomial()
margins()
checks()
