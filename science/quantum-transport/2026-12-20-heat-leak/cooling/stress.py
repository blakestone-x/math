"""Stress-test electron-phonon anchoring, crosstalk and photon leakage.

Uses Python 3, numpy and scipy. Floating-point diagnostics only.
"""
from math import pi, sqrt
import numpy as np
from scipy.optimize import root, brentq
from scipy.special import expit
from scipy.integrate import quad

if not __debug__:
    raise RuntimeError("Enable assertions")

KB, H = 1.380649e-23, 6.62607015e-34
WATT = KB**2/H
EFF, V, S = .475, 3.3, pi**2/3
DESIGN = {4:(6.86572,.18487), 8:(6.7893,.12759)}

def cu(vol_um3, tc, sigma=2e9):
    return vol_um3*1e-18*sigma*tc**3/WATT

def pixel(n, exponent=5):
    """Adaptive real-line quadrature, split at the filter center."""
    m,w=DESIGN[n]
    def run(k,cross=0,common_cold=False):
        # A local, A remote, B local and B remote couplings
        ka,ca,kb,cb=(0,k,k,0) if common_cold else (k,cross,k,cross)
        def calculate(y):
            i,t,u=y
            def density(z):
                e=m+w*z
                tau=n/(1+(z**4-z*z+.1)**2)
                return w*tau*(expit((-i-e)/t)-expit((V+i-e)/u))
            def moment(s):
                def f(z):
                    return density(z)*(m+w*z)**s
                return sum(quad(f,l,r,epsabs=5e-14,epsrel=2e-12)[0]
                           for l,r in [(-np.inf,-1),(-1,1),(1,np.inf)])
            j,e=moment(0),moment(1)
            h=(S*(4-t*t)-i*i)/2
            c=V*i+(S*(u*u-1)+i*i)/2
            a_in=ka*(2**exponent-t**exponent)
            a_out=ca*(t**exponent-1)
            b_in=cb*(2**exponent-u**exponent)
            b_out=kb*(u**exponent-1)
            return (j-i,h+a_in-a_out-e,c+b_out-b_in-e),e,h+a_in+b_in,c+a_out+b_out,a_out+b_in
        guess=[.0063,2.,1.] if not common_cold else [-.01,1.01,1.]
        s=root(lambda y: calculate(y)[0],guess,tol=2e-13)
        i,t,u=s.x
        resid,e,hot,cold,leak=calculate(s.x)
        assert min(t,u)>0 and max(map(abs,resid))<1e-10
        assert abs(hot-cold)<2e-10 and abs(hot-e-leak)<1e-10
        p=V*i
        return p,p/hot,p/EFF-hot,t,u,hot
    return run

def capacitance(d,r=50,tc=1):
    # Conservative upper bound from dropping RC rolloff in the denominator.
    return sqrt(d/(4*r*r*pi**4))*H/(2*pi*KB*tc)

if __name__=='__main__':
    print("Power scale at 1 K in W",format(WATT,'.10g'))
    print("One matched photon mode at 2 K / 1 K, W", format(WATT*pi**2/2,'.10g'))
    for tc in [1,.2,.1]:
        print("cold K, Cu sample B k, volume for k=40 (um^3)",tc,format(cu(.43,tc),'.7g'),format(40/cu(1,tc),'.7g'))
    print("channels, coupling, cross coupling, power, efficiency, spare heat, T, U, hot input")
    for n in DESIGN:
        op=pixel(n)
        for k in [0,cu(.43,.1),40,cu(.43,1)]:
            for c in ([0,1e-6,1e-5] if k==40 else [0]):
                row=op(k,c)
                print(n,format(k,'.8g'),c,*['%.9g'%val for val in row])
        ideal=op(40)
        p,eff,d=ideal[:3]
        assert p>.02 and d>0
        limit=brentq(lambda c: op(40,c)[2],0,.0001,xtol=1e-14)
        assert op(40,limit)[0]>.02
        assert op(40,limit*.99)[2]>0>op(40,limit*1.01)[2]
        print("nominal cross coupling root / ratio to k=40",format(limit,'.7g'),format(limit/40,'.7g'))
        print("conditional direct photon allowance ppm / 50 ohm fF at 1 K",
              format(1e6*2*d/pi**2,'.7g'),format(capacitance(d)*1e15,'.7g'))
        cold=op(40,common_cold=True)
        print("common cold substrate power",format(cold[0],'.8g'))
        assert cold[0]<0
    print("Checks passed")
