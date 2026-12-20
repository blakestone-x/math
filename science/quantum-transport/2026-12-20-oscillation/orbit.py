"""Independent floating-point Poincare return and Floquet diagnostics."""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import root, brentq
from scipy.special import expit

M=6.01
u,c=2.,np.pi**2/3
s=.2*expit(-8)*expit(8)
z,w=np.polynomial.legendre.leggauss(16)
e=np.concatenate([p+z*b/2 for p,b in ((0,.001834),(2,.000684),(10,.2),(-10,.2))])
wt=np.concatenate([w*b/2 for b in (.001834,.000684,.2,.2)])/s
outer=(abs(e)<5)*wt
inner=wt-outer
lead=expit(-(e+M)/2)
V=np.array([np.ones(len(e)), -e])

def state(Z):
    X,Y=Z
    m=u+X
    T=np.sqrt(1+(2*Y-2*u*X-X**2)/c)
    return m,T

def flow(Z,linear=False):
    m,T=state(Z)
    t=e+m
    f=expit(-t/T)
    ext=outer*(f-lead)
    J=np.sum(ext)+2*inner@(f-.5)
    W=-e@ext
    if not linear: return np.array([J,W])
    df=(f*(f-1)/T)*np.array([1+m*t/(c*T*T),-t/(c*T*T)])
    A=(V*outer)@df.T
    L=A.copy()
    L[0]+=2*(df@inner)
    R=A.copy()
    R[1]-=2*(df@(e*inner))
    return np.array([J,W]),L,R

def section(t,Z): return Z[1]-Z0[1]
section.direction=1
def crossing(r):
    sol=solve_ivp(lambda t,Z:flow(Z),(0,5),Z0+[r,0],events=section,
                  rtol=1e-10,atol=1e-12,method='DOP853')
    assert sol.success
    return sol.y_events[0][-1,0]-Z0[0]-r,sol.t_events[0][-1]

def equations(t,U):
    z,A,B=flow(U[:2],True)
    return np.r_[z,(A@U[2:6].reshape(2,2)).ravel(),(B@U[6:].reshape(2,2)).ravel()]

Z0=root(flow,[.002,.002],tol=1e-12).x
assert np.max(abs(flow(Z0)))<1e-10
r=brentq(lambda r:crossing(r)[0],.005,.09,xtol=1e-11)
T=crossing(r)[1]
assert T>3
U0=np.r_[Z0+[r,0],np.eye(2).ravel(),np.eye(2).ravel()]
sol=solve_ivp(equations,(0,T),U0,t_eval=np.linspace(0,T,1025),
              rtol=1e-11,atol=1e-13,method='DOP853')
assert sol.success
end=sol.y[:,-1]
print('M',M)
print('section start','%.10f %.10f'%tuple(U0[:2]))
print('scaled period %.10f, physical period %.6f'%(T,T/s))
print('return residual below 1e-9',max(abs(end[:2]-U0[:2]))<1e-9)
print('equilibrium eigenvalues',np.linalg.eigvals(flow(Z0,True)[1]))
for name,I in [('symmetric',2),('transverse',6)]:
    # Tiny transverse multipliers have no reliable relative precision.
    m=np.linalg.eigvals(end[I:I+4].reshape(2,2))
    print(name,' '.join('%.9f'%abs(v) for v in sorted(m,key=abs,reverse=True)))
m,t=state(sol.y[:2])
f=expit(-(e[:,None]+m)/t)
current=s*outer@(lead[:,None]-f)
for name,v in [('mu_B',m),('T',t),('left particle current',current)]:
    print(name,'sampled range [%.10g, %.10g]'%(v.min(),v.max()))
