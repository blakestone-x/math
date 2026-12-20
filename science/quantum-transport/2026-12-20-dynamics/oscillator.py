"""Numerical finite-interval three-probe oscillator. NumPy and SciPy required.
This tests one explicit 15-interval reciprocal routing, without a delay model.
All currents and time are rescaled by the common interval multiplier.
"""
import numpy as np
from scipy.special import expit
from scipy.integrate import solve_ivp
from scipy.optimize import root

s, n, kappa = 1.5, 5, 15.
N, e = n**2, 1/n
h = .1/N
eps = 1e-8
pins = np.arange(3.)
sign = np.array([1.,1.,-1.])
a0 = -sign*e
x = pins+sign*e
w = kappa/(N*e*abs(x-np.roll(pins,-1)))
c = np.pi**2/3
muH, muC = -s*N, 3*s*N
def routing():
    fs = expit(-N*(a0+sign*e))
    fr = expit(-N*(np.roll(a0,-1)+x-np.roll(pins,-1)))
    flux = w*(fs-fr)
    d = 1 - sign*e*flux + (np.roll(x,1)-pins)*np.roll(flux,1)
    # Each row is (ports i,j, energy center, width divided by eps).
    # 0,1,2 are probes and 3,4 are H,C.
    slots = [(i,(i+1)%3,s*N*x[i],w[i]) for i in range(3)]
    g = expit(N*a0)*expit(-N*a0)
    mass = 1/(2*h*h*N*g)
    for z in (-1.,1.):
        energy = s*N*(pins+z*h)
        fh = expit((muH-energy)/2)
        fc = expit(muC-energy)
        fe = expit(-N*(a0+z*h*d))
        rho = (fe-fc)/(fh-fc)
        assert np.all((rho>0)&(rho<1))
        for i in range(3):
            wh = mass[i]*rho[i]
            wc = mass[i]*(1-rho[i])
            # The hot interval precedes the cold one at each pin site.
            slots.append((i,3,energy[i]-eps*wc/2,wh))
            slots.append((i,4,energy[i]+eps*wh/2,wc))
    slots.sort(key=lambda x:x[2])
    for (_,_,a,b),(_,_,y,z) in zip(slots,slots[1:]):
        assert y-a >= eps*(b+z)/2 - 2e-14
    return slots

class Network:
    def __init__(self,order):
        gauss,weight = np.polynomial.legendre.leggauss(order)
        ix,jx,energy,width = np.array(routing()).T
        x = (energy[:,None]+(eps*width[:,None]/2)*gauss).ravel()
        w = (width[:,None]*weight/2).ravel()
        C = np.eye(5)[:,ix.astype(int)]-np.eye(5)[:,jx.astype(int)]
        self.R = np.repeat(C,order,axis=1)
        self.E = x
        self.A = self.R*w
        self.incoming = self.R[3]*expit((muH-x)/2)+self.R[4]*expit(muC-x)

    def values(self,z,jac=False):
        mu,T = z[::2],z[1::2]
        arg = (self.E-mu[:,None])/T[:,None]
        f = expit(-arg)
        flux = -self.incoming-(self.R[:3]*f).sum(0)
        J = self.A@flux
        U = self.A[:3]*(self.E-mu[:,None])
        dT = (U@flux)/(c*T)
        y = np.stack([J[:3],dT],axis=1).ravel()
        if not jac:
            return y,-J[3],-J[4]
        g = -self.R[:3]*f*expit(arg)/T[:,None]
        D = np.stack([g,g*arg],axis=1).reshape(6,-1)
        L = self.A[:3]@D.T
        M = U@D.T
        M[:,::2] -= np.diag(J[:3])
        M[:,1::2] -= c*np.diag(dT)
        return np.stack([L,M/(c*T[:,None])],axis=1).reshape(6,6)

    def derivative(self,t,z):
        return self.values(z)[0]

    def jac(self,t,z):
        return self.values(z,True)

def crossing(t,z):
    return s-z[-1]
crossing.direction=1

def initial():
    b=1+np.array([.4,-.2,-.2])/(N*e)
    return np.stack([s*N*(pins-a0/b),s/b],axis=1).ravel()

def solve(method,order,tol,save=False):
    net = Network(order)
    z0=initial()
    y=root(lambda z:net.derivative(0,z),z0,jac=lambda z:net.jac(0,z),tol=1e-10)
    assert np.max(abs(y.fun))<1e-7
    eig=np.linalg.eigvals(net.jac(0,y.x))
    print('Equilibrium growth %.8f'%np.max(eig.real))
    sol=solve_ivp(net.derivative,[0,220],z0,events=crossing,method=method,
                  rtol=tol,atol=tol*.01,dense_output=True,jac=net.jac)
    assert sol.success and np.min(sol.y[1::2])>0
    times=sol.t_events[0]
    print('Cycles sampled',len(times)-1)
    print('Last three periods',np.diff(times)[-3:])
    print('Return discrepancy %.4g'%np.max(abs(np.diff(sol.y_events[0][-3:],axis=0))))
    u,v=times[-2:]
    phase=np.linspace(0,1,513)
    y=sol.sol(u+(v-u)*phase).T
    j=np.array([net.values(z)[1:] for z in y])
    print('Minimum',y.min(0),j.min(0))
    print('Maximum',y.max(0),j.max(0))
    if save:
        np.savetxt('wave.csv',np.c_[phase,y,j],fmt='%.12g',delimiter=',',
                   header='phase,mu1,T1,mu2,T2,mu3,T3,hot_current_scaled,cold_current_scaled',comments='')
    return np.r_[v-u,y.ravel(),j.ravel()]

if __name__=='__main__':
    print('BDF, four Gauss nodes')
    coarse=solve('BDF',4,1.e-9)
    print('Radau, eight Gauss nodes')
    fine=solve('Radau',8,2.e-10,True)
    print('Maximum discrepancy %.6g'%np.max(abs(coarse-fine)))
