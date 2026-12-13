"""Additional exact diagnostics for 1941. Python 3; no floating-point trig."""
from fractions import Fraction as F
from math import isqrt
from itertools import product,combinations

def ph(u):
    # Rational point on unit circle: argument 2 atan(u).
    return ((1-u*u)/(1+u*u),2*u/(1+u*u))
def prod(x,y):
    a,b=x;c,d=y
    return (a*c-b*d,a*d+b*c)
def conj(x):
    return x[0],-x[1]
def power(x,k):
    y=F(1),F(0)
    for _ in range(k):y=prod(x,y)
    return y
def root(a):
    if a==1:return F(1),F(1)
    den=10**25
    m=isqrt(a.numerator*den*den//a.denominator)
    assert m*m<=a*den*den<(m+1)**2
    return F(m,den),F(m+1,den)
def boundary(R,c):
    a,b=root(1-R*R*(1-c*c))
    return (a-R*c,b-R*c)

def quadrant(a,v):
    c=prod(a,v)[0]
    return lambda R,r: R*R+r*r-2*R*r*c

def angles():
    tests=0
    for d in (201,500,1000,5000,100000):
        t=F(1,d)
        x=ph(t); c=x[0]
        E=1/(1+c)
        assert E*E+c*E-F(3,4)==((1-c)/(1+c))**2/4
        dirs=[ph(t*F(i,6)) for i in range(7)]
        dirs+= [prod(power(x,2),conj(v)) for v in dirs[-2::-1]]
        for k in (6,5,4,3,2):
            R=E-F(1,k*d**4)
            assert R>F(1,2) and R*R+c*R<F(3,4)
            rlo,rhi=boundary(R,c)
            M=max(R,rhi)
            assert M*c<1-M and rlo>F(1,2)
            radii=[boundary(R,max(dirs[i][0],dirs[-1-i][0])) for i in range(len(dirs))]
            assert radii[0]==radii[-1]==(1-R,1-R)
            for j in range(3,10):
                for rev in (False,True):
                    if rev:
                        z=power(x,2*(j+1)); v=(-z[0],z[1])
                    else:
                        v=power(x,2*j)
                    def length(shift,r):return quadrant(v,shift)(R,r)
                    prev=length(conj(power(x,2)),R)
                    low=length(dirs[0],1-R)
                    high=length(dirs[-1],1-R)
                    upper=length(dirs[-1],R)
                    assert prev<low<high<upper
                    prev=low-1
                    for a,(l,u) in zip(dirs,radii):
                        lo,hi=length(a,l),length(a,u)
                        assert low<=lo<=hi<=high and prev<lo
                        if a!=dirs[-1]:assert hi<high
                        if a!=dirs[0]:assert lo>low
                        prev=hi; tests+=1
    print('boundary orders and open ends:',tests)

def harmonics():
    # Difference of squared lengths for radial pairs (a,b), (c,d);
    # phase displacement eta is represented by its cosine/sine.
    root_tests=0
    m=F(1,2); rad=[m+F(i,100000) for i in range(-3,4)]
    for R in rad[4:]:
        for q,p,z in product(rad,rad,range(-3,4)):
            v=ph(F(z,1000))
            for x,y,extra in [(R,q,False),(q,q,True)]:
                C=x*x+y*y-R*R-p*p
                A=2*(R*p*v[0]-x*y)
                B=-2*R*p*v[1]
                quad=(C+A,2*B,C-A)
                assert (not any(quad))==(z==0 and (q==R==p if extra else q==p))
                for u in (F(0),F(1,7),F(9,10),F(101,5)):
                    z0=ph(u)
                    direct=quadrant(z0,(1,0))(x,y)-quadrant(z0,v)(R,p)
                    assert direct*(1+u*u)==sum(e*u**i for i,e in enumerate(quad))
                    root_tests+=1
    print('independent half-angle harmonic tests:',root_tests)

def occupancy():
    tested=0
    for k in range(4,17,2):
        for m in range(1,k+1):
            for occ in combinations(range(k),m):
                i=occ[0]; angles={min(j-i,k-j+i) for j in occ[1:]}
                assert 2*len(angles)>=m-1
                tested+=1
    print('actual nonempty circular occupancy patterns:',tested)
    n=0
    for q in range(1,2000):
        k=max(316,44*q+18)
        h=k//2
        for i,M in product((0,h-1),(0,1,k-1,k,k+1,k*q-1)):
            ntot=k+k*q-M+i
            base=(h-6)*q+h-q
            extra2=k-M-1-8*(q+1)
            assert 2*base+extra2-ntot==2*h-i-22*q-9
            assert 2*base+extra2>ntot
            n+=1
        assert k<=100000
    print('lower-bound splice checks:',n)

if __name__=='__main__':
    angles()
    harmonics()
    occupancy()
