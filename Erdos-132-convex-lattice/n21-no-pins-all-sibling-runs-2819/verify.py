"""Exact check of the two exceptional angular chains. Analytic theorem is separate."""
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


def lift(o):
    return o if isinstance(o,I) else I(o)


def root(o):
    o=lift(o)
    assert o.a>=0
    scale=10**22
    i=isqrt(o.a*scale*scale//1)
    j=isqrt(o.b*scale*scale//1)+1
    a,b=Q(i,scale),Q(j,scale)
    assert 0<=a*a<=o.a<=o.b<b*b
    return I(a,b)


def e_mul(A,B):
    a,b=A
    c,d=B
    return a*c-b*d,a*d+b*c


def e_pow(A,n):
    if n<0:
        A=(A[0],-A[1])
        n=-n
    V=(I(1),I(0))
    for _ in range(n):
        V=e_mul(V,A)
    return V


def norm2(P,Q):
    x,y=(lift(a)-b for a,b in zip(P,Q))
    return x*x+y*y


D=Q(11,10)


def parameters(x):
    H=root(D*D-x*x/4) if not isinstance(x,I) else root(D*D-x*x*Q(1,4))
    F=root(1-x*x/4) if not isinstance(x,I) else root(1-x*x*Q(1,4))
    m=H-F
    s=m*Q(1,2*D)
    v=m*Q(1,2)
    h=x*s
    assert 0<s.a<=s.b<Q(1,10) and 0<v.a<=v.b<Q(1,10)
    assert 0<h.a<=h.b<Q(1,10)
    return H,F,m,(root(1-s*s),s),(root(1-v*v),v),(root(1-h*h),h)


def value(t,x):
    _,_,_,a,b,c=parameters(I(x))
    return e_mul(e_mul(e_pow(a,t),e_pow(b,1-t)),e_pow(c,-1))[1]


def bracket(t,l,u):
    f,g=value(t,l),value(t,u)
    assert f.a>0 and g.b<0
    for _ in range(28):
        x=(l+u)/2
        s=value(t,x)
        if s.a>0:
            l=x
        elif s.b<0:
            u=x
        else:
            break
    assert u-l<Q(1,10**9)
    return I(l,u)


def coordinate(t,l,u):
    x=bracket(t,l,u)
    H,F,m,a,b,c=parameters(x)
    assert m.a>D-1 and m.b<Q(1,5)
    P=dict(T=(0,0),L=(H,x*Q(1,2)),R=(H,-x*Q(1,2)),J=(m,0),
           A=(Q(3,4),D/2),B=(Q(3,4),-D/2))
    for j in range(t+1):
        E=e_pow(a,2*j-t)
        P["X"+str(j)]=(D*E[0],D*E[1])
    for k in range(t):
        P["I"+str(k)]=e_mul(e_mul(e_pow(a,-t),c),e_pow(b,2*k))
    dia=[("T","L"),("T","R"),("A","B")]+[("T","X"+str(j)) for j in range(t+1)]
    uni=[("J","L"),("J","R")]+[("T","I"+str(k)) for k in range(t)]
    mini=[("T","J"),("X0","I0"),("X"+str(t),"I"+str(t-1))]
    mini += [("X"+str(j),"X"+str(j+1)) for j in range(t)]
    mini += [("I"+str(k),"I"+str(k+1)) for k in range(t-1)]
    labels={}
    for pairs,r in [(dia,I(D)),(uni,I(1)),(mini,m)]:
        for x,y in pairs:
            key=tuple(sorted((x,y)))
            assert key not in labels
            labels[key]=r*r
    rest=0
    for x,y in combinations(sorted(P),2):
        d=norm2(P[x],P[y])
        if (x,y) in labels:
            s=labels.pop((x,y))
            assert d.a<=s.b and s.a<=d.b
        else:
            assert m.b*m.b<d.a<=d.b<1,(t,x,y,d.a,d.b)
            rest+=1
    assert not labels and rest=={3:58,4:81}[t]

    if t==3:
        rank=[("X0","X1"),("I1","X1"),("I0","X1"),("I1","X0"),("I0","X2"),
              ("I0","I2"),("X0","X2"),("I0","X3"),("X0","X3")]
    else:
        rank=[("X0","X1"),("I1","X1"),("I1","X2"),("I0","X1"),("I0","I2"),
              ("X0","X2"),("I0","I3"),("X0","X3"),("X0","X4")]
    lengths=[norm2(P[x],P[y]) for x,y in rank]
    assert lengths[-1].b<1
    assert all(a.b<b.a for a,b in zip(lengths,lengths[1:]))
    print("t",t,"sites",len(P),"strict pairs",rest,"strictly ordered subunit labels",len(rank))


def rational_guards():
    x=Q(1,9)
    assert x-x**3/6>Q(1,10)
    assert Q(2)<Q(99,25)
    assert Q(29,8)<Q(99,25)
    assert Q(5,2)-Q(5,2)**3/(6*81)>Q(12,5)
    assert Q(7,6)<Q(6,5)**2
    assert Q(7,6)**2/Q(99,100)<Q(6,5)**2
    assert Q(829,100)<Q(74,25)**2
    assert all(Q(j+1)-Q((j+1)**3,6*81)>j for j in range(5))
    print("scalar angular/rank guard checks passed")


if __name__=="__main__":
    assert __debug__, "assertions must be enabled"
    rational_guards()
    coordinate(3,Q(7999,10000),Q(4,5))
    coordinate(4,Q(3499,5000),Q(7,10))
