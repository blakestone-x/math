#!/usr/bin/env python3
"""Exact profile and scalar checks for the six-region cylinder theorem."""
from pathlib import Path
from fractions import Fraction as Q

if not __debug__: raise RuntimeError("The verifier requires assertions")
k0,S=3,10000
a,b,e=Q(574,1000),Q(479,1000),Q(1,1000)
lo,hi=Q(333,106),Q(355,113)  # pi
r3,u3=Q(173205,100000),Q(173206,100000)
assert r3**2<3<u3**2
def rt(x):
    from math import isqrt
    q=10**9
    return Q(isqrt(x.numerator*q*q//x.denominator),q)
def guard(c):
    assert c>12+2*e, c
    return c.numerator*10**6//c.denominator
B=rt(2*lo)
gap={}
gap['satellite']=guard(B*(5*rt(a)+rt(b)+rt(a-b)))
gap['interior']=guard(2*rt(lo*a)+5*B*rt(a))
r=Q(139,50)
gap['winding']=guard(Q(4,5)*6*a+5*r*rt(a))
gap['two winding']=guard(2*6*a+4*B*rt(b))
assert hi*2*a<4 and lo*2*5*b>(6*a)**2
assert hi<9*b and 2*b>hi/4
pts=[(Q(u,100),Q(v,100)) for u,v in [(0,100),(60,90),(90,78),(110,47),(120,0)]]
assert all(0<=y<=1 and p*p+(y+1)**2<=4 and p*p+y*y<=Q(36,25) for p,y in pts)
I=sum((v-u)*(d+e0)/2 for (u,d),(v,e0) in zip(pts,pts[1:]))
assert I==Q(9705,10000) and 8*I>r*r and Q(64,25)*lo>r*r
print("One-wall D integral:",I)
assert 2*lo>25*Q(162,100)**2*(a-b)
assert r*rt(a)>Q(201,100) and r/(2*rt(b))<Q(21,10)
assert a*a*2*lo>(a-b)*4**2
assert 4+5*B*rt(a)>12+2*e
assert b>Q(19,100)*(12+2*e-5*B*rt(a))
assert Q(13,19)<Q(69,100) and Q(1,2)*u3+Q(69,100)<Q(162,100)
gap['cap']=guard(2*(Q(1,2)+r3*2*a+2*Q(127,100)+1))
print('Lower bounds for twice length, in millionths:',gap)
# Hales's area guard at N>=4 and the separate N=4 strict estimate.
assert b*r3>Q(82,100)>2*hi*u3/(3*16)
s0,s1=Q(1861,1000),Q(1862,1000)
assert s0**4<12<s1**4
t,u=Q(-4,10),Q(21,100)
assert hi/Q(82,100)<(2*s0)**2 and 4/(Q(82,100)-u)<(2*s0)**2
tests=[(u,2*rt(lo))]
for T in (-2,t): tests.append((T,2*rt(lo*(1-2*T))))
for T in (t,u):
    tests.extend([(T,2*rt(lo*(2-2*T))),(T,4*rt(1-T))])
margins=[v-s1*(2-T)-Q(201,1000) for T,v in tests]
assert min(margins)>0
print('Quadrilateral improvement guard, surplus:',min(margins))
gap6=6*a*r3-(u3-Q(162,100))*(a-b)+Q(1,20)*rt(2/u3)
assert gap6>Q(6008,1000)
print('Nonalternating length exceeds:',gap6)
# Contraction and area box.
assert 6/r3-5*a<Q(60,100)
assert a/u3>Q(57,100)**2 and Q(60,100)/r3+Q(43,100)**2<1

def verify(code,K,counts):
    m=14 if code=="mix" else 12
    assert Q(2,m)<Q(19,100)<Q(k0,m)
    rows=Path(__file__).with_name('profiles-'+code+'.txt').read_text(encoding='ascii').splitlines()
    R=list(map(int,rows.pop(0).split()))
    assert len(R)==m+1 and min(R)>=0
    mass=Q(2*sum(R)-R[0]-R[-1],2*m*S)
    assert (mass>=1 if code not in ('32','triple') else mass==0)
    lam={}; d={}
    for w in range(len(K)):
        for i in range(k0,m+1):
            u,j,lam[w,i],*d[w,i]=map(int,rows.pop(0).split())
            assert (u,j)==(w,i) and 0<=lam[w,i]<=Q(9,2)*S
            assert len(d[w,i])==i+1 and min(d[w,i])>=0
    assert not rows
    magn=4*(m*S)**2
    near=[]; same=[]; far=[]
    for j in range(m+1):
        def vectors(w):
            z=(m-j if w else j)
            return [(z*lam[w,i],m*d[w,i][z]) for i in range(max(z,k0),m+1)]
        left,right=vectors(0),vectors(1)
        extra=vectors(2) if code in ('star','triple') else []
        for p,y in left+right+extra: near.append(magn-p*p-(y+m*R[j])**2)
        for p,y in left:
            for q,z in right: far.append(magn-(p+q)**2-(y+z)**2)
            if code!='11':
                for q,z in left: same.append(magn-(p-q)**2-(y+z)**2)
        for p,y in right:
            for q,z in extra: same.append(magn-(p-q)**2-(y+z)**2)
            if code in ('32','mix','triple'):
                for q,z in right: same.append(magn-(p-q)**2-(y+z)**2)
    assert min(near+same+far)>=0
    print(code,'mass',mass,'external / opposite / same:',len(near),len(far),len(same))
    print('  minimum squared-budget slack',Q(min(near+same+far),(m*S)**2))
    for w in range(len(K)):
        margins=[]
        for v in (a,b):
            def value(i):
                y=d[w,i]
                return v*lam[w,i]/S+Q(16,5)*(a-v)+Q(2*sum(y)-y[0]-y[-1],m*S)-K[w]
            y=d[w,k0]
            margins.append(v*lam[w,k0]/S+Q(y[0]+2*y[1]+y[2],m*S)-K[w]+Q(16,5)*(a-v))
            for i in range(k0,m):
                lo,hi=d[w,i],d[w,i+1]
                margins.extend([i*value(i),(i+1)*value(i+1)])
                for j in (0,1):
                    change=(2*i+j)*lo[i]-(i+1)*hi[i]-(i+1+j)*hi[i+1]
                    margins.append(((2-j)*i*value(i)+(1+j)*(i+1)*value(i+1)+Q(change,m*S))/3)
        assert min(margins)>0
        print('  wall',w,'target',K[w],'minimum coefficient or short-width slack',min(margins))
    for weights in counts:
        assert len(weights)==len(K)
        assert sum(a*b for a,b in zip(weights,K))>=2*sum(weights)+Q(1,100)
verify('11',(Q(401,200),Q(401,200)),[(1,1)])
verify('21',(Q(235,100),Q(133,100)),[(2,1),(3,1),(4,1)])
verify('32',(Q(239,100),Q(143,100)),[(4,2)])
verify('star',(Q(235,100),Q(133,100),Q(23,10)),[(2,1,1)])
verify('mix',(Q(225,100),Q(164,100)),[(3,2)])
verify('triple',(Q(237,100),Q(144,100),Q(255,100)),[(3,2,1)])
print('All profile and scalar guards passed.')
