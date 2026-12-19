"""Algebraic checks and numerical diagnostics for the two contours."""
from sympy import diff, simplify, sqrt, symbols, Function, Rational as R, collect, expand
from mpmath import mp

if not __debug__:
    raise RuntimeError("Enable assertions")

m,s,u,B,w=symbols('m s u B w',positive=True)
Y=Function('Y')(m)
W=16*m**2*(1-m)/(2-m)**4
assert simplify(1-W-(m*m+4*m-4)**2/(2-m)**4)==0
def theta(f):
    return W*diff(f,m)/diff(W,m)
def second(f):
    return (1-W)*theta(theta(f))-W*theta(f)/2-R(3,64)*W*f
assert simplify(second(sqrt(1-m/2)*Y)/sqrt(1-m/2)-m*(1-m)/(2-m)**2*(
    m*(1-m)*diff(Y,m,2)+(1-2*m)*diff(Y,m)-Y/4))==0

# Reconstruct L on products from the second-order equation.
p=w/(2*(1-w)); a=3*w/(64*(1-w))
assert simplify(3*p-w*R(3,2)/(1-w))==0
assert simplify(w*diff(p,w)+4*a-2*p**2-w*R(11,16)/(1-w))==0
assert simplify(2*w*diff(a,w)-4*p*a-w*R(3,32)/(1-w))==0
poly=(s+R(1,4))*(s+R(1,2))*(s+R(3,4))
assert expand(poly-(s+1)*(s*s+s/2+R(3,16))+R(3,32))==0
mellin_ratio=2*s*(2*s+1)*s*s/((2*s+R(1,2))*(2*s+R(3,2))*(s+R(1,2))**2)
assert simplify(mellin_ratio*poly-s**3)==0

# Pole removal by exact differential.
Y2=B*B*u*u+w/4*(u*u-1)**2
eta=Y2/u**2-B**2
differential=Y2/u**2-diff(Y2,u)/(2*u)
assert simplify(eta-differential-w/2*(u**2-1))==0
print('PASS algebraic changes of variables, product equation, Mellin recurrence, primitive and pole removal')

mp.dps=55
K,E=mp.ellipk,mp.ellipe
for n in [2,3,4,7,11,20]:
    r=mp.sqrt(mp.mpf(n)/2)
    q0=mp.exp(-mp.pi*r)
    m=(mp.jtheta(2,0,q0)/mp.jtheta(3,0,q0))**4
    w=16*m*m*(1-m)/(2-m)**4
    a=mp.sqrt(1-mp.sqrt(w))
    def periods(x):
        y=1-x*x
        k=1-w/(y*y)
        return K(k)/y,y*E(k)
    # In the imaginary-axis integrals v=tan(t).
    def imaginary(t):
        h=mp.cos(t)**2
        k=w*h*h
        if k<mp.mpf('1e-34'):
            return K(k),w*mp.pi/4
        return K(k),(K(k)-E(k))/(h*h)
    A,C=[mp.quad(lambda x:periods(x)[idx],[0,a/2,a]) for idx in (0,1)]
    M,D=[mp.quad(lambda x:imaginary(x)[idx],[0,mp.pi/2]) for idx in (0,1)]
    assert abs(2*A-(n-1)*M)<mp.mpf('1e-42')
    assert abs(M-(1-m/2)*K(m)**2)<mp.mpf('1e-42')
    result=3*(2*C-(n-1)*D)/4
    alt=mp.pi*r/(2-m)**2*(2-3*m+(2-m)*(E(1-m)/K(1-m)-E(m)/K(m)))
    assert abs(result-alt)<mp.mpf('1e-34')
    print(f'PASS n={n}     R={mp.nstr(result,30)}')
