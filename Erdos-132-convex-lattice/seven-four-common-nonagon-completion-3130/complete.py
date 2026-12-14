"""Nonagon realization and exact completion witnesses (standard library)."""
from fractions import Fraction as Q
from math import isqrt
from itertools import product
from collections import Counter
from sys import argv

if not __debug__:
    raise RuntimeError("Enable assertions.")

S = 10**70

def ceildiv(a,b):
    return -((-a)//b)

class I:
    def __init__(self,a,b=None):
        self.a,self.b=(a*S,a*S) if b is None else (a,b)
        assert isinstance(self.a,int) and isinstance(self.b,int) and self.a<=self.b

    def __neg__(self):
        return I(-self.b,-self.a)

    def __add__(self,y):
        y=cast(y)
        return I(self.a+y.a,self.b+y.b)

    __radd__=__add__

    def __sub__(self,y):
        return self+(-cast(y))

    def __rsub__(self,y):
        return cast(y)+(-self)

    def __mul__(self,y):
        y=cast(y)
        v=(self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b)
        return I(min(v)//S,ceildiv(max(v),S))

    __rmul__=__mul__

    def __truediv__(self,y):
        y=cast(y)
        assert y.a*y.b>0
        return self*I((S*S)//y.b,ceildiv(S*S,y.a))

    def __rtruediv__(self,y):
        return cast(y)/self

def cast(v):
    return v if isinstance(v,I) else I(v)

def rt(v):
    assert v.a>0
    return I(isqrt(v.a*S),isqrt(v.b*S)+1)



# z=cos(pi/9) is the sole root of 8z^3-6z-1 in (1/2,1).
z = I(93969262078590838*S//10**17,93969262078590839*S//10**17)
def poly(t):
    return 8*t**3-6*t-1
assert poly(Q(z.a,S))<0<poly(Q(z.b,S))
sine = rt(1-z*z)
a = 2+2*z
def square(v):
    if v.a<=0<=v.b:
        return I(0,ceildiv(max(v.a*v.a,v.b*v.b),S))
    return v*v
def subp(p,q):
    return p[0]-q[0],p[1]-q[1]
def dist2(p,q):
    x,y = subp(p,q)
    return square(x)+square(y)
def turn(p):
    x,y = p
    return -z*x+sine*y,-sine*x-z*y
def side(p):
    dx,dy = subp(P[1],P[0])
    ex,ey = subp(p,P[0])
    return dx*ey-dy*ex
P = [(I(1),I(0))]
for _ in range(8):
    P.append(turn(P[-1]))
assert side(P[7]).a>0 and side(P[8]).b<0
A = {h:dist2(P[0],P[h]) for h in range(1,5)}

def certificate(kind,L):
    assert 0<L.a<=L.b<S
    V = {'A'+str(k):A[k] for k in A}
    for k in range(1,4):
        V['B'+str(k)] = L*L*A[k]
    d = square(1-L)
    V['C0'] = d
    for k in range(1,5):
        V['C'+str(k)] = d+L*A[k]
    # The indicated equality is an exact defining equation, not
    # inferred from overlap. Keep a single representative for it.
    alias = {'C1':'A3'} if kind=='I' else {'C3':'B1'}
    for x,y in alias.items():
        assert max(V[x].a,V[y].a)<=min(V[x].b,V[y].b)
    order = sorted((k for k in V if k not in alias), key=lambda k:V[k].a)
    assert len(order)==11 and V[order[0]].a>0
    assert all(V[x].b<V[y].a for x,y in zip(order,order[1:]))
    assert order[:2]==['C0','B2'] and order[-2:]==[alias.get('C1','C1'),'A1']
    assert V['B2'].a>4*V['C0'].b and 169*d.a>V['C1'].b
    anchors = {'P'+str(k):P[k] for k in range(7)}
    anchors.update({'Y'+str(k):(L*P[k][0],L*P[k][1]) for k in range(2,6)})
    if '--table' not in argv:
        print(kind, 'order', ' '.join(order), 'alias', alias, 'gap > 2, q > 1/13')
    extra = {('A2','A3','+'):7,('A1','A2','-'):8}
    count = Counter()
    for p,q,sgn in product(order,order,('+','-')):
        x = (V[p]-V[q]+a)/(2*a)
        h = V[p]/a-square(x)
        if h.b<0:
            result = ('negative','-','-')
        else:
            b = I(isqrt(max(h.a,0)*S),isqrt(h.b*S)+1)
            if sgn=='-':
                b = -b
            dx,dy = subp(P[1],P[0])
            point = (1+x*dx-b*dy,x*dy+b*dx)
            for name,W in anchors.items():
                interval = dist2(point,W)
                if not any(interval.b>=V[k].a and interval.a<=V[k].b for k in order):
                    # Exactly this many sorted labels lie below the
                    # rejected distance interval to this anchor.
                    gap = sum(V[k].b<interval.a for k in order)
                    result = ('gap',name,str(gap))
                    break
            else:
                j = extra.pop((p,q,sgn))
                assert all(max(v.a,w.a)<=min(v.b,w.b) for v,w in zip(point,P[j]))
                result = ('outer','P'+str(j),'-')
        if '--table' in argv:
            print(kind,p,q,sgn,*result,sep='\t')
        count[result[0]] += 1
    assert not extra and sum(count.values())==242 and count['outer']==2
    if '--table' not in argv:
        print(kind,'completion',sorted(count.items()),'only P7 and P8')

if '--table' in argv:
    print('scale\tfrom_P0\tfrom_P1\tsign\tresult\tanchor_or_site\tbelow')
certificate('I',rt(z*z+2)-z)
certificate('II',(1+rt(4*a-3))/(2*(a-1)))
