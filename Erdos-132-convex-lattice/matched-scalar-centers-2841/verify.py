"""2841. Rational upper enclosures for both seed comparisons. Standard library only."""
from fractions import Fraction as F
from math import isqrt

N=500_000
Q=10**12
margin=F(1,10000)

def up(t):
    """Strict upper bound for the square root."""
    assert t>=0
    return F(1+isqrt(t.numerator*Q*Q//t.denominator),Q)

def frame(u,v,q,d):
    assert q*q*v>=1
    def value(a):
        z=up(a/v)
        base=d*a/v+a*up(a/(4*v)+12*a*a/u)
        if d==12:
            assert q>=z
            aux=q*z/2+up(q*q*z*z/4+a*a/v*(z/2+up(z*z/4+2*a*z)))
            val=d*a/v+q*(q/2+up(q*q/4+12*a*a/u))+max(0,a-q)*(z/2+up(z*z/4+12*a*a/u))+aux
        else:
            assert d==1
            psi=(q*q+48*N/v**2)/2
            val=base+3*a*z/2+min(q*q,a*a/u+psi/2+up(psi*psi/4+4*u*a*a/v**2))
        return min(a,up(val))
    return value

def mixed(C,X,h,tau):
    b=C-F(1,100000)
    x=X
    v,u=N*b,N*x
    alpha=F(5,2)
    B=alpha/(alpha**2-4)
    assert h*h*N>alpha**2 and alpha**2*u>64 and v>=4
    q,r,r0=h/b,h/x,alpha*up(1/u)
    assert r>=r0
    op=frame(u,v,q,12)
    phi=1-160/v
    assert 6*phi>2/b
    S6=sum((j-1)*(6-j)**2 for j in range(2,6))
    assert S6==50
    low=x*(6*phi-2/b)**2/S6
    fixed=16*alpha**2*B**2*N/v**2+16/v
    K=2048
    peak,twpeak=[F(0)],[F(0)]
    for j in range(1,K+1):
        t=F(j,K)
        val=op(t)
        peak.append(max(peak[-1],val-r*F(j-1,K)))
        twpeak.append(max(twpeak[-1],val-2*r0*F(j-1,K)))
    smallest=F(1)
    start=int(K*tau)
    for i in range(start,K//2):
        # T/v in [i/K,(i+1)/K]
        S=F(K-2*i,K)
        M=min(F(1),2*S)
        th=F(i+1,K)
        ordinary=M*(peak[K-2*i]+r*S+r0*(M-S))
        twins=2*th*(twpeak[i+1]+2*r0*th)
        cross=2*r0*(1-(S-F(2,K))**2-2*F(i,K)**2)
        gap=low-(ordinary+twins+cross+fixed)
        assert gap>margin,(C,i,float(gap))
        smallest=min(smallest,gap)
    print("mixed",C,X,h,tau,K,K//2-start,int(10**9*smallest))

# C maximal in thousandths, h and tangent R in ten-thousandths.
rows=[
    (470,378,6,800), (500,320,6,800), (520,275,6,820), (540,250,6,830),
    (550,230,6,840), (560,220,6,855), (565,211,6,855), (570,207,6,840),
    (571,203,6,830), (575,185,6,810), (579,179,6,810),
]

def single(C,h,k,R):
    alpha,T=F(9,4),245
    b2,b4=F(61,100),alpha/(alpha**2-4)
    assert b2<alpha/(alpha**2-2)<alpha/2 and b2*(alpha-b2)>1
    b=1-C-F(2,N)
    x0=1-C/2
    assert b>F(34,100) and x0>F(2,3) and 1-3*C/2>F(25,1000)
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
        rest=alpha*b2**4*up(y/N)*x/b**2+4*alpha**2*b4**2*x/(N*b**2)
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
    print("mixed: C X h tau grid boxes floor(1e9*margin)",flush=True)
    for c0,c1,h,tau in ((571,575,203,15),(575,580,199,10),(579,580,179,0),(580,585,179,0),
                        (580,600,199,10),(585,600,199,0),(600,650,199,0),(650,1000,199,0)):
        mixed(F(c0,1000),max(F(2,3),1-F(c1,2000)),F(h,10000),F(tau,100))
    print("single: C h k R leaves depth floor(1e9*margin)")
    print("single leaves",sum(single(F(c,1000),F(h,10000),k,F(r,10000))
                              for c,h,k,r in rows))
