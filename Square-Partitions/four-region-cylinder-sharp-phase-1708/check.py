#!/usr/bin/env python3
"""Exact profile and scalar checks for the four-region cylinder note."""
from pathlib import Path
from fractions import Fraction as Q

if not __debug__: raise RuntimeError("The verifier requires assertions")
m, k0, S = 12, 3, 10000
h, a, e, b = Q(1,m), Q(57,100), Q(1,1000), Q(53,100)
lo, hi = Q(333,106), Q(355,113)  # pi
r3, u3 = Q(1732,1000),Q(17321,10000)
assert r3**2<3<u3**2
# Square-root lower bounds for the packing and topology guards.
def rt(x):
    from math import isqrt
    q=10**9
    return Q(isqrt(x.numerator*q*q//x.denominator),q)
def guard(c):
    assert c>8+2*e, c
    return (c.numerator*10**6//c.denominator)
B = rt(2*lo)
gap={}
gap['satellite']=guard(B*(3*rt(a)+rt(b)+Q(1,5)))
gap['interior']=guard(2*rt(lo*b)+3*B*rt(b))
r=Q(139,50)
gap['winding']=guard(Q(4,5)*4*a+3*r*rt(a))
gap['two winding']=guard(2*4*a+2*B*rt(b))
gap['AABB']=guard(2*((2+4*a)/Q(14143,10000)+2*(1-1/Q(14142,10000))*B*rt(b)))
assert Q(14142,10000)**2<2<Q(14143,10000)**2
assert hi*2*a<4 and lo*2*3*b>(4*a)**2
pts=[(Q(u,100),Q(v,100)) for u,v in [(0,100),(60,90),(90,78),(110,47),(120,0)]]
assert all(0<=y<=1 and p*p+(y+1)**2<=4 and p*p+y*y<=Q(36,25) for p,y in pts)
I=sum((v-u)*(d+e0)/2 for (u,d),(v,e0) in zip(pts,pts[1:]))
assert I==Q(9705,10000) and 8*I>r*r and Q(64,25)*lo>r*r
print("One-wall D integral:",I)
assert 2*lo>9*16*Q(1,25)
assert r*rt(a)>Q(201,100) and r/(2*rt(b))<2
assert 4/r3-3*a<Q(6,10)
assert 0<Q(43,100)<rt(a/u3)
assert 1-rt(a/u3)<Q(43,100) and Q(6,10)/r3+Q(43,100)**2<1
print('Lower bounds for twice length, in millionths:',gap)

def verify(code, K):
    rows=Path(__file__).with_name('profiles-'+code+'.txt').read_text(encoding='ascii').splitlines()
    R=list(map(int,rows.pop(0).split()))
    assert len(R)==m+1 and min(R)>=0
    mass=Q(2*sum(R)-R[0]-R[-1],2*m*S)
    assert mass>=1
    lam={}; d={}
    for w in (0,1):
        for i in range(k0,m+1):
            u,j,lam[w,i],*d[w,i]=map(int,rows.pop(0).split())
            assert (u,j)==(w,i) and 0<=lam[w,i]<=5*S
            assert len(d[w,i])==i+1 and min(d[w,i])>=0
    assert not rows
    magn=4*(m*S)**2
    near=[]; same=[]; far=[]
    for j in range(m+1):
        def vectors(w):
            z=(m-j if w else j)
            return [(z*lam[w,i],m*d[w,i][z]) for i in range(max(z,k0),m+1)]
        left,right=vectors(0),vectors(1)
        for p,y in left+right: near.append(magn-p*p-(y+m*R[j])**2)
        for p,y in left:
            for q,z in right: far.append(magn-(p+q)**2-(y+z)**2)
            if code=='21':
                for q,z in left: same.append(magn-(p-q)**2-(y+z)**2)
    assert min(near+same+far)>=0
    print(code,'mass',mass,'external / opposite / same:',len(near),len(far),len(same))
    print('  minimum squared-budget slack',Q(min(near+same+far),(m*S)**2))
    for w in (0,1):
        def value(i):
            y=d[w,i]
            return a*lam[w,i]/S+Q(2*sum(y)-y[0]-y[-1],m*S)-K[w]
        margins=[a*lam[w,k0]/S-K[w]]
        for i in range(k0,m):
            lo,hi=d[w,i],d[w,i+1]
            margins.extend([i*value(i),(i+1)*value(i+1)])
            for j in (0,1):
                change=(2*i+j)*lo[i]-(i+1)*hi[i]-(i+1+j)*hi[i+1]
                margins.append(((2-j)*i*value(i)+(1+j)*(i+1)*value(i+1)+Q(change,m*S))/3)
        assert min(margins)>0
        print('  wall',w,'target',K[w],'minimum coefficient or short-width slack',min(margins))
    assert int(code[0])*K[0]+K[1]>=2*(int(code[0])+1)+Q(1,100)
verify('11',(Q(401,200),Q(401,200)))
verify('21',(Q(235,100),Q(133,100)))
print('All guards passed.')
