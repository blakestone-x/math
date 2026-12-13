"""Exact angular tests and planar enclosures for the triangle-spoke resonance."""
from math import isqrt
from fractions import Fraction as F
from itertools import product

# Units .001 throughout. The containing band is enlarged to width .867.
def endpoints(rlo,rhi,hlo,hhi,p,q,cap=867):
    x=rhi+hlo
    u=p[0]
    upper=((rhi+cap)**2-x*x-u*u,2*x*u)
    lowers=[]
    for h in (hlo,hhi):
        x=rlo+h
        for v in q:
            lowers.append((rlo*rlo-x*x-v*v,2*x*v))
    lower=lowers[0]
    for a,b in lowers[1:]:
        if a*lower[1]<b*lower[0]:lower=(a,b)
    return upper,lower

def certify(z,w,k,l):
    a,b=z
    c,d=w
    assert abs(a)<b and abs(c)<d
    if a*d<=b*c:return # no strictly ordered rays here
    delta=k*b*d-l*a*c
    assert delta<0 or (b*b-a*a)*(d*d-c*c)*l*l > delta*delta

def bins(a,b,w):
    return [(p,min(p+w,b)) for p in range(a,b,w)]

def av(r,d):
    r,d=F(r,1000),F(d,1000)
    R=r+F('.867')
    return 1/(16*r*R),min((d/(2*R))**2,(d*d-F(3,4))/(4*r*R))

def down(q):
    return F(isqrt((10**18*q.numerator)//q.denominator),10**9)


def tanhi(t):
    s=F(t,1000)
    return (s-s**3/6+s**5/120)/(1-s*s/2+s**4/24-s**6/720)

def low_arc(x):
    t=down(x)
    return 2*(t+t**3/6+3*t**5/40+5*t**7/112)

def first():
    u,v=av(1600,1931)
    assert 18*low_arc(u)+10*low_arc(v)>F(88,7)
    for r,R in bins(1600,3250,1):
        u,v=av(R,1931)
        assert u<F(1,20) and v<F(1,4)
        assert 2*down(u*(1-u)*(1-v))+(1-2*u)*down(v)>F(1932,2*r)
    calls=0
    for (r,R),(h,H) in product(bins(1600,3250,10),bins(600,867,10)):
        a,b=endpoints(r,R,h,H,(1000,1000),(1931,1932))
        calls+=1
        certify(a,b,1,2)
    print('packing, three-gap, high openings:',calls)
first()

def ordinary(T,A):
    m={1960:1600,2011:1960,2117:2011}[T]
    T+=867
    tan=tanhi(A)
    for x,X in bins(m,T,1):
        b=F(T*T-x*x-1931**2,2*1931*x)
        assert -1<b<F(9,10)
        # upper bound cos(theta-15 deg); sqrt bound rounded UP
        c=b*F(966 if b>=0 else 9659,1000 if b>=0 else 10000)
        c+=(down(1-b*b)+F(1,10**9))*F(25882,100000)
        c=min(c,F(T*T-x*x-10**6,2*x*1000))
        assert -1<c<1
        assert 1-c*c > (tan*(F(X,1000)+c))**2, (T,A,x,c)
    return T-m

rows=[(1960,355,468,489,695,210),(2011,348,459,477,683,207),(2117,336,442,455,658,199)]
for T,A,B,E,D,a in rows:
    x=F(T,1000)
    assert x>tanhi(E)*(x*x-F(16,100))
    u,v=av(T,1931)
    assert low_arc(u)>F(a,1000) and low_arc(v)>F(D,1000)
    for l,h,p in [(-280,250,T),(250,280,T-10)]:
        for y,w in product([F(151,100),F(p,1000)],[F(l,1000),F(h,1000)]):
            cross=F('.866025')*y+F(1,4)+w/2
            dot=y*y-y/2+(F(1,2)+w)*(F('1.366026')+w)
            assert cross>tanhi(B)*dot
    assert D>=A+2*(A-a)
    assert D>=B+(A-a)
    print('radius cap, ordinary angular boxes:',T,ordinary(T,A))

# Exact planar witnesses in millionths, each coordinate error at most 10.
M=10**6; c=866025
assert 4*c*c<3*M*M<4*(c+1)*(c+1)
L=(-500000-c,500000)
X=(-500000,0)
Y=(0,-c)
Z=(500000,0)
T=(500000+c,500000)
U=(1500000+c,500000)
V=(M+c,500000+c)
G=(M+c,1500000+c)
H=(1500000+c,1500000+2*c)
I=(500000+c,1500000+2*c)

def cap(pts,k):
    calls=0
    def box(x,y,h):
        nonlocal calls
        calls+=1
        vals=[isqrt((x-p)**2+(y-q)**2) for p,q in pts]
        err=2*h+20
        lo=max(vals)-err-866026
        hi=min(vals)+err+1
        if hi<lo or hi<=k:return
        assert h>1 and h%2==0,(x,y,h,lo,hi)
        for i,j in product([-1,1],repeat=2):
            box(x+i*(h//2),y+j*(h//2),h//2)
    box(0,2**21,2**21)
    print('center boxes, cap:',calls,k)
cap([L,X,Y,Z,T,U,V],2011000)
cap([X,Y,Z,T,U,V,G,H,I],1960000)

def center():
    assert 2117**2+790**2<2260**2
    assert 1617**2+1657**2<2330**2
    # Strict rational angle comparisons via alternating Taylor bounds for cosine.
    def coslo(z):return 1-z*z/2+z**4/24-z**6/720
    def coshi(z):return coslo(z)+z**8/40320
    def cosine(x,y,l):return F(x*x+y*y-l*l,2*x*y)
    assert cosine(1931,1931,2330)>coshi(F(1297,1000))
    assert cosine(1931,2400,2330)>coshi(F(1120,1000))
    for hi,k in [(2400,848),(2984,685)]:
        for x,y in product([1931,2260],[1931,hi]):
            assert cosine(x,y,1931)<coslo(F(k,1000))
    print('center pair constraints PASS')
center()
