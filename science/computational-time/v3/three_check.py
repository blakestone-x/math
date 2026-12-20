"""Two comparisons and three section samples. Python 3.10+, NumPy."""
from fractions import Fraction as F
from math import comb,factorial as fac,sqrt
import numpy as np

def simplex(d):
    value=F(1)
    for s in range(1,d+1):
        p=F(0)
        for a in range(d-s+1):
            for b in range(d-s+1):
                p+=(-1)**(a+b)*comb(d-s,a)*comb(d-s,b)*F(
                    fac(s+a-1)*fac(s+b-1)*fac(d),fac(2*s+a+b+d))
        p*=F(fac(d),fac(s-1)*fac(d-s))**2
        value+=(-1)**s*comb(d+1,s)*p
    return value

def ball3():
    # 3 * integral r^2 (1-r)^4 (1+r/2)^2 dr from 0 to 1.
    return 3*sum(c*F(fac(j)*fac(4),fac(j+5)) for j,c in [(2,1),(3,1),(4,F(1,4))])

def run():
    assert ball3()==F(17,420)
    assert simplex(3)==F(5,21)
    exact={'ball':8*ball3(),'cube':F(2,3)**3,'simplex':simplex(3)}
    rng=np.random.default_rng(400414)
    size=20000
    rounds=40
    n=size*rounds
    for name,direct in exact.items():
        counts=np.zeros(3,dtype=np.int64)
        for _ in range(rounds):
            if name=='ball':
                points=rng.normal(size=(3,size,3))
                points*=rng.random((3,size,1))**(1/3)/np.linalg.norm(points,axis=2,keepdims=True)
                inside=lambda t:np.sum(t*t,axis=1)<=1
            if name=='simplex':
                points=rng.exponential(size=(3,size,4))
                points/=points.sum(axis=2,keepdims=True)
                inside=lambda t:np.min(t,axis=1)>=0
            if name=='cube':
                points=rng.random((3,size,3))
                inside=lambda t:np.all((t>=0)&(t<=1),axis=1)
            x,y,z=points
            first=inside(2*x-y)
            second=inside(2*x-z)
            combo=inside(x+y-z)
            counts+=[first.sum(),(first&second).sum(),combo.sum()]
        print(f'{name}, {n} independent triples')
        for label,count,p in zip(['one','both','sum'],counts,[F(1,8),direct/8,direct]):
            se=sqrt(float(p*(1-p))/n)
            print(f'  {label} {count}/{n} = {count/n:.8f}, exact {p}, MC SE {se:.8f}')
            assert abs(float(p)-count/n)<6*se
    print('Three-point checks passed. Marginal checks use theoretical binomial standard errors.')
if __name__=='__main__':
    run()
