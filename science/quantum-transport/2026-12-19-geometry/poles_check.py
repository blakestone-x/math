"""Floating-point diagnostics for poles.md at orders 2 through 20.
Requires roots_check.py and its dependencies. Uses nominal polynomial centers.
"""
from roots_check import system, folder, mp, json, integrate, ellipkm1, ellipk, ellipe, quad, brentq
from math import pi, exp, sqrt
from functools import lru_cache


@lru_cache(None)
def edge(j):
    def N(y):
        return integrate(lambda u: u*ellipkm1(u*u)/(u*u+1/y**2))
    f=lambda y: N(y)-(2*j-1)*ellipk(-y**-2)
    y=brentq(f,.1,exp(pi*sqrt(j)),xtol=1e-14)
    d=integrate(lambda u:2*u*y*ellipkm1(u*u)/(1+u*u*y*y)**2)
    d-=(2*j-1)/y*(ellipk(-y**-2)-ellipe(-y**-2)/(1+y**-2))
    assert abs(f(y))<1e-10 and d>0
    return y,d


def prediction(n,j):
    v=mp.pi*(mp.sqrt(j)-mp.sqrt(mp.mpf(n)/2))
    w=1j*mp.exp(v)
    c=-mp.pi/4+4/mp.pi*mp.polylog(2,1-w)+2j*mp.log(1-w)
    d=4/mp.pi*v*w/(1-w)
    return v-c/(2*mp.sqrt(j)+d)


def check_contour(z,k,n,j):
    # Conjugate spectral root above the real line
    b=z*z-1
    m=(k/b)**2
    K=mp.ellipk(m)
    Kp=mp.ellipk(1-m)
    if b.real<0:
        Kp+=2j*K
    target=complex(2*j*K+1j*Kp)
    z,k=complex(z),float(k)
    def integral(g,a,b):
        value,err=quad(g,a,b,complex_func=True,epsabs=2e-12,epsrel=2e-12,limit=600)
        assert abs(err)<1e-8
        return value
    def real_kernel(u):
        return ellipkm1((k/(1-u*u))**2)/(u*u-z*z)
    def imag_kernel(u):
        return ellipk((k/(1+u*u))**2)/(u*u+z*z)
    actual=4*z/pi*integral(real_kernel,0,sqrt(1-k))
    actual+=2*z*(n-1)/pi*integral(imag_kernel,0,float('inf'))
    return abs(actual-target)


def check(row):
    n=row['n']
    _,(_,_,D,E,*_),_=system(n)
    c=[mp.mpf(v)/10**82 for v in row['x']]+[1]
    poly=[c[D[j]] if j in D else -1j*c[E[j]] for j in reversed(range(n+1))]
    k=2*abs(c[-2])
    s=mp.pi*mp.sqrt(mp.mpf(n)/2)
    roots=[]
    max_v=contour=0.
    for j in range(1,(n+1)//2+1):
        pred=prediction(n,j)
        w=1j*mp.exp(pred)
        guess=(1+w)/(1-w)
        z=mp.findroot(lambda x:mp.polyval(poly,x),guess,solver='newton')
        assert z.imag>0 and abs(mp.polyval(poly,z))<mp.mpf('1e-60')
        v=mp.log((z-1)/(z+1))-mp.pi*1j/2
        max_v=max(max_v,float(abs(v-pred)*j**1.5))
        roots.append(z)
        if 2*j<=n:
            assert z.real>0
            roots.append(-mp.conj(z))
            contour=max(contour,check_contour(z,k,n,j))
        else:
            assert abs(z.real)<mp.mpf('1e-50')
    assert len(roots)==n
    assert min(abs(x-y) for i,x in enumerate(roots) for y in roots[:i])>mp.mpf('1e-9')
    assert all(abs(mp.polyval(poly,z))<mp.mpf('1e-60') for z in roots)
    assert roots[0].imag-min(z.imag for z in roots)<mp.mpf('1e-50')
    edge_start=(roots[0]**2-1)/k
    y,d=edge(1)
    edge_error=float(abs(edge_start-1j*y+y/d*k*(s+1)/mp.pi)/(k*s)**2)
    print(f'{n:2} {contour:12.4g}  {max_v:12.6g}  {edge_error:12.6g} {float(roots[0].imag/k):12.8f}')
    assert contour<1e-9
    return max_v,edge_error


if __name__=='__main__':
    mp.dps=80
    rows=sum([json.loads((folder/file).read_text()) for file in ('boxes.json','boxes9-20.json')],[])
    assert [r['n'] for r in rows]==list(range(2,21))
    for j in range(1,7):
        y,d=edge(j)
        print(f"j={j}  Y_j={y:.12g}  D'_j(Y_j)={d:.12g}")
    print(" n   contour (3)     v (1)*      edge (2)*    min Im(z)/k")
    data=[check(row) for row in rows]
    print('* Errors divided by corresponding asymptotic error scales.')
    print('  Contour tests exclude the odd central pole. Edge tests use j=1.')
