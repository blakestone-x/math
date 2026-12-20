"""Small operational probes for the clock exchange note, deterministic and synthetic."""
import math
from fractions import Fraction as F
from random import Random
from decimal import Decimal as D, localcontext

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def scale(c,a):
    return tuple(c*x for x in a)
def mix(a,b):
    return add(scale(2,a),b)
def lorentz(x):
    return x[0]**2 - sum(t*t for t in x[1:])
def sample(d,rng):
    # Rational points on q=1 via a stereographic parameter.
    x=tuple(F(rng.randint(-7,7),8*d) for i in range(d-1))
    q=sum(t*t for t in x)
    return ((1+q)/(1-q),)+scale(2/(1-q),x)
def check_exact():
    rng=Random(1973)
    n=0
    for d in range(2,10):
        for i in range(40):
            a,b=sample(d,rng),sample(d,rng)
            assert lorentz(a)==lorentz(b)==1
            for _ in range(8):
                a,b=mix(a,b),mix(b,a)
                assert lorentz(a)==lorentz(b)
                n+=1
    print(n,'exact rational Lorentz exchange identities passed')
    for d in range(3,10):
        a=(F(1),)*d
        b=(F(4),F(1,2),F(1,2))+a[3:]
        assert math.prod(a)==math.prod(b)==1
        assert math.prod(mix(a,b))/math.prod(mix(b,a))==F(25,24)
    print('Orthant exchange fails in dimensions 3 through 9, volume ratio 25/24')
def check_local():
    with localcontext() as ctx:
        ctx.prec=90
        for d in (3,4,5,9):
            x=(D(1),)*d
            q=lambda y:ctx.power(math.prod(y),D(2)/D(d))
            r=lambda y:scale(1/q(y).sqrt(),y)
            p=D(2)/D(d)
            truth=-D(8)/81*p*(p-1)*(p-2)
            for i in (2,4,6,9,12):
                h=D(10)**(-i)
                a=r((1-h,)+x[1:])
                b=r((1+h,)+x[1:])
                observed=(q(mix(b,a))-q(mix(a,b)))/(9*h**3)
                assert abs(observed-truth)<h*h
            print(f'D={d} local cubic coefficient observed {observed:.12f} expected {truth:.12f}')
def check_smooth_deformation():
    # Distort a four-dimensional Lorentz clock by a tiny amount.
    # For T(t,z) = sqrt(q) exp(eta z1/t), the Lorentz cone order
    # monotonicity follows for |eta|<1/4 by differentiation along (1,w), |w|<=1.
    rng=Random(888)
    for eta in (.0005,.001,.002):
        def T(z):
            return math.sqrt(lorentz(z))*math.exp(eta*z[1]/z[0])
        max_first=max_iter=0.
        for i in range(100):
            def ready():
                y=(1.,)+tuple(rng.uniform(-.53,.53) for _ in range(3))
                return scale(1/T(y),y)
            a,b=ready(),ready()
            for j in range(15):
                a,b=scale(1/3,mix(a,b)),scale(1/3,mix(b,a))
                e=abs(math.log(T(a)/T(b)))
                max_iter=max(max_iter,e)
                if j==0:max_first=max(max_first,e)
                # exact equality in the undistorted clock after calibration to
                # it gives an analytic defect bound of 4 eta, by monotonicity.
                assert e<=40*eta
        print(f'eta={eta:g} maximum first defect {max_first:.8g}, maximum iterated {max_iter:.8g}')
if __name__=='__main__':
    check_exact()
    check_local()
    check_smooth_deformation()
