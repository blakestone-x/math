"""Finite rational diagnostics for the iid packet width criterion.
No claim that the finite laws here have support accumulating at zero.
Compare stdout to replay.txt; no dependencies beyond standard Python 3.
"""
from fractions import Fraction as F
from itertools import product,combinations_with_replacement
from collections import Counter
from math import comb

one,zero=F(1),F(0)
count=Counter()


def dual(cells):
    # Cells contain (size per reward, total reward). Independent LP-dual value.
    return min(z+sum(r*max(0,1-z*t) for t,r in cells)
               for z in [zero]+[1/t for t,r in cells])


def integer(cells):
    # Dynamic program, no sorting by price.
    q={zero:zero}
    for t,r in cells:
        nxt=q.copy()
        for w,u in q.items():
            if w+t*r<=1:
                nxt[w+t*r]=max(nxt.get(w+t*r,zero),u+r)
        q=nxt
    return max(q.values())


def packet_law(A,B):
    # A complete packet with probability 1/3, B with probability 2/3.
    law=((A,F(1,3)),(B,F(2,3)))
    assert all(sum(r for t,r in cells)<=1 for cells,w in law)
    cells=[(t,r*w) for bag,w in law for t,r in bag]
    ratios=sorted(set(t for t,r in cells))
    weight=lambda x:sum(t*r for t,r in cells if t<=x)
    price=sorted({zero,one}|{1/t for t in ratios})
    bands=[(z,z-x,weight(1/z)) for x,z in zip(price,price[1:])]
    # Precompute the inverse weighted graph with the discontinuities in g.
    knots=[(t,weight(t)) for t in ratios if t<=1]
    if not knots:
        return
    knots=[(zero,zero)]+knots
    def y(v):
        return next(t for t,q in knots if q>=v)
    def mark(v,bag,U):
        t=y(v)
        if v==0:
            return zero
        left=sum(x*r for x,r in cells if x<t)
        theta=(v-left)/(weight(t)-left)
        return sum(x*r for x,r in bag if x<t or x==t and U<=theta)
    def Q(v):
        if not v:
            return zero
        t=y(v)
        left=sum(x*r for x,r in cells if x<t)
        theta=(v-left)/(weight(t)-left)
        return sum(w*((1-theta)*sum(x*r for x,r in bag if x<t)**2+
                       theta*sum(x*r for x,r in bag if x<=t)**2)
                   for bag,w in law)
    grid=[zero]
    for (_,a),(t,b) in zip(knots,knots[1:]):
        grid.extend(a+j*(b-a)/3 for j in range(1,4))
    vals={}
    for v in grid:
        vals[v]=[(mark(v,bag,F(2*i+1,6)),w/3) for bag,w in law for i in range(3)]
        assert sum(x*w for x,w in vals[v])==v
        assert sum(x*x*w for x,w in vals[v])==Q(v)<=v*y(v)
        count['partial ranks']+=1
    for v,w in combinations_with_replacement(grid,2):
        if v==w:
            continue
        assert all(x<=xx for (x,p),(xx,pp) in zip(vals[v],vals[w]))
        assert 0<=Q(w)-Q(v)<=2*y(w)*(w-v)
        if v:
            assert sum(dz for z,dz,q in bands if z>1 and v<=q<w)==1/y(v)-1/y(w)
            count['half-open inverse identities']+=1
            if Q(w)/w<Q(v)/v:
                count['strictly falling A']+=1
    for n in (2,3,4):
        u=F(1,n)
        H=dual([(t,r*n) for t,r in cells])
        assert H==sum(dz*min(1,n*q) for z,dz,q in bands)
        if u<=knots[-1][1]:
            assert H==n*sum((min(u,b)-min(u,a))/t for (_,a),(t,b) in zip(knots,knots[1:]))
            count['fluid inverse identities']+=1
        pp=pf=zero
        laws=[Counter() for _ in bands]
        for draws in product(law,repeat=n):
            prob=one
            offers=[]
            for bag,w in draws:
                prob*=w
                offers.extend(bag)
            frac=dual(offers)
            ip=integer(offers)
            assert 0<=frac-ip<=1
            pp+=prob*ip
            pf+=prob*frac
            for i,(z,dz,q) in enumerate(bands):
                laws[i][sum(x*r for x,r in offers if x*z<=1)]+=prob
            count['offline optima']+=1
        integrated=zero
        for (z,dz,q),l in zip(bands,laws):
            assert sum(x*w for x,w in l.items())==n*q
            D=min(1,n*q)-sum(w*min(1,x) for x,w in l.items())
            assert D==min(sum(w*max(0,x-1) for x,w in l.items()),
                          sum(w*max(0,1-x) for x,w in l.items()))
            if z>=1 and u<=knots[-1][1]:
                # D<=2 delta exactly by the monotone implicit root equation.
                assert D**2<=4*n*Q(u*(1-D/2))
                assert sum(w*(x-n*q)**2 for x,w in l.items())==n*(Q(q)-q*q)
                count['implicit-root comparisons']+=1
            integrated+=dz*D
        assert H-pf==integrated and 0<=H-pp-integrated<=1
    count['packet laws']+=1


def tails():
    # Atom of size 1/k when present. Evaluate both one-sided excesses exactly.
    for k,n,p in product((24,36,54),(60,90,125,180),
                          (F(1,19),F(1,10),F(1,5),F(1,3),F(1,2),F(2,3))):
        mu=n*p/k
        q=mu/k
        if mu<1 and 1-mu< F(16,k):
            continue
        h=sum(comb(n,j)*p**j*(1-p)**(n-j)*min(one,F(j,k)) for j in range(n+1))
        D=min(one,mu)-h
        assert D>0
        if mu<1:
            assert D**2*(1+(1-mu)**2/(16*q))**8<=q
            count['power-tail tests']+=1
        else:
            x=(mu-1)**2/(2*q)
            # The RHS below is <= q exp(-x); stronger and all rational.
            assert 0<=x<256 and D**2<=q*(1-x/256)**256
            count['lower-tail tests']+=1


if __name__=="__main__":
    offers=list(product((F(1,6),F(1,2),F(3,4),F(5,4)),(F(1,8),F(1,2))))
    packets=[()]+[(x,) for x in offers]
    packets+=[((t,F(1,2)),(u,F(1,2))) for t,u in
              combinations_with_replacement((F(1,6),F(1,2),F(3,4),F(5,4)),2)]
    for A,B in product(packets,repeat=2):
        packet_law(A,B)
    tails()
    assert len(count)==9 and min(count.values())>0
    for key,value in sorted(count.items()):
        print(key,value)

