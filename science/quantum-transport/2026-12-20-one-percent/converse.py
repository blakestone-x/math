"""A fixed steady comparator for all direct lead spectra."""
import cycle as c
from cycle import I, S, inv, mul, op, norm, num, span, up, Q, report, expneg

if not __debug__:
    raise RuntimeError('enable assertions')

h,v=num('-.78'),num('-1.33')
H,V=num('-.79712017175'),num('-1.33696742077')
factor=num('.988775')

def quartic():
    def coeff(h,v,H,V):
        assert h.l==h.h<0 and v.l==v.h<0
        assert H.l==H.h<0 and V.l==V.h<0 and h.l%2==H.l%2==0
        a=expneg(-h.l//2).inv()
        b=expneg(-v.l).inv()
        A=expneg(-H.l//2).inv()
        B=expneg(-V.l).inv()
        return [(v-h)*x for x in (-a,b-a*A,b*A-a*B,b*B-a*A*B,b*A*B)]
    p=[x-factor*y for x,y in zip(coeff(H,V,h,v),coeff(h,v,H,V))]
    assert p[4].l>0
    k=p[2]-3*p[3]*p[3]/(8*p[4])
    assert k.l>0
    s=num('.1905')
    f,d=num(0),num(0)
    for x in reversed(p):
        f,d=f*s+x,d*s+f
    floor=f-d*d/(4*k)
    report('quartic lower bound',floor,18)
    assert floor.l>0

def center(x):
    a=(x.l+x.h)//2
    return I(a,a)

def mv(A,b):
    return [sum(x*y for x,y in zip(row,b)) for row in A]

def steady():
    c.mh,c.mc=H,V
    c.ct=c.make_data()
    y=list(map(num,'-.13109 -.046658 2.48455 -.38974'.split()))
    for _ in range(6):
        f,J,*_=c.field(y)
        y=[center(x-b) for x,b in zip(y,mv(inv(J),f))]
    f,J,*_=c.field(y)
    L=inv(J)
    r=S//10**23
    box=[x.pad(r) for x in y]
    _,M,X,_=c.field(box)
    A=mul(L,M)
    assert 2*norm(mv(L,f))<r
    assert 2*op([[int(i==j)-x for j,x in enumerate(row)] for i,row in enumerate(A)])<S
    print('fixed-point correction < 5e-24 and contraction < 1/2')
    for k,x in enumerate(box):report('scaled state '+str(k+1),x,16)
    report('scaled equilibrium current',X,12)
    Y=span('2.26371','2.26373')
    gap=(V-H)*X-factor*(v-h)*Y
    report('scaled bare power margin',gap,12)
    assert gap.l>0

if __name__=='__main__':
    quartic()
    steady()
