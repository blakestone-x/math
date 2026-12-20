"""Independent numerical harmonic-balance check of the four-center Hopf.
Python 3, NumPy, SciPy. No interval claims.
"""
import numpy as np
from scipy.special import expit
from scipy.optimize import brentq
from scipy.integrate import solve_ivp
from scipy.linalg import eig

# Physical coordinates (mu_A, T_A, mu_B, T_B), s=1.
c = np.pi**2/3
x0 = np.array([0.,1.,9.,1.])
leads = np.array([[-20.,2.],[18.,.5]])
e = np.array([13.,-8.8])
t = np.array([1.,94.])
def F(E,m,T):
    return expit((m-E)/T)
def star():
    j = t*(F(e,*x0[:2])-F(e,*x0[2:]))
    a = np.dot(e,j)/j.sum()
    w = np.linalg.solve([[1,1],[13.,6.3]],[-j.sum(),-np.dot(e,j)])
    E = np.array([a,13.,6.3])
    b = np.array([0,2,2])
    J = np.r_[j.sum(),w]
    f = F(E,x0[b],x0[b+1])
    W = np.array([1.,1.1,1.2])*abs(J)/np.where(J>0,1-f,f)
    return E,b,J,f,W
E,b,J,f,W = star()
fh,fc = F(E,*leads[0]),F(E,*leads[1])

def flow(x,L):
    m,T,n,U = np.moveaxis(x, -1, 0)[...,None]
    internal = t*(F(e,n,U)-F(e,m,T))
    external = J+L*W*(f-F(E,x[...,b],x[...,b+1]))
    def pair(d,a,r):
        return d.sum(axis=-1)+a.sum(axis=-1), (d*e).sum(axis=-1)+(a*r).sum(axis=-1)
    j,k = pair(internal,external[...,:1],E[:1])
    l,o = pair(-internal,external[...,1:],E[1:])
    return np.stack((j, (k-m[...,0]*j)/(c*T[...,0]), l, (o-n[...,0]*l)/(c*U[...,0])),axis=-1)

def hot(x,L):
    weight = (L*W*(fc-f)-J)/(fc-fh)
    return np.sum(weight*(fh-F(E,x[...,b],x[...,b+1])),axis=-1)

def jac(L):
    def numerical(h):
        return (flow(x0+h*np.eye(4),L)-flow(x0-h*np.eye(4),L)).T/(2*h)
    def fine(h):
        return (4*numerical(h/2)-numerical(h))/3
    return (16*fine(.01)-fine(.02))/15
def growth(L): return max(eig(jac(L),right=False).real)

L=brentq(growth,1.08,1.12,xtol=1e-13)
A=jac(L)
lam,Q=eig(A)
idx=np.argmax(lam.imag)
omega = lam[idx].imag
q = Q[:,idx]/Q[0,idx]
p = np.linalg.inv(Q)[idx]*Q[0,idx]
print('Hopf %.11f  frequency %.9f  slope %.7f'%(L,omega,(growth(L+1e-5)-growth(L-1e-5))/2e-5))
assert abs(L-1.099000529685)<1e-8 and abs(omega-.02719308)<1e-7

# In physical time the velocity for the loop y(t) has frequencies 0,1,2...
# Solve for the mean and second harmonic corrections before recovering
# the complex resonant cubic via the fundamental coefficient of the defect.
z=np.exp(2j*np.pi*np.arange(64)[:,None]/64)
def harmonics(h):
    linear=2*(z*q).real
    second=(flow(x0+h*linear,L)+flow(x0-h*linear,L))/(2*h*h)
    mean=np.linalg.solve(-A,second.mean(axis=0))
    z2=np.linalg.solve(2j*omega*np.eye(4)-A,(z**-2*second).mean(axis=0))
    y=h*linear+h*h*(mean+2*(z*z*z2).real)
    err=flow(x0+y,L)-y@A.T
    cubic=p@((err/z).mean(axis=0)/h**3)
    I=(hot(x0+h*linear,L)/z[:,0]).mean()/h
    return np.array([cubic.real/omega,I.real])
obs=(4*harmonics(.001)-harmonics(.002))/3
print('first Lyapunov %.6f  real hot response %.7f'%tuple(obs))
assert -3.901<obs[0]<-3.893 and -.122<obs[1]<-.121

# Short-time nonlinear diagnostics. Locate a section by the phase of the
# critical eigencoordinate. Both amplitudes refer to the same eigenbasis.
for delta in [1e-4,1e-5]:
    rate=growth(L-delta)
    amp=np.sqrt(-rate/(obs[0]*omega))
    start=x0+(2*amp*q).real
    def section(t,x):return (p@(x-x0)).imag
    section.direction=1
    sol=solve_ivp(lambda t,x:flow(x,L-delta),(0,9*np.pi/omega),start,
                  rtol=2e-11,atol=3e-13,method='DOP853',events=section)
    assert sol.success
    ev=sol.y_events[0]
    T=sol.t_events[0][-1]-sol.t_events[0][-2]
    ratio=(p@(ev[-1]-x0)).real/amp
    print('delta %.1e  last period %.7f  final section amplitude / predicted %.6f'%
          (delta,T,ratio))
    assert .98<ratio<1.02
