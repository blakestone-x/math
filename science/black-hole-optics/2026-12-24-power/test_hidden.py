"""Complex reflection on a smooth prescribed DEC pair from the public construction.
The plateau length here is deliberately modest to make direct integration affordable.
Use R=J=1 at plateau start in the reference. This does not normalize the outer time.
"""
import math as m
import numpy as np
from scipy.integrate import solve_ivp, quad
import test_power as base

S=3.
mu=.32
def bump(t):
    if not 0<t<1: return 0.,0.
    a=t*(1-t)
    return m.exp(4-1/a),m.exp(4-1/a)*(1-2*t)/a**2
# The deformation is zero on open collars.
def deform(s):
    a,b=bump((s-.25)/2.5)
    return .004*a,.004*b/2.5
loggap=quad(lambda x:deform(x)[0],0,S,epsabs=1e-14)[0]
# b' magnitude for the unit bump <=16 by maximizing y² exp(4-y), y>=4.
# Thus .004*16/2.5 is not by itself enough. Use |1-2t|=sqrt(1-4/y).
# For 4<=y<=6 use 16/sqrt(3); for y>=6 use 36 exp(-2).
assert .004/2.5*max(16/m.sqrt(3),36*m.exp(-2))<1/64
def switch(t):
    if t<=0:return 0.
    if t>=1:return 1.
    z=1/t-1/(1-t)
    return m.exp(-max(z,0))/(1+m.exp(-abs(z)))
di=2*m.log((1-2/9)/.75)
do=2*m.log(.75/.7)
end=do+m.log(.7/.5)
def cap(length):
    def ode(u,Y):
        f,J=Y
        return (1-f)*switch(u/length),J*(1-3*f)/(2*f)
    return solve_ivp(ode,(0,length if length<0 else end),(.25,1),rtol=1e-12,atol=1e-14,dense_output=True).sol
inner,outer=cap(-di),cap(do)
f0,J0=inner(-di)
assert abs(f0-2/9)<1e-10 and abs(outer(do)[0]-.3)<1e-10
M=m.exp(-di)*(1-f0)/2
c=J0*m.exp(-di)/m.sqrt(f0)
Rend=m.exp(S/2)
Jend=m.exp(S/4)
peak=Jend*outer(do+m.log(.7/(2/3)))[1]
ratios=np.array([.93,.98,1.,1.02,1.12,1.35])

def run(l,tol):
    K=l*(l+1)
    freq=m.sqrt(K)*peak*ratios
    nu=M*freq/c
    def step(rhs,interval,Y):
        sol=solve_ivp(rhs,interval,Y.ravel(),rtol=tol,atol=tol*.05,method="DOP853")
        assert sol.success
        return sol.y[:,-1].reshape(Y.shape)
    def field(gap):
        keep=base.MU
        try:
            base.MU=mu*M*m.exp(-gap)
            Z=np.array([base.horizon(K,v,1,.018,80) for v in nu]).T
        finally:base.MU=keep
        def vac(u,y):
            v,w=y.reshape(2,-1)
            r=2*(1+m.exp(u))
            f=1-2/r
            return np.stack((r*w,r*(f*(K/r**2+2/r**3+(mu*M*m.exp(-gap))**2)-nu**2)*v)).ravel()
        Z=step(vac,(m.log(.018),m.log(f0/(1-f0))),Z)
        Z[1]*=c/M
        # variables are field and x derivative; J is common, d/dx=J d/ds.
        def evolve(u,y):
            v,w=y.reshape(2,-1)
            speed,J,p,ps,b,R=metric(u)
            Q=J**2*(K+p*p+ps+b*p+mu**2*R**2)
            return np.stack((speed*w,speed*(Q-freq**2)*v)).ravel()
        def metric(u):
            f,J=inner(u)
            return 1/(J*m.sqrt(f)),J,m.sqrt(f),.5*(1-f)*switch(-u/di),(1-3*f)/(2*m.sqrt(f)),m.exp(u-gap)
        Z=step(evolve,(-di,0),Z)
        # Compute log of the conformal factor by dense integration.
        psol=solve_ivp(lambda s,y:[deform(s)[0] if gap else 0.],(0,S),[-gap],
                       max_step=.02,atol=1e-14,rtol=1e-12,dense_output=True).sol
        assert abs(psol(S)[0])<1e-11
        def metric(s):
            J=m.exp(s/4)
            a,ps=deform(s) if gap else (0.,0.)
            return 1/J,J,.5+a,ps,.25,m.exp(s/2+psol(s)[0])
        Z=step(evolve,(0,S),Z)
        def metric(u):
            f,J=outer(u)
            J*=Jend
            return 1/(J*m.sqrt(f)),J,m.sqrt(f),.5*(1-f)*switch(u/do),(1-3*f)/(2*m.sqrt(f)),Rend*m.exp(u)
        v,w=step(evolve,(0,end),Z)
        return (1j*freq*v+w)/(1j*freq*v-w)
    return abs(field(0.)-field(loggap))

print('true horizon area ratio %.10f'%m.exp(2*loggap))
print('frequencies divided by k sqrt(Up)',ratios)
for l in [12,24,48,96]:
    diff=run(l,1e-10)
    print(l,' '.join('%.4g'%x for x in diff),flush=True)
check=run(96,1e-11)
print('largest refinement change at 96 %.4g'%max(abs(diff-check)))
assert max(abs(diff-check))<1e-6
