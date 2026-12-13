"""Finite exact diagnostics for ordered turns. Python 3.9+, no dependencies.

Each entry (p,q) stands for beta = 2 atan(q/p), p,q>0.
Gaussian-integer products represent half angles; all score squares
and all local bevel vertices are rational.
"""
from fractions import Fraction as Q
from itertools import combinations,product
from collections import Counter
from functools import lru_cache
from random import Random

def mul(x,y):
    a,b=x; c,d=y
    return (a*c-b*d,a*d+b*c)
def dot(x,y):return x[0]*y[0]+x[1]*y[1]
def diff(x,y):return (x[0]-y[0],x[1]-y[1])
def scale(r,x):return (r*x[0],r*x[1])
def J(x):return (-x[1],x[0])
def cross(x,y):return dot(J(x),y)
def sq(x):return dot(x,x)


@lru_cache(None)
def angle(word):
    if not word:return (1,0)
    return mul(angle(word[:-1]),word[-1])


@lru_cache(None)
def sin2(G):return Q(G[1]**2,sq(G))


def score3(a,b,c):
    # a,b,c are the squares of half-turn sines or of half-sides.
    if 2*max(a,b,c)>=a+b+c:return None
    u=4*a*b*c/(2*(a*b+b*c+c*a)-a*a-b*b-c*c)
    assert max(a,b,c)<u
    return u


def parts(word,cuts):
    v=word+word
    return tuple(v[i:j] for i,j in zip(cuts,cuts[1:]+(cuts[0]+len(word),)))


def score(blocks):
    u=tuple(angle(b) for b in blocks)
    if len(blocks)==2:
        a,b=u
        return sin2(a if cross(a,b)>=0 else b)
    if min(x[0] for x in u)<=0:return None
    val=score3(*(sin2(x) for x in u))
    if val is not None:assert val<1
    return val


def scan(word):
    """Three rolling scans, with no trigonometric evaluations."""
    n=len(word)
    for sign,pair in [(1,True),(1,False),(-1,False)]:
        w=word if sign==1 else word[::-1]
        v=w+w
        end=0
        for i in range(n):
            end=max(i,end)
            while end<i+n-1:
                x=angle(v[i:end+1])
                y=angle(v[end+1:i+n])
                test=cross(x,y)
                if test<0 or (not pair and test==0):break
                end+=1
            if end==i:continue
            if pair:yield tuple(sorted((i,end%n)))
            elif end<i+n-1:
                yield tuple(sorted((sign*j)%n for j in (i-1,i,end)))


def normal(w):
    z=angle(w)
    return scale(Q(1,sq(z)),mul(z,z))


def bevel(block,e):
    n0=(Q(1),Q(0))
    nf=normal(block)
    chain=[n0]
    for j in range(1,len(block)):
        T=J(normal(block[:j]))
        assert dot(T,n0)<0<dot(T,nf)
        assert dot(T,J(diff(n0,scale(-1,nf))))>0
        chain.append(diff(chain[-1],scale(-e,T)))
    V=diff(chain[-1],nf)
    for j,P in enumerate(chain):
        if j and not sq(P)<1:return None
        if j<len(block)-1 and not sq(diff(P,V))<1:return None
    return V,chain


def test_triple(blocks,e):
    data=[bevel(b,e) for b in blocks]
    if None in data:return False
    sides=[sq(V) for V,_ in data]
    u=score3(*(v/4 for v in sides))
    if u is None or u>=1:return False
    for i,(V,chain) in enumerate(data):
        # Third center in this edge frame is xV + sqrt(y2) JV.
        d=sides[i]; h=sides[i-1]; k=sides[(i+1)%3]
        x=(d+h-k)/(2*d)
        y2=h/d-x*x
        if not y2>0:return False
        for P in chain:
            c=cross(V,P)
            if c<=0:return False
            z=sq(P)+h-1-2*x*dot(P,V)
            if z>=0 and z*z>=4*y2*c*c:return False
    return True


def words():
    alphabet=[(5,1),(3,1),(2,1),(1,1),(1,2)]
    for n in range(2,8):
        for w in product(alphabet,repeat=n):
            if any(w[i:]+w[:i]<w for i in range(1,n)):continue
            yield w
    rng=Random(314159)
    for n in [8,9,11,17,23]:
        yield ((n,1),)*n
        for _ in range(30):
            yield tuple((n,rng.randrange(1,5)) for _ in range(n))
    for q in [10**6,10**24]:
        yield ((1,q),(q,1),(q,1))
        yield ((q,1),)*7
        yield ((1,q),(1,q),(q+1,1))
        yield ((q,1),(1,q),(q,1),(q,1))


def main():
    counts=Counter()
    for w in words():
        n=len(w)
        if any(angle(w[:i])[1]<=0 for i in range(1,n+1)):continue
        counts["lists"]+=1
        best=Q(0); wins=set()
        for m in (2,3):
            for cuts in combinations(range(n),m):
                blocks=parts(w,cuts)
                s=score(blocks)
                counts["full splits"]+=1
                if s is None:continue
                if m==3:
                    # 2*arcsin(sqrt(s)) < S/2 without radicals.
                    full=angle(w)
                    assert 1-2*s>0 if full[0]==0 else True
                    if full[0]>=0:
                        assert 1-2*s>0 and (1-2*s)**2*sq(full)>full[0]**2
                    elif 1-2*s<0:
                        assert (1-2*s)**2*sq(full)<full[0]**2
                if s>best:best,wins=s,set()
                if s==best:wins.add(cuts)
        proposed=list(scan(w))
        assert len(proposed)<=3*n and wins<=set(proposed)
        counts["scanned"]+=len(proposed)
        assert best>0
        for key in sorted(wins):
            b=parts(w,key)
            if len(key)==2:
                a,c=map(angle,b)
                assert min(a[0],c[0])>0
                q=cross(a,c)
                ok=(q<0 or len(b[0])==1) and (q>0 or len(b[1])==1)
                counts["attained pair" if ok else "strict pair"]+=1
            else:
                assert any(len(B)==1 for B in b)
                counts["attained triple" if n==3 else "strict triple"]+=1
                if n>3:
                    for k in [5,10,20,40,80,160,320]:
                        if test_triple(b,Q(1,2**k)):
                            counts["bevels"]+=1
                            break
                    else:raise AssertionError("no certified bevel")
    assert counts["strict triple"]==counts["bevels"]>0
    print(sorted(counts.items()))
    print("All exact checks passed")


if __name__=="__main__":
    if not __debug__:raise RuntimeError("enable assertions")
    main()
