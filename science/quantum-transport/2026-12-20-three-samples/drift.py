"""Sharp reading counts, numerical rotating-disk test. Run with mpmath."""
import mpmath as mp

mp.mp.dps=50
K=2**24
eps=mp.mpf(1)/(2*K)
tau=2*mp.pi
h=tau/(5*K)
c=mp.mpf(1)/1024
omega=mp.expj(tau/5)
eta=mp.mpf('1e-14')

def pair(x):
    phi,z=x
    return mp.expj(K*phi),mp.expj(phi)+eps*z

def dist(x,y):
    p,z=x
    q,w=y
    return abs(mp.expj(p)-mp.expj(q))+abs(mp.expj(K*p)-mp.expj(K*q))+eps*abs(z-w)

def samples(x,m,freeze=False):
    # z(t)=exp(i*t)*z exactly preserves the disk. C=1 suffices.
    u,p=pair(x)
    return [(u*omega**j+(2+p*(1 if freeze else mp.expj(j*h)))*u*u*omega**(2*j)).real
            for j in range(m+4)]

def extract(y,m):
    for _ in range(m):
        y=[b-a for a,b in zip(y,y[1:])]
    assert len(y)==4
    y.append(-sum(y))
    return tuple(2*sum(y[j]*omega**(-l*j) for j in range(5))
                 /(5*(omega**l-1)**m) for l in (1,2))

def normalize(ab):
    a,b=ab
    s=a/abs(a)
    v=b*s.conjugate()**2/abs(a)
    sign=mp.sign(v.real)
    assert sign
    return sign*s,sign*v-2

def correct(measured,start,m):
    model=normalize(extract(samples(start,m),m))
    u,p=[a-b+d for a,b,d in zip(measured,model,pair(start))]
    theta=mp.arg(u)
    phi=(theta+tau*mp.nint((K*mp.arg(p)-theta)/tau))/K
    z=(p-mp.expj(phi))/eps
    return phi,z/max(1,abs(z))

def maxdiff(a,b):
    return max(abs(x-y) for x,y in zip(a,b))

def run(m):
    M=4*2**m
    assert 4*M*(m+3)*h<=c/2
    worst=[0]*5
    for j in range(16):
        x=tau*j/16,mp.expj(j)*((j*7)%16)/15
        u,p=pair(x)
        ideal=(u,(2+p)*u*u)
        assert maxdiff(extract(samples(x,m,True),m),ideal)<mp.mpf('1e-40')
        sig=samples(x,m)
        out=extract(sig,m)
        assert maxdiff(out,ideal)<c
        for gain in (-2,3):
            # A polynomial of exact degree m-1 on the measurement index.
            y=[gain*v+sum((-1)**k*(k+1)*(i+1)**k for k in range(m))+
               eta*(1 if (j>>i)&1 else -1) for i,v in enumerate(sig)]
            r=M*eta/abs(gain)
            measured=normalize(extract(y,m))
            assert maxdiff(measured,normalize(out))<=12*r
            a=(-tau/7,mp.expj(-j))
            for k in range(len(worst)):
                b=correct(measured,a,m)
                err=dist(x,b)
                assert err<=132*r+dist(a,x)/3
                worst[k]=max(worst[k],err)
                a=b
            assert dist(x,a)<=198*r
    print('degree',m-1,'samples',m+4,'trials',32)
    print('max D after steps 1 to 5',' '.join(mp.nstr(e,4) for e in worst))

if __name__=='__main__':
    for m in range(1,6):
        run(m)
