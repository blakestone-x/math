"""Exact coefficient checks and rigorous fixed-sample variance enclosures.
No floating-point arithmetic. Python >=3.10, no dependencies."""
from fractions import Fraction as F
from itertools import accumulate

if not __debug__: raise SystemExit('Enable assertions')

class K:
    """Q(sqrt(2))."""
    def __init__(self,a=0,b=0):
        self.a,self.b=(a.a,a.b) if isinstance(a,K) else (F(a),F(b))
    def __add__(self,o):
        o=K(o)
        return K(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return K(-self.a,-self.b)
    def __sub__(self,o):return self+-K(o)
    def __rsub__(self,o):return K(o)+-self
    def __mul__(self,o):
        o=K(o)
        return K(self.a*o.a+2*self.b*o.b,self.a*o.b+self.b*o.a)
    __rmul__=__mul__
    def __truediv__(self,o):
        o=K(o)
        return self*K(o.a,-o.b)*F(1,o.a*o.a-2*o.b*o.b)
    def __rtruediv__(self,o):return K(o)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        return K(1) if not n else self*self**(n-1)
    def __eq__(self,o):
        o=K(o)
        return (self.a,self.b)==(o.a,o.b)
    def __repr__(self):
        return '(%s,%s)'%(self.a,self.b)

def coeffs():
    A=K(0,1)
    H=1/A
    def integ(*terms):
        return sum(t*H**(j+1)/(j+1) for j,t in enumerate(terms))
    # Endpoint H=H0+H1/z from integrating u'=A−1/(6z)+...
    H1=H/(6*A)
    assert H1==F(1,12)
    # Determine leading and logarithmic slopes from Poisson variance equation
    # by matching the 1 and z^-1 coefficients, without entering their values.
    M=integ(0,1)
    G=integ(1,-2*A,A*A)
    B=4*G/(1+4*M)
    C=4*(integ(0,F(-2,3),B+5*A/3,-A*A)-H1*B*H)/(1+4*M)
    assert B==A/3 and C==F(1,36)
    # Vary F_n'(r) by e/sqrt(n). H is then perturbed by H_e e/n;
    # record both coefficients of ze/n^2.
    He=-H/A
    endpoint=-2*B*H*He
    gain=-4*integ(0,1,-A)
    assert endpoint==-gain==F(1,3)
    # Drift of the r²/2 subtraction and correction to variance.
    p0,p1=2*H,2*H1-H*H
    a0,a1=A/2,F(-1,12)
    assert p0*p0/4==a0*a0
    drift=p0*p1/2-2*a0*a1+B/8
    assert drift==-A/24
    print("Poisson slopes, as (rational,sqrt2):",B,C)
    print("control response, endpoint and gain:",endpoint,gain)
    print("coefficient of sqrt(x/n) log(nx):",drift/2)
    # Check the radial second-derivative kernel's exact mass and moment
    # for rational sample parameters, by Simpson integration (degree <=2).
    total=0
    for i in range(1,22):
        for j in range(1,i+1):
            for k in range(1,18):
                r,h,q=F(i,21),F(j,21),F(k,9)
                def density(t):return 2*((r-h)*q-h+t)
                mass=1-(2*r*h-h*h)+h*(density(0)+4*density(h/2)+density(h))/6
                first=h*(4*(h/2)*density(h/2)+h*density(h))/6
                assert mass==1-2*h*h+2*(r-h)*h*(q-1)
                assert first==(r-h)*q*h*h-h**3/3
                total+=1
    print("radial kernel identities:",total)

def pref(v):
    return list(accumulate(v,initial=0))

def grid(N,L,direct=False):
    S=1<<48
    # lo,hi bound mean on mesh *endpoints*; b,c bound variance on cells.
    lo=[0]*(L+1);hi=[0]*(L+1);b=[0]*L;c=[0]*L
    wanted={1,2,3,4,8,16,32,64}
    for n in range(1,N+1):
        a=[0]*(L+1);d=[0]*(L+1);f=[0]*L;g=[0]*L
        X,Y=pref(lo),pref(hi)
        X2,Y2=pref(z*z for z in lo),pref(z*z for z in hi)
        U,W=pref(b),pref(c)
        l,h=0,1
        for i in range(L):
            # endpoint i+1: the first gain uses left endpoints, the second right
            while l<i+1 and lo[l]<=lo[i+1]-S:l+=1
            while h<i+2 and hi[h]<=hi[i+1]-S:h+=1
            A=X[i+1]-X[l]+(i+1-l)*(S-lo[i+1])
            D=Y[i+2]-Y[h]+(i+2-h)*(S-hi[i+1])
            a[i+1]=lo[i+1]+A//L
            d[i+1]=hi[i+1]+(D+L-1)//L
            assert a[i]<=a[i+1]<=d[i+1] and d[i]<=d[i+1]
        l,h=0,0
        for i in range(L):
            # For x in cell i, cells [l,i) are surely accepted,
            # cells [h,i] include all possible remaining states after acceptance.
            z,w=S-hi[i+1],S-lo[i]
            while l<i and lo[l]+z<=0:l+=1
            while h<=i and hi[h+1]+w<=0:h+=1
            assert h<=l<=i
            R=i-l; T=i+1-h
            A=X[i]-X[l]; D=Y[i+2]-Y[h+1]
            lower=A+R*z; upper=D+T*w
            lower2=X2[i]-X2[l]+2*z*A+R*z*z
            upper2=Y2[i+2]-Y2[h+1]+2*w*D+T*w*w
            lowcont=(L-T)*b[i]+U[i]-U[l]
            uppcont=(L-R)*c[i]+W[i+1]-W[h]
            if direct:
                xx=[max(0,lo[j]+z) for j in range(i)]
                yy=[max(0,hi[j+1]+w) for j in range(i+1)]
                assert (sum(xx),sum(yy))==(lower,upper)
                assert (sum(t*t for t in xx),sum(t*t for t in yy))==(lower2,upper2)
                assert sum(t>0 for t in xx)==R and sum(t>0 for t in yy)==T
                assert lowcont==(L-T)*b[i]+sum(b[j] for j,t in enumerate(xx) if t)
                assert uppcont==(L-R)*c[i]+sum(c[j] for j,t in enumerate(yy) if t)
            scale=S*L*L
            f[i]=max(0,((lowcont*S+lower2)*L-upper*upper)//scale)
            g[i]=((uppcont*S+upper2)*L-lower*lower+scale-1)//scale
            assert f[i]<=g[i]
            if n==1:
                assert f[i]*L*L<=S*i*(L-i)<=g[i]*L*L
                assert f[i]*L*L<=S*(i+1)*(L-i-1)<=g[i]*L*L
        lo,hi,b,c=a,d,f,g
        if n==2:assert b[-1]<=S//4<=c[-1]
        if n in wanted and not direct:
            print(n,10**6*b[-1]//S,-((-10**6*c[-1])//S))
    if direct:print("direct cell sums:",N*L)

if __name__=='__main__':
    coeffs()
    grid(50,48,True)
    print("n, lower and upper variance endpoints at x=1 (scale 10^6)")
    grid(64,16384)
    print("PASS")

