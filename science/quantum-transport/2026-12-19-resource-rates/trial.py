"""Floating-point diagnostic of the two external approximation rates.

Requires NumPy and SciPy. The cutoffs, price solve and quadrature here
provide no proof. Only the external contact designs are simulated.
"""
import numpy as np
from scipy.optimize import root
from scipy.special import expit

v=2.14
Q=1.520925068455434
# Fixed cutoff and equispaced cells for a finite numerical comparison.
low,high=-54.,78.
nodes,weights=np.polynomial.legendre.leggauss(24)


def grid(left,right,mesh):
    n=int(np.ceil((right-left)/mesh))
    step=(right-left)/n
    t=left+step*(np.arange(n)+.5)
    return ((t[:,None]+(step/2)*nodes).ravel(),np.tile(weights*(step/2),n),
            np.repeat(t,len(nodes)))


def arg(x):
    return np.array([(x+v)/2,x])


def diff(a,b):
    return np.where(a>0,expit(-a)-expit(-b),expit(b)-expit(a))


def ideal(x,y):
    # Two optimal logits from the stationary equation.
    l,m,r,s=y[:4]
    a=arg(x)
    ap=np.array([.5,1.])[:,None]
    w=np.array([(v-l*(v+x)-r-s*x)/m,(-r-s*x)/m])
    wp=np.array([(-l-s)/m,-s/m])[:,None]
    f=expit(-a)
    h=expit(a)
    t=(w-a)/2
    for _ in range(28):
        b=h*np.exp(t)
        c=f*np.exp(-t)
        residual=t+b-c+f-h-(w-a)
        if abs(residual).max()<1e-13:
            break
        t-=residual/(1+b+c)
    assert abs(residual).max()<1e-10
    z=a+t
    zp=(wp+ap*f*h/(expit(-z)*expit(z)))/(1+b+c)
    return z,zp,w


def totals(x,wt,z,left,right):
    H,C=diff(arg(x),z)*wt
    n=np.sum(H+C)
    w=np.sum((H+C)*x)
    R=-np.sum(z[0]*H+z[1]*C)
    u,d,_=grid(left,right,1)
    direct=d*diff((u+v)/2,u)
    heat=np.sum((v+x)*H)+np.sum((v+u)*direct)
    power=v*(np.sum(H)+np.sum(direct))
    return np.array([n,w,R,heat-Q,power])


def samples(y,mesh):
    pieces=[grid(l,r,mesh) for l,r in [
        (low,-5),(-5,-3),(-3,-1),(-1,0),(0,1),(1,2),(2,y[4]),(y[5],high)]]
    return [np.concatenate(items) for items in zip(*pieces)]


def equations(y):
    l,m=y[:2]
    x,wt,_=samples(y,1)
    z=ideal(x,y)[0]
    data=totals(x,wt,z,*y[4:])
    x=y[4:]
    z,_,w=ideal(x,y)
    reward=np.sum(m*(w-z)*diff(arg(x),z),axis=0)
    direct=(v-l*(v+x))*diff((x+v)/2,x)
    return np.r_[data[:4],(reward-direct)*[1e2,1e4]]


def trial(y,reference,mesh,a):
    x,wt,t=samples(y,mesh)
    z,slope,_=ideal(t,y)
    if a==2:
        # Exact tangent, without the additional separation edits.
        z+=slope*(x-t)
    reserve=(1e-2 if a==1 else 1e-6)*mesh**(2*a)
    targets=np.array([0,0,reserve,0])
    def corrected(d):
        zz=z.copy()
        for shift,(lead,l,r) in zip(d,[(1,-5,-3),(1,0,1),(0,-3,-1),(0,1,2)]):
            zz[lead,(t>l)&(t<r)]+=shift
        return totals(x,wt,zz,*y[4:])
    sol=root(lambda d:corrected(d)[:4]-targets,np.zeros(4),tol=1e-11)
    result=corrected(sol.x)
    assert max(abs(result[:4]-targets))<1e-12
    loss=reference-result[4]
    print(f'{a} {mesh:8.5f} {np.unique(t).size*2:7d} {reserve:12.5e} '
          f'{loss:12.5e} {loss/mesh**(2*a):12.5e}')


if __name__=='__main__':
    y=root(equations,[.0647,1.1424,.3148,-.7592,2.847,16.09],tol=1e-11).x
    assert max(abs(equations(y)))<1e-11
    x,wt,t=samples(y,1)
    reference=totals(x,wt,ideal(x,y)[0],*y[4:])[4]
    print('Approximate bias 2.14 contact value',f'{reference:.13f}')
    print('Assumed one direct band, endpoints',*(f'{z:.9f}' for z in y[4:]))
    print('1 uses zero-slope limits, 2 uses tangent lines.')
    print('a   mesh     probes      reserve         loss  loss/mesh^(2a)')
    for a in (1,2):
        for i in range(1,6):
            trial(y,reference,2.**(-i),a)
