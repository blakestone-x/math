"""Integer and rational enclosure of the 42-pole, one-ppm delay comparison."""
from fractions import Fraction as F
from math import comb,isqrt,factorial
from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-19-elliptic'))
from budget import loss,pi_bounds,exponential

if not __debug__:
    raise RuntimeError("Enable assertions")

Z=10**40
R=10**8
H=10**8


def multiply(p,a,b):
    return [a*u+b*v for u,v in zip(p+[0,0],[0,0]+p)]


def times(z,w):
    a,b=z
    c,d=w
    return a*c-b*d,a*d+b*c


def val(p,z):
    x=y=0
    for a in p[::-1]:
        x,y=times((x,y),z)
        x+=a
    return x,y


def divide(z,w):
    a,b=times(z,(w[0],-w[1]))
    q=w[0]**2+w[1]**2
    return a/q,b/q


def disk(z,P,Q,sign):
    # Expand Z^21 (P - sign*i Q)((z+R t)/Z) in t.
    powers=[(1,0)]
    for k in range(21):
        powers.append(times(powers[-1],z))
    parts=[]
    for j in range(22):
        x=y=0
        for k in range(j,22):
            r,s=times((P[k],-sign*Q[k]),powers[k-j])
            a=comb(k,j)*R**j*Z**(21-k)
            x+=r*a
            y+=s*a
        parts.append((x,y))
    assert max(map(abs,parts[1]))>sum(abs(a)+abs(b) for j,(a,b) in enumerate(parts) if j!=1)


def logd(p,z):
    derivative=[j*a for j,a in enumerate(p) if j]
    return divide(val(derivative,z),val(p,z))

def bounds():
    row=json.loads(Path(__file__).with_name('witness.json').read_text())
    a,b,c,h,centers=[row[k] for k in ('a','b','c','h','centers')]
    assert len(centers)==11 and len(a)==len(b)==9
    assert all(type(k) is int and 0<k<H for k in [*a,*b,c,h])
    P=[0,-h,0,H]
    Q=[c]
    for j,k in zip(a,b,strict=True):
        P=multiply(P,j-H,H+j)
        Q=multiply(Q,H+k,k-H)
    assert len(P)==22 and len(Q)==19
    Q+=[0]*3
    err=F(R,Z)
    integrals=[F(0),F(0)]
    delay=[F(0),F(0)]
    bottom=0
    for j,(x,y) in enumerate(centers):
        assert type(x) is int and type(y) is int
        assert (x>R if j<10 else x==0) and y-R>max(bottom,Z//1000)
        assert x*x+y*y<(2*Z-R)**2
        bottom=y+R
        sign=(-1)**j
        disk((x,y),P,Q,sign)
        z=F(x,Z),F(y,Z)
        g=tuple(i-k for i,k in zip(logd(P,z),logd(Q,z)))
        assert g[0]**2+g[1]**2>1
        for k,num in enumerate([(F(1),F(0)),times(z,z)]):
            integrals[k]+=(2 if x else 1)*divide(num,g)[1]
        # Nonnegative real argument. Full height for right-hand kernel,
        # estimate the reflected one uniformly by its value at zero.
        u,v=z
        delay[j%2]+=2/(v-err)
        if x:
            delay[j%2]+=2*(v+err)/((u-err)**2+(v-err)**2)
    assert F(39*10**6)*err<F(1,2)
    assert all(z>F('1e-20') for z in integrals)
    pl,pu=pi_bounds(Z)
    lo=[F(pl,Z)*(z-F('1e-20')) for z in integrals]
    hi=[F(pu,Z)*(z+F('1e-20')) for z in integrals]
    # Round square roots outward.
    def down(x):
        return F(isqrt((x*Z*Z).__floor__()),Z)
    l=down(3*lo[1]/hi[0])
    u=down(3*hi[1]/lo[0])+F(1,Z)
    short=1-hi[0]/(2*l)
    long=1-lo[0]/(2*u)
    print("21 disjoint upper disks, radius 1e-32")
    print("width scale",float(l),float(u))
    print("loss in ppm",float(short*10**6),float(long*10**6))
    print("normalized peak delay upper", float(u*max(delay)))
    assert F('.995884510574')<short*10**6<long*10**6<F('.995884510575')
    assert u*max(delay)<F('1640.05')


def benchmark():
    pl,pu=pi_bounds(Z)
    l=pl*isqrt(42*Z*Z)//(2*Z)
    q=F(exponential(l,Z)[1],Z)
    m=16*q/(1-q*q)**4
    K=F('.0006073')
    assert 0<m<1 and 4*m/(2-m)**2<K
    assert sum(F(8**i,factorial(i)) for i in range(50))>1/K
    eps=F('1e-6')
    assert loss(20)[0]>eps>loss(21)[1]
    A=K*(2+2*8+8**2/2)
    lower=(1-A**2/2+2*(1-eps)*Z/pu)/K
    print('optimal fixed-order profiles at one ppm, minimum normalized peak exceeds',float(lower))
    assert lower>2693
    assert F('1640.05')<F('.61')*2693


if __name__=='__main__':
    bounds()
    benchmark()
    print('PASS one ppm, minimum pole count, over 39 percent less peak delay')
