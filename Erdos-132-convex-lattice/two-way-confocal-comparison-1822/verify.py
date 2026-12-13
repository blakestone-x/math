"""Rational tests for inverse confocal accounting. Python 3.9+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations

totals = Counter()


def tr(A):
    return tuple(zip(*A))


def scale(c,A):
    return tuple(tuple(c*x for x in r) for r in A)


def add(A,B):
    return tuple(tuple(x+y for x,y in zip(r,s)) for r,s in zip(A,B))


def dot(u,v):
    return sum(x*y for x,y in zip(u,v))


def mul(A,B):
    return tuple(tuple(dot(r,s) for s in tr(B)) for r in A)


def mv(A,x):
    return tuple(dot(r,x) for r in A)


def det(A):
    if not A:
        return 1
    return sum((-1)**j*c*det(tuple(r[:j]+r[j+1:] for r in A[1:]))
               for j,c in enumerate(A[0]) if c)


def inverse(A):
    d=det(A)
    assert d
    return tr(tuple(tuple(F((-1)**(i+j)*det(tuple(r[:j]+r[j+1:]
                    for r in A[:i]+A[i+1:])),d)
                    for j in range(len(A))) for i in range(len(A))))


def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))


def sq(x):
    return dot(x,x)


def shape(A):
    return tuple(sq(sub(p,q)) for p,q in combinations(A,2))


def record(A,x):
    return tuple(sq(sub(x,p)) for p in A)


def matrix(A,B):
    # Reconstruct y=Lx+t directly by ordered distance differences.
    W=tuple(sub(p,B[0]) for p in B[1:])
    rows=tuple(sub(A[i],A[0])+(F(sq(B[i])-sq(B[0])-sq(A[i])+sq(A[0]),2),)
               for i in (1,2))
    L=mul(inverse(W),rows)
    H0=None
    for p,q in zip(A,B):
        X=((1,0,-p[0]),(0,1,-p[1]))
        Y=tuple(r[:2]+(r[2]-q[i],) for i,r in enumerate(L))
        H=add(mul(tr(X),X),scale(-1,mul(tr(Y),Y)))
        if H0 is None:
            H0=H
        assert H==H0
    return L,H


def key(A):
    return scale(1/F(next(x for r in A for x in r if x)),A)


def on(A,p):
    u=p+(1,)
    return not dot(u,mv(A,u))


E=((1,0,0),(0,1,0),(0,0,0))
I=((1,0),(0,1))
J=((1,0,0),(0,1,0))


def shift(A,t):
    D=mul(mul(J,A),tr(J))
    W=add(I,scale(-t,D))
    assert W[0][0]>0 and det(W)>0
    X=mul(J,A)
    B=add(A,scale(t,mul(mul(tr(X),inverse(W)),X)))
    assert inverse(B)==add(inverse(A),scale(-t,E))
    return B


def models():
    circle=((1,0,0),(0,1,0),(0,0,-25))
    sites=tuple((x,y) for x in range(-5,6) for y in range(-5,6) if x*x+y*y==25)
    scales=(F(1,2),F(2,3),F(5,4),F(3,1))
    yield circle,sites,[(u,u) for u in scales]
    parabola=((1,0,0),(0,0,-F(1,2)),(0,-F(1,2),0))
    yield parabola,tuple((t,t*t) for t in range(-4,5)),[(u,F(1)) for u in scales]
    hyperbola=((1,0,0),(0,-1,0),(0,0,-1))
    sites=tuple(((1+t*t)/(1-t*t),2*t/(1-t*t)) for t in (F(i,6) for i in range(-4,5)))
    curve=[]
    for t in (F(1,3),F(-1,3),F(1,5),F(-1,5)):
        u,v=(1-2*t-t*t)/(1+t*t),(1+2*t-t*t)/(1+t*t)
        assert u*u+v*v==2 and u>0 and v>0
        curve.append((u,v))
    yield hyperbola,sites,curve


def comparisons():
    P=set()
    parts=[]
    placements=set()
    data=[]
    for j,(G,X,samples) in enumerate(models()):
        for short in (0,1):
            Y=X[:4] if short else X
            R=((F(3,5),-F(4,5),100*(2*j+short)),
               (F(4,5),F(3,5),-17),(0,0,1))
            def move(p):
                return mv(R,p+(1,))[:2]
            G0=mul(mul(tr(inverse(R)),G),inverse(R))
            part=tuple(map(move,Y))
            assert all(on(G0,x) for x in part)
            assert not set(part).intersection(set().union(*parts))
            P.update(part)
            parts.append(set(part))
            for u,v in samples:
                t=u*u-1
                assert t!=0
                F0=shift(G,-t)
                Z=tuple((u*x,v*(y+t*G[1][2])) for x,y in Y)
                # Opposing anchors are scaled first anchors, with the
                # constant translation dictated by the affine term.
                tests=[(move((u*x,v*y+t*G[1][2]/2)),(x,y+t*G[1][2]/2)) for x,y in Y]
                P.update(Z)
                for x,y in tests:
                    P.update((x,y))
                for i in range(len(Y)):
                    a=tuple(part[(i+h)%len(Y)] for h in range(3))
                    b=tuple(Z[(i+h)%len(Y)] for h in range(3))
                    assert shape(a)!=shape(b)
                    placements.add(a)
                    L,H=matrix(a,b)
                    assert H==scale(t,mul(mul(tr(inverse(R)),F0),inverse(R)))
                    C=shift(H,1)
                    assert C==scale(t,G0)
                    if not det(mul(mul(J,C),tr(J))):
                        totals['rank-one comparisons']+=1
                    for w in (F(-3),F(2,7)):
                        T=shift(scale(w,C),-1/w)
                        assert T==scale(w,H)
                        totals['reverse scale checks']+=1
                    for x,y in tests:
                        assert on(H,x) and mv(L,x+(1,))==y and record(a,x)==record(b,y)
                        totals['generated matching tests']+=1
                    data.append((a,shape(b),H,C,len(part)))
                    totals['proper comparisons']+=1
    low=Counter()
    seen=defaultdict(set)
    charges=defaultdict(set)
    cost=0
    for a,b,H,C,t in data:
        seen[a,key(H)].add(b)
        if t<=4:
            low[key(H)]+=1
        else:
            for x in P:
                if on(H,x):
                    charges[a,key(C),x].add(b)
                    cost+=1
    assert all(len(V)==1 for V in seen.values())
    assert max(low.values())<=min(len(placements),len(P)*4**2)
    assert all(len(V)==1 for V in charges.values())
    assert cost<=len(P)*len({(a,c) for a,c,x in charges})
    totals['rich conic charges']=cost
    totals['low conic weights']=sum(low.values())
    totals['local parts']=len(parts)


def exponents():
    for eps in (F(1,50000),F(1,1000),F(1,100)):
        A,B=10/(2-21*eps),21/(2-21*eps)
        assert A>=5 and B>3
        assert B*(1-F(19,21)-eps)==1 and A/B==F(10,21)
        for z in (F(1,10),F(3,20),F(4,15),F(27,100),F(1,2)):
            assert A-3+(3-B)*z==(4-15*z+63*eps*(1-z))/(2-21*eps)
            totals['power identities']+=1


if __name__=='__main__':
    assert __debug__
    comparisons()
    exponents()
    for key in sorted(totals):
        print(key,totals[key])
