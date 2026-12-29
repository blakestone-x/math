#!/usr/bin/env python3
"""Exact checks of the two polygon examples (not a substitute for the theorem)."""
from fractions import Fraction as F
def interp(x, xs, values):
    for i in range(len(xs)-1):
        if xs[i] <= x <= xs[i+1]:
            return values[i]+(values[i+1]-values[i])*(x-xs[i])/(xs[i+1]-xs[i])
    raise ValueError(x)
def area(a,b,xs,values):
    q=[a]+[x for x in xs if a<x<b]+[b]
    return sum((v-u)*(interp(u,xs,values)+interp(v,xs,values))/2 for u,v in zip(q,q[1:]))
def verify(xs,w,m,t,expected):
    a,b=xs[0],xs[-1]
    assert 0<a<2*a<b<=3*a and a<t<b/2
    mid=[x for x,y in zip(xs,w) if y==max(w)]
    assert any(b-a<=x<=2*a for x in mid)
    upper=[y+z/2 for y,z in zip(m,w)]
    lower=[y-z/2 for y,z in zip(m,w)]
    slopes=lambda v:[(b-a)/(y-x) for x,y,a,b in zip(xs,xs[1:],v,v[1:])]
    assert slopes(upper)==sorted(slopes(upper),reverse=True)
    assert slopes(lower)==sorted(slopes(lower))
    w1,w2=interp(t,xs,w),interp(2*t,xs,w)
    m1,m2=interp(t,xs,m),interp(2*t,xs,m)
    assert w1==2*w2 and w1*m1==w2*m2
    total=area(a,b,xs,w); opt=area(t,2*t,xs,w)
    assert opt==expected
    print("total, widths, means, optimum:", total,w1,w2,m1,m2,opt)
verify(list(map(F,[1,2,3])),list(map(F,[0,4,0])),[F(0),F(4,5),F(3,5)],F(7,5),F(18,5))
verify([F(1),F(6,5),F(9,5),F(12,5),F(14,5)],[F(1),F(2),F(11,5),F(1),F(0)],[F(0),F(0),F(3,20),F(0),F(0)],F(6,5),F(111,50))
print("PASS")
