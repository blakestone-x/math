"""Numerical periodic guide for annulus.cpp. All guide data are untrusted."""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import root
from scipy.special import expit

N = 4096
M = 6.01
c = np.pi**2/3
s = expit(-8)*expit(8)
C = np.array([.00197,.00146])
nodes, weights = np.polynomial.legendre.leggauss(16)
E = np.concatenate([p+nodes*h for p,h in ((0,.000917),(2,.000342),(10,.1),(-10,.1))])
ext = np.kron([.00917,.00342,0,0],weights/2/s)
inner = np.kron([0,0,1,1],weights/s)
L = expit(-(E+M)/2)
sign = np.sign(E+2)

def wedge(a,b):
    return a[0]*b[1]-a[1]*b[0]

def driver(_,u):
    X,Y=u[:2]
    m=2+X
    T=np.sqrt(1+(2*Y-4*X-X*X)/c)
    f=expit(-sign*(m+E)/T)
    j=ext*(f-L)
    v=np.array([j.sum()+inner@(sign*f),-E@j])
    d=u[:2]-C
    dz=(d[0]+(m+E)*(m*d[0]-d[1])/(c*T*T))/T
    df=-f*(1-f)*dz
    Jd=np.array([(ext+inner)@df,-E@(ext*df)])
    rate=wedge(v,Jd)/wedge(v,d)
    return np.r_[v,rate]

def shoot(z):
    x,t=z
    a=np.array([x,.0014575236,0.])
    y=solve_ivp(driver,(0,t),a,method="DOP853",dense_output=True,
                rtol=3e-14,atol=2e-16)
    assert y.success
    return y.sol,a

def residual(z):
    f,a=shoot(z)
    return (f(z[1])-a)[:2]

if __name__=='__main__':
    z=root(residual,[.0355811133,3.5123217854],tol=1e-11).x
    t=z[1]
    f,a=shoot(z)
    assert np.linalg.norm(residual(z))<2e-14
    rate=f(t)[2]/t
    with open("annulus.dat","w") as out:
        print(N,file=out)
        for k in range(N):
            time=t*k/N
            b=f(time)
            v=driver(time,b)
            g=np.exp(b[2]-time*rate)
            v[2]=(v[2]-rate)*g
            b[2]=g
            print(*np.rint(np.r_[b,t*v]*2**51).astype(np.int64),file=out)
