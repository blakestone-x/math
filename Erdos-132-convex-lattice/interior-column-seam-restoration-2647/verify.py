from fractions import Fraction as F
from itertools import combinations
from math import isqrt

N = 10**12


def I(a):
    return a if isinstance(a, tuple) else (F(a), F(a))


def plus(a, b):
    l, r = I(a)
    x, y = I(b)
    return l+x, r+y


def neg(a):
    l, r = I(a)
    return -r, -l


def minus(a, b):
    return plus(a, neg(b))


def mul(a, b):
    l, r = I(a)
    x, y = I(b)
    v = (l*x, l*y, r*x, r*y)
    return min(v), max(v)


def recip(a):
    l, r = I(a)
    assert l > 0
    return 1/r, 1/l


def square(a):
    l, r = I(a)
    return (0 if l <= 0 <= r else min(l*l, r*r), max(l*l,r*r))


def root(a):
    def enclosure(x):
        x = F(x)*N*N
        p = isqrt(x.numerator//x.denominator)
        return F(p,N), F(p+1,N)
    l, r = I(a)
    assert l >= 0
    return enclosure(l)[0], enclosure(r)[1]


def addz(a,b):
    return tuple(plus(x,y) for x,y in zip(a,b))


def subz(a,b):
    return tuple(minus(x,y) for x,y in zip(a,b))


def scale(a,q):
    return tuple(mul(x,q) for x in a)


def mirror(a):
    return a[0], neg(a[1])


def rmul(a,b):
    # Rational, exact complex multiplication for named angles.
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def unit(q):
    return (1-q*q)/(1+q*q), 2*q/(1+q*q)


def powr(a,k):
    out = (F(1),F(0))
    for _ in range(k):
        out = rmul(a,out)
    return out


def sd(a,b):
    x,y = subz(a,b)
    return plus(square(x),square(y))


def orient(a,b,c):
    x,y = subz(b,a)
    u,v = subz(c,a)
    return minus(mul(x,v),mul(y,u))


def control():
    U,V = unit(F(1,200)),unit(F(1,10))
    cs = rmul(U,V)
    gamma = rmul(powr(U,3),powr(V,2))
    D2 = 1/(1-8*U[1]*V[1]*cs[0])
    D = root(D2)
    k = mul(D,2*V[1])
    f = root(minus(1,mul(F(1,4),square(k))))
    P3 = (0,0)
    P1 = scale((cs[1],cs[0]),k)
    P2 = scale((U[0],-U[1]),D)
    P0 = addz(P1,scale((gamma[0],-gamma[1]),D))
    Y = addz(scale(P1,F(1,2)),scale((cs[0],-cs[1]),f))
    avec = scale((F(7,50),F(24,50)),D)
    P = {'0':P0,'1':P1,'2':P2,'3':P3,'4':mirror(P2),'5':mirror(P1),'6':mirror(P0),
         'Y':Y,'Z':mirror(Y),'A':subz((F(1,3),0),avec),'B':addz((F(1,3),0),avec),
         'G':(F(1,5),F(12,25)),'L':(F(12,25),F(-12,25))}
    d_edges={frozenset(e) for e in ('01','12','23','34','45','56','AB')}
    u_edges={frozenset(e) for e in ('03','14','25','36','1Y','3Y','3Z','5Z','GL')}
    d3_edges={frozenset(e) for e in ('5Y','1Z')}
    minimums={frozenset(e) for e in ('2Y','4Z')}
    assert len(P)==13 and not d_edges & u_edges and len(u_edges)==9
    cyclic='135AL0246BG'
    for a,b,c in combinations(cyclic,3):
        assert orient(P[a],P[b],P[c])[0]>0
    lower, upper=F(9933,10000),F(9935,10000)
    lm,um=F(79,10000),F(81,10000)
    lows=0
    for a,b in combinations(P,2):
        e=frozenset((a,b));q=sd(P[a],P[b])
        if e in d_edges:
            assert q[0]<=D2<=q[1]  # identities are proved algebraically in the text
        elif e in u_edges:
            assert q[0]<=1<=q[1]
        else:
            lows+=1
            assert q[0]>lm*lm
            if e in d3_edges:
                assert lower*lower<q[0]<=q[1]<upper*upper
            else:
                assert q[1]<F(99,100)**2
            if e in minimums:
                assert q[1]<um*um
            else:
                assert q[0]>um*um
    assert D[0]>1 and D[1]<F(126,125)
    assert (1-lower*lower)/lm+um<F(17,10) and F(17,10)**2<3
    assert 3*(1-upper*upper)**2>(D2-1)**2
    assert lows==62
    print("13 exact sites: 165 strict active/cut triples, 7 diameters, 9 units, one cut, two interior selected seams.")
    print("62 strict lows; 0.9933<d<0.9935, d ties opposite flanks 5Y and 1Z; 0.0079<m<0.0081.")
    print("Strict original low ratio below 17/10; delta>p/sqrt(3). One genuine two-seam receiving-column collision.")


def index_roles():
    rows=collisions=0
    for t in range(5,129):
        all_receivers={}
        for u in range(2,t):
            for side in (-1,1):
                target=u+3*side
                if not 1<=target<=t:
                    continue
                j=u+side
                assert 3<=j<=t-2
                all_receivers.setdefault(j,[]).append((u,target))
                rows+=1
        for j,r in all_receivers.items():
            assert len(r)<=2
            if len(r)==2:
                assert sorted(r)==[(j-1,j+2),(j+1,j-2)]
                assert j-2>=1 and j+2<=t
                collisions+=1
    print(f"{rows} signed flank/receiver roles, {collisions} two-source windows; no receiver P2 or P(t-1).")


def deficit():
    rows=0
    for J in range(129):
        for e in range(min(2,J)+1):
            for F in range(J+1):
                pos=max(0,F-e)
                assert J-F+(pos+1)//2 >= (J-e+1)//2
                assert J-F+pos >= J-e
                rows+=1
    print(f"{rows} integer deficit/restoration checks with exact e=0,1,2.")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    index_roles()
    deficit()
    control()
