"""Build an integer Fourier guide for the separate validator."""
from guide import *
import mpmath as mp
mp.mp.dps=65
m=mp.mpf
Ag=list(map(lambda x:m(str(x)),A[:,0]))
Bg=list(map(lambda x:m(str(x)),B[:,0]))
mhg=m('-.78')
mcg=m('-1.33')
c0=mp.pi**2/3

def occupation(r):return 1/(1+mp.exp(r))

def setup():
    gauss,weights=mp.gauss_quadrature(24,'legendre')
    exact=[]
    x,p,a,y,w1,w2,wa,wx,wy=map(m,'11.5790355 4.94734489 5.6047358 11.6537908 7.84798e-08 3.96341e-11 2.07391e-10 1.13318e-06 .000760571'.split())
    gates=[(x,w1,0,1),(p,w2,0,1),(a,wa,0,3),(y,wy,1,3)]
    for s in (-1,1):gates.append((x+s*(2*w1+wx)/4,wx/2,1,2))
    for e,w,i,j in gates:
        for X,d in zip(gauss,weights):
            E=e+w*X/2
            other=None if j==1 else occupation((E-mhg)/2 if j==2 else E-mcg)
            exact.append((E,d*w*10**9/2,i,j,other))
    return exact

def moment(Y,data):
    ma,ta,mb,tb=[u+v*y for u,v,y in zip(Ag,Bg,Y)]
    mu=[ma,mb]; T=[ta,tb]
    I=[m(0),m(0)];W=[m(0),m(0)]
    for e,d,i,j,h in data:
        a=occupation((e-mu[i])/T[i])
        b=occupation((e-mu[1])/T[1]) if j==1 else h
        w=(b-a)*d
        I[i]+=w;W[i]+=(e-mu[i])*w
        if j==1:
            I[j]-=w;W[j]-=(e-mu[j])*w
    return [I[0]/Bg[0],W[0]/(Bg[1]*c0*ta),I[1]/Bg[2],W[1]/(Bg[3]*c0*tb)]

def refine(Y,t,J,D,M,count=4):
    n=len(Y[0])
    h=(n-1)//2
    cols=[m(0)]+[mp.pi*(-1)**k/mp.sin(mp.pi*k/n) for k in range(1,n)]
    D0=mp.matrix([[cols[(j-k)%n] for j in range(n)] for k in range(n)])
    jt=Model()(Y)[0]
    angles=[2*mp.pi*k/n for k in range(n)]
    P=list(map(m,'-.3574 .2594 -.1165 .2276 .0654 .1038'.split()))
    speed=[1+sum(P[2*i]*mp.cos((i+1)*a)+P[2*i+1]*mp.sin((i+1)*a) for i in range(3)) for a in angles]
    jt*=np.array(speed,float)
    L=np.zeros((4*n+1,4*n+1))
    L[:-1,:-1]=M;L[:-1,-1]=jt.ravel();L[-1,0]=1
    data=setup()
    z=mp.matrix(Y.tolist());T=m(t)
    for _ in range(count):
        F=mp.matrix([[v*speed[i] for v in moment(z[:,i],data)] for i in range(n)]).T
        resid=T*F-z*D0
        err=np.array([float(q) for q in resid])
        print('refine',mp.nstr(T,35),np.max(abs(err)),flush=True)
        delta=solve(L,np.r_[err,0.])
        z-=mp.matrix(delta[:-1].reshape(4,n).tolist())
        T-=delta[-1]
    return z,T

def save(Y,T,V,rates):
    n=Y.cols
    deg=369
    assert 2*deg<n
    freq=[mp.exp(2j*mp.pi*k/n) for k in range(n)]
    def coeff(y,k):
        return mp.fdot(y,[freq[(k*i)%n] for i in range(n)])/n
    vals=[list(Y[i,:]) for i in range(4)]+[list(b[i]) for b in V for i in range(4)]
    def nd(u):return int(mp.nint(m(u)*10**50))
    with open('guide.dat','w') as out:
        print(nd(T),*(nd(z) for z in rates),file=out)
        for i,y in enumerate(vals):
            kmax=deg if i<4 else 148
            c=[coeff(y,k) for k in range(kmax+1)]
            print(kmax,nd(c[0].real),*(nd(x) for z in c[1:] for x in (2*z.real,2*z.imag)),file=out)
            if i<4:print('coeffs',i,np.array([float(abs(x)) for x in c[::5]]))
if __name__=='__main__':
    res=solve_cycle(757)
    V,rates=frames(*res)
    Y,T=refine(*res)
    save(Y,T,V,rates)
