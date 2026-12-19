"""High-precision diagnostics for the two-probe finite-channel penalty.

Run with Python 3.10+, mpmath. These are asymptotic design checks, not proofs.
The exponentiated channel counts are formal, and no scattering matrix of that
size is stored. The outputs use degeneracy of identical parallel swaps.
"""
import mpmath as m
m.mp.dps=58
Q=m.mpf
H,C=Q(2),Q(1)
Delta=H-C
eta=Delta/H
d=m.pi**2/3
nodes,weights=m.gauss_quadrature(12,'legendre')
nodes=[z for z in nodes]; weights=[z for z in weights]
def moments(func,left,right):
    mid=(left+right)/2
    h=(right-left)/2
    xs=[mid+h*x for x in nodes]
    ys=[h*w*func(x) for w,x in zip(weights,xs)]
    return sum(ys),sum(x*y for x,y in zip(xs,ys))

def params(u):
    k=(1-2*u/d)**(-Q('.5'))-1
    return k,k+k*(1+k)*(2+k)/2

def signature(temp,u,n,filtered):
    # x_probe = (1+k)x_lead + b. Restore both moments after a contact hole.
    K,t=params(u)
    lo,hi=sorted([-(1+K)*n/K,-(1+t)*n/(t-K)])
    z,energy=n,u
    for j in range(30):
        k=params(energy+z*z/2)[0]
        b=(1+k)*z
        if not filtered:break
        def occ(x):
            return m.exp(x)*m.expm1(k*x+b)/((1+m.exp(x))*(1+m.exp((1+k)*x+b)))
        I,W=moments(occ,lo,hi)
        err=max(abs(z-(n+I)),abs(energy-(u+W)))
        if err<Q('1e-47'):break
        z,energy=n+I,u+W
    else: raise ValueError('contact iteration')
    return temp/(1+k),b,temp*(k*u+b*n)

def data(s,mode):
    def engine(p):
        return (s*p,s*p/(eta*(1-s))) if mode=='eff' else (s*p,s)
    def heats(p):
        P,Y=engine(p)
        return Y/H**2,(P-Y)/C**2
    def reserve(p):
        P,Y=engine(p)
        a,b=heats(p)
        return ((eta*Y-P)/C-H*a*params(a)[0]-C*b*params(b)[0])/s**2
    guess=d*H*Delta**2/(H+C) if mode=='eff' else eta
    p0=m.findroot(reserve,guess)
    a=-m.diff(reserve,p0)*(1 if mode=='eff' else s)
    u=heats(p0)
    f=[(temp,*params(z)) for temp,z in zip((H,C),u)]
    A,B=[temp/(1+k) for temp,k,t in f]
    kap=Delta/(A-B)
    R=p0*kap/Delta
    Bstar=sum((2+k+t)/(2*temp) for temp,k,t in f)
    Hstar=sum(k*(t-k)/(24*(2+k)**3*temp**2) for temp,k,t in f)
    G=Bstar*R**2/a
    D=Q(2)/3*m.sqrt(2*(1/B-1/A))*R**Q('1.5')
    opt=2*m.log(4*a*G/D)
    clip=s*Hstar*R**3/a
    return p0,kap,G,opt,clip,engine,heats

def check(s,mode,logproduct):
    p0,kap,G,opt,clip,engine,heats=data(s,mode)
    N=m.floor(m.exp(logproduct)/s)
    Lam=m.log(N*s)
    Y=Lam-3*m.log(Lam)
    v=(Y+opt)/kap
    V=v*Delta
    def residual(loss,filtered):
        p=p0-(1 if mode=='eff' else s)*loss
        P,Qhot=engine(p)
        u=heats(p)
        I=P/V
        TA,bA,SA=signature(H,u[0],I/H,filtered)
        TB,bB,SB=signature(C,u[1],-I/C,filtered)
        X=(V+TA*bA-TB*bB)/(TA-TB)
        c=1/TB-1/TA
        available=(eta*Qhot-P)/C-SA-SB
        # Check the exact affine-gap identity independently in physical energy.
        E0=TA*(X-bA)
        assert abs(available-c*(Qhot-E0*I))<Q('1e-41')
        # Factor out exp(-X), retaining dynamic range at very large bias.
        scale=(N-1)*m.exp(-X)/c
        def occ(z):
            y=z/(TA*c)
            return m.exp(-y)*(-m.expm1(-z))/((1+m.exp(-X-y))*(1+m.exp(-X-y-z)))
        end=m.sqrt(2*I/scale)
        for j in range(12):
            J,S=moments(occ,Q(0),end)
            dev=J-I/scale
            if abs(dev)<Q('1e-47')*J:break
            end-=dev/occ(end)
        else: raise ValueError('internal endpoint')
        return (available-scale*S)/s**2
    target=4*G-2*G*opt-clip
    seed=G/Y**2+target/Lam**3
    def measured(filtered):
        fun=lambda loss:residual(loss,filtered)
        loss=m.findroot(fun,(seed,G/Y**2),tol=Q('1e-42'))
        assert abs(fun(loss))<Q('1e-40')
        return (loss-G/Y**2)*Lam**3
    observed=measured(True)
    no_hole=measured(False)
    return target,observed,clip,no_hole-observed

if __name__=='__main__':
    print('T_H=2 T_C=1, 58 decimal digits, 12 Gauss points on each narrow interval.')
    print('Loss coefficient after removing the term Gamma/Y^2 and multiplying by Lambda^3.')
    print('The last column compares the measured gain from contact holes with its prediction.')
    for text,mode in (('.02','eff'),('.001','eff'),('.04','heat')):
        s=Q(text)
        p0,kap,G,opt,clip,_,_=data(s,mode)
        print('case',mode,text,'reference/s',m.nstr(p0,11),'Gamma',m.nstr(G,10),
              'w*',m.nstr(opt,10),'hole gain',m.nstr(clip,8))
        print(' log(N*s)    predicted    measured    ratio    hole/limit')
        for logprod in (100,1000,10000,100000):
            a,b,c,e=check(s,mode,logprod)
            print(f'{logprod:9d} {float(a):12.6f} {float(b):11.6f} {float(b/a):9.6f} {float(e/c):12.7f}')
