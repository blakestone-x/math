import numpy as np
from scipy.optimize import brentq
from scipy.special import gamma
from math import pi
N=2**18
rng=np.random.default_rng(173)
c=rng.integers(0,2,N//2-1).astype(float)
# Finite Fourier truncations only; this is a diagnostic, not proof of random rates.
for p in [1.25,1.5,4.0]:
    k=np.arange(1,len(c)+1,dtype=float)
    w=c/k**p
    A=np.zeros(N,dtype=complex)
    A[1:len(k)+1]=w
    A[-len(k):]=w[::-1]
    h=(np.fft.ifft(A)*N).real
    beta=1/(2*p-1) if p<=1.5 else 1/3
    print("p",p,"predicted exponent",round(beta,9))
    for t in [30.,100.,300.,1000.]:
        K=np.fft.fft(np.exp(-1j*t*h))/N
        D=np.max(np.abs(K))
        assert abs(np.sum(np.abs(K)**2)-1)<1e-10
        print("  t",int(t),"D",format(D,'.9f'),"D*t^beta",format(D*t**beta,'.9f'))
    if p==4:
        # Smooth truncated curvature and simple inflections, checked by root refinement.
        n=8192
        kk=np.arange(1,n+1,dtype=float)
        ww=w[:n]
        x=np.linspace(0,2*pi,2049)
        v=-2*np.array([np.sum(ww*kk**2*np.cos(kk*z)) for z in x])
        roots=[]
        def h2(z):return -2*np.sum(ww*kk**2*np.cos(kk*z))
        def h3(z):return 2*np.sum(ww*kk**3*np.sin(kk*z))
        for l,r,vl,vr in zip(x[:-1],x[1:],v[:-1],v[1:]):
            if vl*vr<0: roots.append(brentq(h2,l,r))
        print("  smooth finite roots",len(roots),"min |h'''|",format(min(abs(h3(z)) for z in roots),'.9f'))
        assert roots and min(abs(h3(z)) for z in roots)>1e-6
# Fixed-angle cosine-block lower bound grid check independent of random sample.
for K in [32,128,512]:
    k=np.arange(K,2*K+1,dtype=float)
    z=np.linspace(0,pi,5001)
    mn=min(np.sum(np.cos(k*x)**2)/K for x in z)
    print("curvature density block K",K,"min ratio on grid",format(mn,'.9f'))
    assert mn>.05
print("PASS: finite FFT norm, smooth curvature and cosine block numerical checks")
