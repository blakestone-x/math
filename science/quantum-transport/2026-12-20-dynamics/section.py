"""Numerical derivative of the five-dimensional Poincare return map.
Run oscillator.py first to produce wave.csv in the same working directory.
"""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq
from oscillator import Network, s

def estimate(center,order,step,tol):
    net=Network(order)
    def ret(z):
        sol=solve_ivp(net.derivative,[0,5],np.r_[z,s],dense_output=True,method='LSODA',
                      rtol=tol,atol=tol*.01,jac=net.jac)
        assert sol.success
        t=brentq(lambda t:sol.sol(t)[-1]-s,3.4,4.5)
        return sol.sol(t)[:5]
    M=np.array([(ret(center+step*d)-ret(center-step*d))/(2*step) for d in np.eye(5)]).T
    print('Gauss order',order,'step',step,'LSODA tolerance',tol)
    print('Base return discrepancy %.5g'%np.max(abs(ret(center)-center)))
    print('Absolute return eigenvalues',np.sort(abs(np.linalg.eigvals(M)))[::-1])
    return M

if __name__=='__main__':
    center=np.loadtxt('wave.csv',delimiter=',',skiprows=1)[0,1:6]
    A=estimate(center,6,1e-4,1e-10)
    B=estimate(center,10,5e-5,3e-11)
    print('Max entry discrepancy %.5g'%np.max(abs(A-B)))
