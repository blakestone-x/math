"""Cross-checks independent of the q-series. Requires SciPy and mpmath."""
from math import pi,sqrt,cos
from scipy.integrate import quad
from scipy.special import ellipk,ellipkm1,ellipe,hyp2f1
import mpmath as mp

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def integrate(f,b):
    val,e=quad(f,0.,b,epsabs=5.e-13,epsrel=2.e-13,limit=500)
    assert e < 1.e-9
    return val


def periodcheck(w):
    a=sqrt(1-sqrt(w))
    A=integrate(lambda x:ellipkm1(w/(1-x*x)**2)/(1-x*x),a)
    B=integrate(lambda t:ellipk(w*cos(t)**4),pi/2)
    C=integrate(lambda x:(1-x*x)*ellipe(1-w/(1-x*x)**2),a)
    D=w*pi/4*integrate(lambda t:hyp2f1(.5,1.5,2,w*cos(t)**4),pi/2)
    n=1+2*A/B
    R=.75*(2*C-(n-1)*D)
    exact=1-loss(n)
    print('w',w,'n',f'{n:.7g}','period vs complete integral error',mp.nstr(abs(exact-R),4))
    assert abs(exact-R)<mp.mpf('3e-12')


def loss(n):
    """Find m from an AGM inversion and evaluate via the Legendre reduction."""
    r=mp.sqrt(mp.mpf(n)/2)
    m0=min(mp.mpf('0.83'),16*mp.exp(-mp.pi*r))
    def equation(x):
        m=mp.exp(x)
        return mp.agm(1,mp.sqrt(1-m))/mp.agm(1,mp.sqrt(m))-r
    x=mp.findroot(equation,(mp.log(m0)-.25,mp.log(m0)))
    m=mp.exp(x)
    assert mp.mpf('0')<m<1
    Km=mp.ellipk(m)
    R=mp.pi/((2-m)*Km)*(mp.ellipe(1-m)-r*mp.ellipe(m)
                         +r*Km*(2-3*m)/(2-m))
    return 1-R


if __name__=='__main__':
    mp.mp.dps=185
    assert abs(1-loss(2)-2*mp.pi/9)<mp.mpf('1e-170')
    assert abs(1-loss(3)-mp.pi/(2*mp.sqrt(3)))<mp.mpf('1e-170')
    for w in (.999,.95,.65,.5,.25,.125,.01,.001,.00001,1.e-8):
        periodcheck(w)
    for d,n in ((1,3),(2,6),(3,9),(4,12),(5,16),(6,21),(9,38),(12,60),
                (15,88),(20,144),(30,298),(40,506),(60,1085),(80,1881),(100,2892)):
        prev,current=loss(n-1)*10**d,loss(n)*10**d
        print('cutoff',d,n,'adjacent rescaled losses',mp.nstr(prev,12),mp.nstr(current,12))
        assert prev>1>current>0
