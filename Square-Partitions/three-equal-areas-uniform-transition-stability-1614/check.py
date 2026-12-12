#!/usr/bin/env python3
"""One-sided rational checks for the uniform transition estimate, Python 3.9+."""
from fractions import Fraction as Q
from itertools import permutations, product
from math import isqrt

if not __debug__:
    raise RuntimeError("Run without -O.")

def sqrtlo(q):
    q=Q(q)
    assert q>=0
    m=10**32
    v=isqrt(q.numerator*m*m//q.denominator)
    assert v*v<=q*m*m<(v+1)**2
    return Q(v,m)

def sqrthi(q):
    return sqrtlo(q)+Q(1,10**32)

def atan(x,k):
    # k even terms give lower, odd give upper.
    assert 0<=x<1
    return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(k))

def enclose(name,lo,hi,digits=14):
    m=10**digits
    k=lo*m//1
    assert Q(k,m)<lo<hi<Q(k+1,m)
    def dec(v): return "%d.%0*d"%(v//m,digits,v%m)
    print(dec(k),"<",name,"<",dec(k+1))

p=16*atan(Q(1,5),28)-4*atan(Q(1,239),29)
P=16*atan(Q(1,5),29)-4*atan(Q(1,239),28)
assert Q('3.14')<p<P<Q(22,7)
Clo=p/6+sqrtlo(3)/4
Chi=P/6+sqrthi(3)/4
assert Q('.95')<Clo<Chi<Q('.96')
alo,ahi=Q('.520'),Q('.523')
assert alo<1-Chi/2<1-Clo/2<ahi

def guards():
    D=Q('.11')
    k=sqrtlo(4*p/3-sqrthi(3))
    rows=[]
    for a,d in product((alo,ahi),(Q(0),D)):
        s=sqrtlo(p*a)
        t=sqrtlo(p*(a-d))
        r=sqrtlo(p*d)/3
        b=min(1,t)
        M=2*a+Chi
        B=2*M-1-2*s
        rows.append([
            Q('.45')-B, (sqrtlo(2)-1)*s-B,
            sqrtlo(p*(a-D))+sqrtlo(p*D)+s+1-2*M, a/2-D,
            1+k*sqrtlo(a-d)+r-M,
            b+t+r-M,(1+sqrtlo(2))*t+b+2*r-2*M,Q('.87')-M+t
        ])
    margins=list(map(min,zip(*rows)))
    assert all(t>Q(l,1000) for t,l in zip(margins,(8,89,3,149,130,279,89,6)))
    print("Eight corner guards (floors in millionths):",
          *[int(10**6*x) for x in margins])

def geometry():
    b=Q('.001')
    r=Q('.032')
    t=Q('1.001')
    F=Q('2.001')
    assert b<r**2
    assert p*(alo-Q('.11'))>1
    assert (3*alo-1)*(Clo-Q(2,3))>Q('.15')
    assert sqrtlo(p)/3-Q('1.5')*sqrthi(Q('.11'))>Q('.09')
    assert Q('.87')+(2*Q('.87')-1)**2/8<Q('.94')
    assert 1-Q('.94')**2>Q('.34')**2
    assert (1-(4-p)*t**2)/(4*t)>Q('.03')
    assert 3*F<Q('2.5')**2 and 2*F<Q('2.1')**2
    assert 50*b+Q('2.5')*r<=Q('.13')
    assert 1-Q('.13')**2>Q('.99')**2
    assert ((32*b+Q('2.5')*r)/Q('.34')
            +(50*b+Q('2.5')*r)/Q('.99'))<Q('.47')
    assert 24*b<Q('.155')**2 and Q('.155')<1/(2*t)
    assert 4*r<Q('.13') and Q('.87')+2*r<Q('.95')
    assert b*r<Q('.09')**2
    assert (Q('2.1')*Q('1.13'))**2<64*(1-Q('.95')**2)
    assert 16/sqrtlo(3)<10 and 10*r<1
    assert 4/Q('.87')<5
    assert P/12-sqrtlo(3)/8<Q('.05')
    assert 8*F+2*t+1+8*Q('.05')<20
    assert 8*t*t+Q('2.1')<11 and 11*t<12
    assert 8*sqrthi(2)*t*t+Q('2.1')<14
    assert 2*(20+12+1)==66
    assert 8+10+9+1+66<100 and 14+2+66+14<100
    assert 2+100*(F+F)<405 and 405**2<10**6
    assert 4*sqrthi(4+b)+18*b*r+6*ahi*r<9
    assert (6*ahi)**2<10**6*b
    print("Orientation, uncapping, field, swept-area and strip guards: PASS")

def overlap():
    slo=sqrtlo(1-Chi**2)
    shi=sqrthi(1-Clo**2)
    Ilo=(atan(slo/Chi,36)-Chi*shi)/2
    Ihi=(atan(shi/Clo,37)-Clo*slo)/2
    assert 0<Ilo<Ihi<Q('.01') and alo>4*Ihi
    assert 0<slo<shi<Q('.5')
    assert 2*alo-Chi+sqrtlo(3)/2>alo and 1-Clo<alo
    # Every entry has form (coefficient of a, coefficient of I).
    side=[(Q(1,2),0),(Q(1,2),-1),(0,1)]
    top=[(0,0),(0,2),(1,-2)]
    table=[side,side,top]
    matches=set()
    for order in permutations(range(3)):
        terms=[row[j] for row,j in zip(table,order)]
        matches.add(tuple(map(sum,zip(*terms))))
    assert matches=={(2,-3),(Q(1,2),3),(Q(1,2),0)}
    assert all((2-x)*alo>(y+3)*Ihi for x,y in matches if x!=2)
    dlo=2-Chi+6*Ilo
    dhi=2-Clo+6*Ihi
    print("Six assignments reduce to three totals; top-to-top is maximal.")
    enclose("H0",3*(1-Chi/2),3*(1-Clo/2))
    enclose("I",Ilo,Ihi)
    enclose("D(H0)",dlo,dhi)
    enclose("3 D(H0)^2/2",Q(3,2)*dlo**2,Q(3,2)*dhi**2)

if __name__=="__main__":
    guards()
    geometry()
    overlap()
