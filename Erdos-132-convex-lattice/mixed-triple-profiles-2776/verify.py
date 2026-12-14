"""2776. Rational upper enclosures for both seed comparisons. Standard library only."""
from fractions import Fraction as F
from math import isqrt

N=1_500_000
Q=10**12
margin=F(1,10000)

def up(t):
    """Strict upper bound for the square root."""
    assert t>=0
    return F(1+isqrt(t.numerator*Q*Q//t.denominator),Q)

def frame(u,v,q,d):
    vr=up(1/v)
    cr=up(2/u)
    def value(t):
        p=t*up(t)*vr
        A=p+t*t*cr
        r=min(q,up(A),up(q*q/4+2*A)-q/2)
        return min(t,up(d*t/v+3*p+up(t**3/v+8*t**4/u)+q*(q+r)))
    return value

def mixed():
    # One common worst-case box, retaining all supported sites as pins.
    b=F(62499,100000)
    x=F(2,3)
    h=F(1,80)
    v,u=N*b,N*x
    assert h*h*N>16 and 16*u>64 and v>=4
    q,r=h/b,h/x
    op=frame(u,v,q,12)
    phi=1-160/v
    assert 5*phi>2/b
    S=sum((j-1)*(5-j)**2 for j in range(2,5))
    low=x*(5*phi-2/b)**2/S
    alpha=F(4)
    B=alpha/(alpha**2-4)
    non=16*alpha**2*B**2*N/v**2
    M=4096
    # Prefix bounds for max_{0<=t<=j/M}(f(t)-l*r*t), l=1,2.
    peak=[[F(0)],[F(0)]]
    for j in range(1,M+1):
        t=F(j,M)
        val=op(t)
        for l,L in enumerate(peak,1):
            L.append(max(L[-1],val-l*r*F(j-1,M)))
    def bound(s,p,l=1):
        assert 0<=p<=s<=M
        return F(s,M)*(peak[l-1][p]+l*r*F(s,M))
    smallest=F(1)
    for i in range(M//2):
        # T/v in [i/M,(i+1)/M]
        a=M-2*i
        m=min(M,2*a)
        ordinary=min(bound(m,min(m,M-i)),2*bound(a,a))
        twins=2*bound(i+1,i+1,2)
        cross=2*r*(1-F(a-2,M)**2-2*F(i,M)**2)
        gap=low-(ordinary+twins+cross+non)
        assert gap>F(1,1000),(i,gap)
        smallest=min(smallest,gap)
    print("mixed",M,M//2,int(10**9*smallest))

# C maximal in thousandths, h and tangent R in ten-thousandths.
rows=[
    (540,275,6,660), (550,250,6,660), (560,215,6,670),
    (570,200,6,670), (580,190,6,680), (590,181,6,670),
    (600,173,7,656), (606,162,7,635), (610,157,7,635), (615,142,7,578),
    (625,125,7,547),
]

def single(C,h,k,R):
    alpha,T=F(12,5),450
    b2,b4=(alpha/(alpha**2-p) for p in (2,4))
    b=1-C-F(2,N)
    x0=1-C/2
    assert 2*b>b2**2 and b>F(34,100) and x0>F(2,3)
    v=N*b
    assert alpha**2*N*x0>64 and R>0
    q=h/b
    S=sum(j*j for j in range(1,k))
    leaves=depth=0
    smallest=F(1)
    for i in range(64):
        x,y=x0+(1-x0)*i/64,x0+(1-x0)*(i+1)/64
        u=N*x
        phi=1-76/v-2*h*(3-2/y)/b
        assert k*phi>1/b
        low=(k*phi-1/b)**2/S
        c=x/b*(F(1,T)+1/v)
        beta=(1+T/v)/b*(alpha*up(x/N)+F(4*T,3*N))
        rest=alpha*b2**2*up(x/N)*(2/b+b2**2*x/b**2)+4*alpha**2*b4**2*x/(N*b**2)
        op=frame(u,v,q,1)
        stack=[(F(0),F(1),0)]
        while stack:
            l,r,j=stack.pop()
            upper=(c+rest+R/2+(c*c+beta*(1-l))/(2*R)+(1-l)*h/x+op(r))/x
            gap=low-upper
            if gap>margin:
                leaves+=1
                depth=max(depth,j)
                smallest=min(smallest,gap)
            else:
                assert j<20,(C,h,x,l,r,gap)
                m=(l+r)/2
                stack.extend(((l,m,j+1),(m,r,j+1)))
    print("single",C,h,k,R,leaves,depth,int(10**9*smallest))
    return leaves

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    print("mixed: grid boxes floor(1e9*margin)")
    mixed()
    print("single: C h k R leaves depth floor(1e9*margin)")
    print("single leaves",sum(single(F(c,1000),F(h,10000),k,F(r,10000))
                              for c,h,k,r in rows))
