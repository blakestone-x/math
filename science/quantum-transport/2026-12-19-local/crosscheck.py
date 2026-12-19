"""Exploratory independent checks, not used by certify.py.

Needs mpmath. Direct tanh-sinh currents at rounded parameters. Compare all
second derivatives to central differences of a closed form whose negative
logits are evaluated directly by mpmath's polylogarithm.
"""
from pathlib import Path
import mpmath as m
m.mp.dps=72
y=list(map(m.mpf,Path('root.txt').read_text().splitlines()))
u=m.findroot(lambda u:m.log1p(m.exp(-u))-u/(1+m.exp(u)),1)
p0=u*m.log1p(m.exp(-u))
q0=2*p0-3*m.polylog(2,-m.exp(-u))

def parts(y):
    v,a,b,d,e,A,B,C,D,L,z,t=y
    s=[v,a,d,v]
    k=[m.mpf('.5'),b,e,1]
    p=[v*(1-2*L),A,C,0]
    q=[-L,B,D,0]
    bands=[]
    for i,j in ((0,2),(1,3),(0,3),(2,1)):
        lo,hi=sorted([(s[i]-s[j])/(k[j]-k[i]),(p[i]-p[j])/(q[j]-q[i])])
        intervals=[(z,t)] if (i,j)==(0,3) else ([(lo,hi)] if (i,j)==(2,1) else [(-m.inf,lo),(hi,z),(t,m.inf)])
        for l,h in intervals:bands.append((i,j,l,h))
    return s,k,p,q,bands

def integrate(y):
    s,k,p,q,bands=parts(y)
    v=y[0]
    J=m.matrix(4,2)
    for i,j,l,h in bands:
        for power in [0,1]:
            def integrand(x):
                sign=1 if x>=0 else -1
                a,b=sign*(s[i]+k[i]*x),sign*(s[j]+k[j]*x)
                return x**power*sign*(1/(1+m.exp(a))-1/(1+m.exp(b)))
            I=m.quad(integrand,[l,h])
            J[i,power]+=I
            J[j,power]-=I
    print('Direct quadrature P, Q',m.nstr(v*J[0,0],29),m.nstr(2*v*J[0,0]+J[0,1],29))
    print('Maximum absolute constraint residual',m.nstr(max(abs(2*v*J[0,0]+J[0,1]-q0),*map(abs,J[1:3,:])),5))

def functional(y):
    s,k,p,q,bands=parts(y)
    result=y[9]*q0
    def term(i,x):
        if x==m.inf:return 0,0
        if x==-m.inf:return s[i]/k[i],-(m.pi**2/3+s[i]**2)/(2*k[i]**2)
        w=m.exp(-s[i]-k[i]*x)
        J=-m.log1p(w)/k[i]
        R=x*J+m.polylog(2,-w)/k[i]**2
        return J-min(0,x),R-min(0,x)**2/2
    for i,j,l,h in bands:
        for n,sign in ((i,1),(j,-1)):
            r,rr=term(n,h)
            l0,ll=term(n,l)
            result+=sign*((r-l0)*(p[i]-p[j])+(rr-ll)*(q[i]-q[j]))
    return result

def hesscheck(y):
    import certify as c
    center,K=c.data()
    V,G,H=c.value(center)
    h=m.mpf('1e-15')
    diffs=[]
    for i in range(12):
        for j in range(i,12):
            mixed=0
            for a in (-h,h):
                for b in (-h,h):
                    w=list(y)
                    w[i]+=a
                    w[j]+=b
                    mixed+=m.sign(a*b)*functional(w)
            mixed/=4*h*h
            target=H[i][j].mid()
            diffs.append(abs(mixed-m.mpf(target.numerator)/target.denominator))
    print('Max absolute Hessian discrepancy over 78 entries',m.nstr(max(diffs),5))

if __name__=='__main__':
    integrate(y)
    hesscheck(y)
