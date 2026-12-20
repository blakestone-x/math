"""Finite model selection under exact mixer and isotropic preparation promises."""
import numpy as np
from math import exp,sqrt
rng=np.random.default_rng(42000219)
N,labels,R=120_000,48,24576
bound=4*exp(-32*N/384**2)+2*labels*exp(-32*R/192**2)+exp(-labels/sqrt(6))
assert bound<5.6e-8
print(f'Hoeffding and missed-label bound {bound:.10g}, {2*N+labels*R} mixer trials per device')

def units(n):
    x=rng.normal(size=(n,4))
    return x/np.linalg.norm(x,axis=1,keepdims=True)

def sample(complex_case):
    # A complex first row is a normalized real sphere draw in four dimensions.
    # A pair of real first rows are independent uniform angles.
    def share(v,w,n):
        if complex_case:
            a=units(n)
            def z(x):return x[...,::2]+1j*x[...,1::2]
            y=z(a)[:,:1]*z(v)
            if w is not None:y+=z(a)[:,1:]*z(w)
        else:
            q=rng.uniform(0,2*np.pi,size=(n,2))
            y=v*np.repeat(np.cos(q),2,axis=1)
            if w is not None:y+=w*np.repeat(np.sin(q),2,axis=1)
        f=(np.abs(y)**2).sum(1)/(1 if w is None else 2)
        return np.mean((f-.5)**2)
    a=share(units(N),None,N)
    b=share(units(N),units(N),N)
    ok=(abs(a-1/12)<1/384 and abs(b-1/24)<1/384)
    means=[share(v,None,R) for v in units(labels)]
    fails=sum(abs(x-1/12)>=1/192 for x in means)
    print('complex' if complex_case else 'two real planes',
        f'a {a:.8f} b {b:.8f} dimension estimate {(.25-a)/b:.5f} means pass {ok}',
        f'repeat failures {fails} of {labels}, accepted {ok and not fails}')
    assert ok
    assert (fails==0)==complex_case

sample(True)
sample(False)
