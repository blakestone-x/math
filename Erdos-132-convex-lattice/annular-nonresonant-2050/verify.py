"""Integer bounding boxes: argument opening toward one side of a pin."""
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
def globalchecks():
    for r,R in bins(1060,3250,10):
        u,v=av(R,1300)
        w=F(500,r)**2-u-v+2*u*v
        assert u+v<1 and (w<0 or w*w<4*u*v*(1-u)*(1-v))
    for r,d,j,p,q in [(1280,1500,10,'.15080','.34932'),(1410,1680,10,'.13952','.36890'),(1300,1700,9,'.14894','.39224')]:
        u,v=av(r,d)
        p,q=F(p),F(q)
        assert u>p*p and v>q*q
        assert 36*(p+p**3/6)+2*j*(q+q**3/6)>F(88,7)
    print('globalchecks PASS')
globalchecks()
from math import isqrt
def arc(r,h,d):
    y=r+h
    return [(w*w+y*y-d*d,2*w*y) for w in (r,r+867)]
def wide(r,R,h,d,D):
    y=r+h
    U=arc(R,h,d)
    L=arc(r,h,D)
    if r*r<=y*y-D*D<=(r+867)**2:
        L.append((isqrt(10**12*(y*y-D*D)),10**6*y))
    for u in U:
        for l in L:certify(u,l,8*R*(R+867)-10**6,8*R*(R+867))

def openings():
    tests=[
        (1060,1000,1500,-18,100,867),
        (1280,1500,1680,-4,100,867),
        (1410,1680,1733,0,1,867),
        (1280,1500,1932,-1,4,867),
        (1060,1300,1619,31,100,600),
    ]
    for r0,d0,d1,k,l,cap in tests:
        calls=0
        for (r,R),(h,H) in product(bins(r0,3250,10),bins(0,867,10)):
            a,b=endpoints(r,R,h,H,(1000,1000),(d0,d1),cap)
            calls+=1
            certify(a,b,k,l)
        print('openings',r0,d0,d1,cap,calls)
def high():
    calls=0
    for rmin,dmax in [(1060,1619),(1280,1932)]:
        for (r,R),(d,D),h in product(bins(rmin,3250,20),bins(1300,dmax,20),[600,867]):
            calls+=1
            wide(r,R,h,d,D)
    print('high angular width',calls)
openings()
high()
print('PASS')
