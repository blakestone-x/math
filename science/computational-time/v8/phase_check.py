"""Independent finite checks for the two speed classifications. No large-N simulation."""
from fractions import Fraction as F
from itertools import product, combinations_with_replacement
from collections import defaultdict
from math import pi, tan, log, sin
import numpy as np
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import brentq
from scipy.integrate import quad

def transition(state, cap, law):
    ans=defaultdict(F)
    choices=[(j,x,p*F(1 if x else 3,4)) for j,p in law.items() for x in [0,1]]
    for picks in product(choices,repeat=len(state)):
        mass=F(1)
        positions=[]
        for idx,(j,x,p) in enumerate(picks):
            positions.extend([(state[idx]+x,idx,k) for k in range(j)])
            mass*=p
        positions.sort(key=lambda r:(-r[0],r[1],r[2]))
        ans[tuple(positions[:cap])]+=mass
    assert sum(ans.values())==1
    return ans

def finite():
    tests=0
    for M in (2,3,4):
        B=2*M
        q=F(1,B-1)
        ref={1:1-q,B:q}
        other={1:1-q,M:3*q/4,5*M:q/4}
        for law in [ref,other]:
            assert sum(law.values())==1 and sum(j*p for j,p in law.items())==2
        assert sum(j*j*p for j,p in other.items())>sum(j*j*p for j,p in ref.items())
        for n in range(1,M+1):
            for s in combinations_with_replacement(range(3),n):
                for k in range(1,M+1):
                    assert transition(s,k,ref)==transition(s,k,other)
                    tests+=1
    print('Full one-step retained genealogy distributions agree, rational cases:',tests)

def energy():
    k=brentq(lambda x:tan(x)-x,pi+0.001,1.5*pi-0.001)
    ratio=(k/pi)**2
    print('Critical coefficient from tan(k)=k:',f'{ratio:.10f}')
    errors=[]
    for n in [64,256,1024,4096]:
        j=np.arange(1,n,dtype=float)
        # -u'' + 2/x^2 u with zero endpoints on the unit interval
        reduced=eigh_tridiagonal(2+2/(j*j),-np.ones(n-2),select='i',
                                   select_range=(0,0),eigvals_only=True)[0]
        approx=reduced*n*n/pi**2
        print('Grid',n,'ratio',f'{approx:.10f}')
        errors.append(abs(approx-ratio))
    assert errors==sorted(errors,reverse=True) and errors[-1]<2e-7

def phase():
    # S for F(t)=min(1,t^-alpha). Compare numerical quadrature on log coordinates
    # with a separate sine-squared series evaluated by arbitrary precision.
    import mpmath as mp
    for a in [2.5,3.,3.5]:
        print('alpha',a,'width, S, scaled value')
        for w in (100,10000,1000000):
            s=quad(lambda x:(w/pi*sin(pi*x/w))**2,0,1)[0]
            s+=quad(lambda t:np.exp((1-a)*t)*(w/pi*sin(pi*np.exp(t)/w))**2,0,log(w),
                    epsabs=1e-10,epsrel=1e-12)[0]
            with mp.workdps(60):
                total=mp.mpf(0)
                for j in range(1,45):
                    t=2*j+1-mp.mpf(a)
                    moment=mp.mpf(1)/(2*j+1)+((mp.power(w,t)-1)/t if t else mp.log(w))
                    total+=(-1)**(j+1)*(2*mp.pi/w)**(2*j)*moment/mp.factorial(2*j)
                exact=float(total*(w/mp.pi)**2/2)
            assert abs(s-exact)<2e-11*(1+abs(s))
            scale=w**(3-a) if a<3 else log(w) if a==3 else 1.
            print(w,f'{s:.7f}',f'{s/scale:.7f}')
    print('Analytic diagnostics only. No claim of verified asymptotic speed.')
if __name__=='__main__':
    finite()
    energy()
    phase()
