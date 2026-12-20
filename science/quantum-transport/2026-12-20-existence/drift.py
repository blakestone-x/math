"""Runaway asymptotics from 3 resolvent poles. Numerical checks, no error certificate."""
from mpmath import mp
import numpy as np
from scipy.special import digamma
from scipy.integrate import solve_ivp
mp.dps=50
h=mp.mpf('.25')
centers=[-mp.j,-mp.j+mp.sqrt(3),-mp.j-mp.sqrt(3)]
z=np.array([complex(h*w) for w in centers])
B=10*mp.pi*h/7
B2=32*mp.pi*h**3/7
Q=lambda u:(1+u*u)*(u**4-4*u*u+16)
def r(sign):
    return [h*4*((w+sign)**2+1)/mp.diff(Q,w) for w in centers]
def occupation(a,b):
    return lambda u:1/(1+mp.exp(a+b*h*u))
def check(a,b,sign):
    f=occupation(a,b)
    p=lambda u:4*((u+sign)**2+1)/Q(u)
    obs=[mp.quad(lambda u:h*p(u)*(h*u)**k*f(u),[-mp.inf,-5,-2,0,2,5,mp.inf]) for k in range(2)]
    res=[v*mp.digamma(mp.mpf('.5')+mp.j*(a+b*h*t)/(2*mp.pi)) for v,t in zip(r(sign),centers)]
    c=[B/4+2*mp.re(sum(res)),sign*4*mp.pi*h*h/14+2*mp.re(sum(h*w*m for w,m in zip(centers,res)))]
    assert max(abs(x-y) for x,y in zip(obs,c))<mp.mpf('1e-42'),(obs,c)
    return obs
def show(label,*values):print(label,*[mp.nstr(v,20) for v in values])
a=mp.mpf(1)
N,E=zip(check(4,mp.mpf('.5'),-1),check(-8,mp.mpf('1'),1))
check(-2,mp.mpf('.5'),1); check(2,mp.mpf('.5'),-1)
A=sum(E);m=sum(N)/B
C=mp.pi**2/3
logodds=mp.log(m/(1-m))
v=logodds/mp.sqrt(C+logodds**2)
w=mp.sqrt(1-v*v)
gp=m*(1-m)*mp.sqrt(C)/w**3
D=B2*m*(1-m)
slopeT=mp.sqrt(2*A/a)*w/mp.sqrt(C)
slopeMu=mp.sqrt(2*A/a)*v
R=a*mp.sqrt(C)*D/(A*w)
K=-a*A*v/(B*gp)
offsetT=D/A-v*K/(a*w*mp.sqrt(C))
offsetMu=(v*R+K)/a
assert A>mp.mpf('.053')
show("A_h B B2 m0",A,B,B2,m)
show("v* T/sqrt(t) (mu-tau)/sqrt(t)",v,slopeT,slopeMu)
show("H offset, X-v*H, T offset, mu-tau offset",R,K,offsetT,offsetMu)
show("Y/sqrt(t) after subtracting A_h t",2*D/slopeT)
res=np.array([complex(x+y) for x,y in zip(r(-1),r(1))])
A,m,B,C,v,w,slopeT,slopeMu,R,K,offsetT,offsetMu=map(float,(A,m,B,C,v,w,slopeT,slopeMu,R,K,offsetT,offsetMu))
def derivative(H,y):
    X=v*H+y[0]
    T=np.sqrt((H-X)*(H+X)/C)
    L=digamma(.5+1j*(z-X)/(2*np.pi*T))
    Xdot=B*(m-.5)-2*(res@L).real
    gap=-2*((res*z)@L).real
    return H*Xdot/(A+gap)-v,2*H*gap/(A+gap)
def run(x0,T0):
    H0=np.hypot(x0,np.sqrt(C)*T0)
    sol=solve_ivp(derivative,(H0,1e5),[x0-v*H0,H0**2],method='LSODA',jac=lambda H,y: np.column_stack([(np.array(derivative(H,y+[1e-5,0]))-np.array(derivative(H,y-[1e-5,0])))/2e-5,[0.,0.]]),
           t_eval=[1e2,1e3,1e4,1e5],rtol=2e-8,atol=2e-10)
    assert sol.success,sol.message
    print('initial mu-tau,T',x0,T0)
    print('H        H-offset     X-v*H         T-offset     mu-tau-offset')
    for H,(b,G) in zip(sol.t,sol.y.T):
        X=v*H+b
        T=np.sqrt((H-X)*(H+X)/C)
        sqrtt=np.sqrt((H*H-G)/(2*A))
        obs=np.array([H-np.sqrt(H*H-G),b,T-slopeT*sqrtt,X-slopeMu*sqrtt])
        print('%6d'%H,*['% .8f'%u for u in obs])
    assert np.max(abs(obs-[R,K,offsetT,offsetMu]))<3e-4
for values in [(0,1),(5,.2),(-3,2)]:run(*values)
