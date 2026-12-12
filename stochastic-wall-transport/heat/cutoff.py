"""Exploration of the multiplicative constant in the cutoff K."""
from heat import evaluate
from math import exp,log
from scipy.optimize import minimize_scalar,brentq
from scipy.integrate import quad
from scipy.special import gammainc

def derivative(a):
    # derivative of log(a)+H(a) with respect to log(a)
    return 1-quad(lambda y: .5*y**4*exp(-y)/(a+y*gammainc(3,y))**2,0,100,epsabs=1e-12,epsrel=1e-12)[0]

if __name__=='__main__':
    root=brentq(derivative,.01,10)
    print('a, c',root,root/128)
    for p in [3,6,10,20,40,80,150]:
        B=10.**p
        def objective(logc):
            K=max(1,int(B*B/log(B)*exp(logc)))
            return -evaluate(B,K,tol=1e-12)[0]
        opt=minimize_scalar(objective,bounds=(-10,1),method='bounded')
        print(p,exp(opt.x),-opt.fun,opt.fun/objective(0))
