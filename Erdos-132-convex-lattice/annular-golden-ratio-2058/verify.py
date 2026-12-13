"""Exact angular tests and planar enclosures for two pentagonal starts."""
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

def packing():
    for r,R in bins(1280,3250,1):
        u,v=av(R,1618)
        assert u<F(1,20) and v<F(1,4)
        assert 2*down(u*(1-u)*(1-v))+(1-2*u)*down(v)>F(1619,2*r)
    for r,E,B in [(1510,618,694),(2670,365,448)]:
        z=F(r,1000)
        x=z/(z*z-F(16,100))
        assert 0<x<1 and sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(8))>F(E,1000)
        s=down(av(r,1618)[1])
        assert 2*(s+s**3/6+3*s**5/40)>F(B,1000)
    print('packing PASS')
    for p,k in [(1000,31),(1618,81)]:
        calls=0
        for (r,R),(h,H) in product(bins(1510,3250,5),bins(400,867,5)):
            a,b=endpoints(r,R,h,H,(p,p),(1618,1619))
            calls+=1
            certify(a,b,k,100)
        print('openings',p,calls)

packing()

# Plane coordinates in millionths; allow 100 in each coordinate of each site.
M=10**6
C=309017
S=951057
A=866025
assert (4*C-4+M)**2<5*M*M<(4*C+4+M)**2
assert (S-1)**2+(C+1)**2<M*M<(S+1)**2+(C-1)**2
assert 4*(A-1)**2<3*M*M<4*(A+1)**2

def add(a,b):
    return a[0]+b[0],a[1]+b[1]

def rotate(a,b):
    x,y=a
    u,v=b
    return (x*u-y*v)//M,(x*v+y*u)//M

def ray(t):
    x,y={72:(C,S),120:(-M//2,A)}[abs(t)]
    return x,y if t>0 else -y

P=[(0,0),(C,-S),(M+C,-S),(M+2*C,0)]
T=add(P[-1],(M,0))
# The other option for the point following W is W + a unit step at 144 degrees.
FIF=add(P[-1],rotate(ray(72),ray(72)))
def frame(t,u):
    a=ray(t)
    U=add(T,a)
    return P+[T,U,add(U,rotate(a,ray(u)))]
H=frame(72,-72)

def norm(x,y):
    return isqrt(x*x+y*y)
def radial(points,x,y,h):
    # center in an axis-aligned box [x-h,x+h] x [y-h,y+h].
    w=2*h+200
    d=[norm(x-X,y-Y) for X,Y in points]
    return max(1510000,max(d)-w-866026), min(3250000,min(d)+w+1),d[-1]-w

def regions(points,check):
    count=kept=0
    def rec(x,y,h):
        nonlocal count,kept
        count+=1
        r,R,z=radial(points,x,y,h)
        if r>R:return
        if check and check(x,y,h,r,R,z):
            kept+=1
            return
        assert h>=2 and h%2==0, (x,y,h,r,R,z)
        for i,j in product((-1,1),repeat=2):
            rec(x+i*(h//2),y+j*(h//2),h//2)
    rec(0,8192000,8192000)
    print('center',len(points),count,kept)
def local():
    regions(P+[FIF],None)
    regions(P+[T],lambda x,y,h,r,R,z:z>R+400000)
    def good(x,y,h,r,R,z):
        return R<2670000 and norm(x-809000,y-2490000)+1+2*h<125000
    for t,u in product((72,-72,120,-120),(72,-72)):
        print('turns',t,u)
        regions(frame(t,u),good if (t,u)==(72,-72) else None)
local()

origin=(809000,2490000)
assert all(norm(x-origin[0],y-origin[1])<3900000 for x,y in H)
K=2**20
internal=[]
for j,(x,y) in enumerate(H):
    for u,v in H[:j]:
        q=norm(x-u,y-v)
        internal.append((q+401,q-400))

def ruled(sgn,t,w,dx,dy,h):
    q=t*t+K*K
    a=sgn*(K*K-t*t)
    b=sgn*2*K*t
    x0,y0=origin
    err=405+2*h+(8*M*w)//K
    intervals=internal.copy()
    for j,(x,y) in enumerate(H):
        u,v=x-x0,y-y0
        px=x0+dx+(a*u-b*v)//q
        py=y0+dy+(b*u+a*v)//q
        for i,(X,Y) in enumerate(H):
            z=norm(X-px,Y-py)
            L,R=z-err,z+err
            if R<M and (L>0 or i==j==0):return 1
            if M<L and R<1618033:return 2
            if L>0:intervals.append((R,L))
    count=0
    last=0
    for R,L in sorted(intervals):
        if last<L:
            count+=1
            last=R
            if count>=16:return 3
    return 0
def paired(sgn):
    totals=[0]*4
    def rec(t,w,dx,dy,h):
        z=ruled(sgn,t,w,dx,dy,h)
        totals[z]+=1
        if z:return
        if 4*w>=h:
            assert w>1
            for a in (-1,1):rec(t+a*(w//2),w//2,dx,dy,h)
        else:
            assert h>1
            for a,b in product((-1,1),repeat=2):
                rec(t,w,dx+a*(h//2),dy+b*(h//2),h//2)
    rec(0,K,0,0,2**18)
    print('pair',sgn,totals)
for sgn in (1,-1):
    paired(sgn)
