"""Independent angle certificate for the strict hexagonal-patch comparison.
Rational tangent half-angles and literal lattice contacts. Python 3.9+.
Floating point proposes witnesses only; all acceptance tests are rational."""
from math import tan, sin, cos, pi, isqrt
from fractions import Fraction as F
if not __debug__:
    raise RuntimeError("enable assertions")

def arctan(t):
    assert abs(t)<=F(1,2)
    p=sum((-1)**i*t**(2*i+1)/(2*i+1) for i in range(24))
    e=abs(t)**49/49
    return p-e,p+e

l,u=arctan(F(1,2))
j,k=arctan(F(1,3))
a,b=4*(l+j),4*(u+k)
p,q=F(3141592653589,10**12),F(3141592653590,10**12)
assert p<a<b<q
r,v=F(1732050807568,10**12),F(1732050807569,10**12)
assert r*r<3<v*v
A=p/3+r/2
C=q/3+v/2
M=10**12
L=F(isqrt(int(M*M*2*A/(3*v))),M)
U=F(isqrt(int(M*M*2*C/(3*r)))+1,M)
assert L*L<=2*A/(3*v)<2*C/(3*r)<U*U

def angle(t):
    assert t>0
    if t>2:
        a,b=arctan(1/t)
        return p-2*b,q-2*a
    if t>F(1,2):
        a,b=arctan((t-1)/(t+1))
        return p/2+2*a,q/2+2*b
    a,b=arctan(t)
    return 2*a,2*b

def patch(n):
    if n<=13:
        rows=((2,3,2),(2,3,3),(2,2,3,2),(2,3,3,2),(3,3,3,2),
              (3,4,3,2),(3,3,4,3))[n-7]
    else:
        width=isqrt(n-1)+1
        rows=[min(width,n-i) for i in range(0,n,width)]
    tiles=set()
    off=0
    for i,w in enumerate(rows):
        if i:
            off+=1 if w<=rows[i-1] else -1
        tiles.update((off+2*j,i) for j in range(w))
    assert len(tiles)==n
    contacts=sum((x+dx,y+dy) in tiles for x,y in tiles for dx,dy in ((2,0),(1,1),(-1,1)))
    return 6*n-contacts,rows[0]-1

def witness(w,area,budget):
    # Use midpoint in angle between the two feasibility limits.
    def cut(fn):
        l,u=0.,pi
        for i in range(50):
            m=(l+u)/2
            if fn(m):
                l=m
            else:
                u=m
        return l
    low=cut(lambda x:w*w*(x-sin(x)*cos(x))/(4*sin(x)**2)<area)
    high=cut(lambda x:w*x/sin(x)<budget)
    return F(round(10**8*tan((low+high)/4)),10**8)

certs=[]
for n in range(7,256):
    sides,top=patch(n)
    cap=F(n*n,4)/p+11*q/12-n*A/2
    avail=2*n*A-F(1,100)-sides*U
    assert cap>0 and avail>0
    if n==7:
        assert 4*q*cap<avail**2
        continue
    if n==8:
        wl,wu,valley=L,U,F(0)
    else:
        wl,wu,valley=L*r*top,U*v*top,A*top/6
    tangent=witness(float(wu),float(cap-valley),float(avail))
    beta0,beta1=angle(tangent)
    assert 0<beta0<=beta1<p
    sn=2*tangent/(1+tangent*tangent)
    cn=(1-tangent*tangent)/(1+tangent*tangent)
    assert sn>0 and sn*sn+cn*cn==1
    surplus=avail-wu*beta1/sn
    area=valley+wl*wl*(beta0-sn*cn)/(4*sn*sn)-cap
    assert surplus>0 and area>0
    certs.append((n,surplus,area,cn<0))

assert 2*A-3*U-1-U*(F(4,16)+F(4,256)) > F(24,1000)
print("patches 7..255, detached tail >=256: PASS")
print("cap witnesses",len(certs),"major",sum(c[-1] for c in certs))
for d in (1,2):
    row=min(certs,key=lambda t:t[d])
    print(("length" if d==1 else "area"),"slack in millionths >=",
          int(row[d]*10**6),"at",row[0])
