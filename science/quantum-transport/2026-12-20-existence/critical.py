"""Critical runaway at a=1. Numerical checks, with independent quadrature for tail term."""
import mpmath as mp
import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import digamma
mp.mp.dps=65
roots=[-mp.j,mp.sqrt(3)-mp.j,-mp.sqrt(3)-mp.j]
def Q(u):return (u**2+1)*(u**4-4*u**2+16)
def residue(z,sign):
    return 4*((z+sign)**2+1)/mp.diff(Q,z)
def value(h,k):
    def term(sign,a,b):
        return sum(2*mp.re(residue(z,sign)*z**k*mp.digamma(
            mp.mpf('.5')+mp.j*(a+b*h*z)/(2*mp.pi))) for z in roots)
    return term(-1,4,.5)+term(1,-8,1)
h=mp.findroot(lambda h:value(h,1),[3,5])
b=10*mp.pi*h/7
d=32*mp.pi*h**3/7
m=mp.mpf('.5')+value(h,0)*h/b
alpha=mp.log((1-m)/m)
C=d*m*(1-m); c=mp.pi**2/3
r=1/mp.sqrt(alpha**2+c); v=-alpha*r
lam=8*h**4
def integrand(y):
    return (mp.sinh(y)/(mp.cosh(alpha)+mp.cosh(y))-2*m*(1-m)*y)/y**3
K=lam*mp.quad(integrand,[mp.mpf('1e-23'),1,mp.inf])
K0=-lam*mp.re(mp.zeta(3,mp.mpf('.5')+mp.j*alpha/(2*mp.pi)))/(4*mp.pi**2)
assert abs(K-K0)<mp.mpf('1e-18')
offset=K/(2*C)
print('h*, C, r, K, T offset',*[mp.nstr(z,16) for z in (h,C,r,K,offset)])
z=np.array([complex(h*w) for w in roots])
res=np.array([complex(h*(residue(w,-1)+residue(w,1))) for w in roots])
b,m,v,r,c,C,offset=map(float,(b,m,v,r,c,C,offset))
def derivative(R,y):
    X=v*R+y[0]
    T=np.sqrt((R-X)*(R+X)/c)
    L=digamma(.5+1j*(z-X)/(2*np.pi*T))
    N=b*(m-.5)-2*(res@L).real
    I=-2*((res*z)@L).real
    return np.array([R*N/I-v,3*R**2-3*C*R/(r*I)])
def jac(R,y):
    return np.column_stack([(derivative(R,y+[1e-5,0])-derivative(R,y-[1e-5,0]))/2e-5,[0.,0.]])
def run(x0,T0):
    R0=np.hypot(x0,np.sqrt(c)*T0)
    sol=solve_ivp(derivative,(R0,1e4),[x0-v*R0,R0**3],method='LSODA',jac=jac,
            t_eval=[1e2,1e3,1e4],rtol=1e-7,atol=1e-9)
    assert sol.success,sol.message
    print('initial mu-tau,T',x0,T0)
    print('R       R-Rc          X-v*R         T-rRc')
    for R,(u,G) in zip(sol.t,sol.y.T):
        X=v*R+u
        T=np.sqrt((R-X)*(R+X)/c)
        Rc=np.cbrt(R**3-G)
        print('%6d'%R,*['% .8f'%z for z in (R-Rc,u,T-r*Rc)])
    assert abs(T-r*Rc-offset)<.002
for values in [(0,1),(5,.2),(-3,2)]:run(*values)
