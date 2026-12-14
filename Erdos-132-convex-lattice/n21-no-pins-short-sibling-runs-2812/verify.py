"""Exact scalar and coordinate controls; the 2812 proof is analytic."""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt


class I:
    def __init__(self,a,b=None):
        self.a,self.b=Q(a),Q(a if b is None else b)
        assert self.a<=self.b
    def __neg__(self):
        return I(-self.b,-self.a)
    def __add__(self,q):
        q=lift(q)
        return I(self.a+q.a,self.b+q.b)
    __radd__=__add__
    def __sub__(self,q):
        return self+-lift(q)
    def __rsub__(self,q):
        return lift(q)+-self
    def __mul__(self,q):
        q=lift(q)
        z=[x*y for x in (self.a,self.b) for y in (q.a,q.b)]
        return I(min(z),max(z))
    __rmul__=__mul__


def lift(q):
    return q if isinstance(q,I) else I(q)


def root(q):
    q=lift(q)
    assert q.a>=0
    C=10**14
    a=isqrt(q.a*C*C//1)
    b=isqrt(q.b*C*C//1)+1
    l,u=Q(a,C),Q(b,C)
    assert 0<=l*l<=q.a<=q.b<u*u
    return I(l,u)


def norm2(P,Q):
    u,v=(lift(x)-y for x,y in zip(P,Q))
    return u*u+v*v


def arithmetic():
    t=Q(3,5)
    psi=t-t**3/3+t**5/5-t**7/7
    assert Q(13,36)>t*t and psi>Q(53,100)
    assert Q(8,7)>Q(53,50)**2
    assert Q(159,50)>Q(22,7)
    assert Q(3)>Q(5,3)**2
    assert Q(1,5)**2+Q(1,5)*Q(5,3)>Q(13,36)
    assert Q(1,6)**2+Q(1,6)*Q(5,3)>Q(17,64)
    assert Q(16,15)**2-Q(14,15)**2/4>Q(19,20)**2
    assert 1-Q(16,15)**2/4<Q(17,20)**2
    assert Q(9,8)**2-Q(7,8)**2/4>1
    assert 1-Q(9,8)**2/4<Q(5,6)**2
    assert Q(1,15)*Q(2,25)**2/4==Q(1,9375)
    assert Q(1,8)*Q(2,15)**2/4==Q(1,1800)
    assert Q(1,12)*Q(1,9)==Q(1,108)
    assert Q(1,10)*Q(1,7)==Q(1,70)
    assert (2*Q(1,108)**2)/Q(143,72)==Q(144,143*11664)<Q(1,9375)
    assert (2*Q(1,70)**2)/Q(99,50)==Q(1,4851)<Q(1,1800)<Q(1,30)
    assert Q(7,6)+Q(1,5)<Q(5,3)<Q(17,10) and Q(3)>Q(17,10)**2
    assert 4-Q(7,6)**2>1
    print("angular, midpoint, and rational cancellation margins checked")


def coordinate_control():
    D=Q(11,10)
    ell=Q(2,3)
    H=root(D*D-ell*ell/4)
    F=root(1-ell*ell/4)
    m=H-F
    s=m*Q(1,2*D)
    c=root(1-s*s)
    cd,sd=1-2*s*s,2*s*c
    st=ell*s
    ct=root(1-st*st)
    cdt,sdt=cd*ct+sd*st,sd*ct-cd*st
    P=dict(T=(0,0),W=(D,0),X=(D*cd,-D*sd),R=(D*cd,D*sd),
           L=(H,ell/2),N=(H,-ell/2),J=(m,0),Y=(cdt,-sdt),Z=(cdt,sdt),
           A=(Q(3,5),D/2),B=(Q(3,5),-D/2))
    tags={}
    for label,text in [(I(D),"TX TW TR TL TN AB"),(I(1),"TY TZ JL JN"),
                       (m,"XW WR XY RZ TJ")]:
        for q in text.split():
            key="".join(sorted(q))
            assert key not in tags
            tags[key]=label*label
    seen=0
    for a,b in combinations(sorted(P),2):
        v=norm2(P[a],P[b])
        if a+b in tags:
            z=tags.pop(a+b)
            assert z.a<=v.b and v.a<=z.b
        else:
            assert m.b*m.b<v.a<=v.b<1,(a,b,v.a,v.b)
            seen+=1
    assert not tags and seen==40
    assert Q(105,1000)<m.a<=m.b<Q(106,1000)
    assert D-1<m.a and m.b<Q(1,5)
    assert 2*sdt.a>m.b
    print("11-site genuine seam control, 40 strict pairs; inward partner chord > minimum")
    print("hypothetical centered arc point has radial gap below minimum")


if __name__=="__main__":
    assert __debug__, "assertions must be enabled"
    arithmetic()
    coordinate_control()
