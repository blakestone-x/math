"""Numerical guide for high-current modulation. No trusted outputs."""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import expit

N=32768
M=11
C=np.array([.886298,1.449995])
s=expit(-8)*expit(8)
c=np.pi**2/3
import mpmath as mp
from pathlib import Path

def spectral(row):
    mp.mp.dps=60
    p=[mp.mpf(v)/10**28 for v in row.split()]
    n=10
    L=mp.cholesky(mp.matrix([[p[j+k] for j in range(n)] for k in range(n)]))
    A=L**-1
    j=A*mp.matrix([[p[j+k+1] for j in range(n)] for k in range(n)])*A.T
    x,w=mp.eigsy(j)
    return np.array([float(z) for z in x]),np.array([float(p[0]*w[0,k]**2) for k in range(n)])
(x,p),(y,q),(z,r)=map(spectral,Path('moments.dat').read_text().splitlines())
E=np.concatenate([x/4,2+y/4,10+1.25*z,-10-1.25*z])
ext=np.concatenate([p,q,0*r,0*r])/s
inner=np.concatenate([0*p,0*q,2*r,2*r])/s
L=expit(-(E+M)/2)
sign=np.sign(E+2)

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
    scale=np.sqrt(v@v+.025**2)
    return np.array([*v,rate*u[2]+1,1])/scale

def section(_,u):
    return u[1]-C[1]
section.direction=1

if __name__=="__main__":
    a=np.array([1.0017,C[1],.77,0.])
    y=solve_ivp(driver,(0,30),a,method="DOP853",dense_output=True,
                rtol=3e-14,atol=2e-16,events=section)
    assert y.success and len(y.t_events[0])>=3
    a,b=y.t_events[0][-2:]
    print(a,b,b-a)
    print(y.sol(a),y.sol(b),y.sol(b)-y.sol(a))
    u=y.sol(np.linspace(a,b,16384))
    X,Y=u[:2]
    T=np.sqrt(1+(2*Y-4*X-X*X)/c)
    print('range',T.min(),T.max(),(2+X).min(),(2+X).max(),u[2].max())
    f=expit(-sign*(2+X[:,None]+E)/T[:,None])
    cur=(f-L)@ext*s*.2
    print('current',cur.min(),cur.max(),cur.max()/cur.min(), 'period',y.sol(b)[3]-y.sol(a)[3])
    with open("guide.dat","w") as out:
        print(N,file=out)
        for k in range(N):
            time=a+(b-a)*k/N
            v=y.sol(time)
            f=driver(time,v)
            print(*np.rint(np.r_[v[:3],(b-a)*f[:3]]*2**50).astype(np.int64),file=out)
