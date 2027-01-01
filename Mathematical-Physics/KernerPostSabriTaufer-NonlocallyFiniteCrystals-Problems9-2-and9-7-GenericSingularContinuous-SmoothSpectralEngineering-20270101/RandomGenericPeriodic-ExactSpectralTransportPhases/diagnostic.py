import numpy as np
from scipy.integrate import quad
from scipy.special import gamma
from math import pi
# Exact variance prefactors and oscillatory cancellation, Bernoulli sigma^2=1/4.
sig2=.25
for p in [1.25,1.5]:
    alpha=2*p-1
    if p<1.5:
        Ip=pi/(4*gamma(1+alpha)*np.sin(pi*alpha/2))
        const=8*sig2*Ip
    else:
        const=2*sig2
    print(f"p={p} predicted variance={const:.9f}")
    for t in [30.,100.,300.,1000.]:
        a=t**(2/alpha) if p<1.5 else t*np.sqrt(np.log(t))
        d=1/a; N=min(2000000,int(np.ceil(200/d)))
        k=np.arange(1,N+1,dtype=float)
        w=k**(-2*p)*np.sin(k*d/2)**2
        v=16*sig2*t*t*np.sum(w*np.sin(.87*k+k*d/2)**2)
        cross=16*sig2*t*t*np.sum(w*np.sin(.87*k+k*d/2)*np.sin(1.43*k+k*d/2))
        print(f"t={t:5.0f} N={N:7d} variance~{v:.8f} cross~{cross:.8f}")
        assert np.isfinite(v+cross)
    if p<1.5:
        assert abs(v-const)/const<.015 and abs(cross)/const<.01
    else:
        assert abs(cross)<.1
# Periodic classification check using (23), knot midpoint and numerical derivative.
for c in [[1,0],[1,2,0],[1,2,1,0],[1,1,1],[0,1,0,0],[2,0,0,2]]:
    c=np.asarray(c); q=len(c); b=np.fft.fft(np.roll(c,1))/q
    def hd(x):
        y=np.mod(x+np.arange(q)/q,1)
        return -4*pi*pi*np.sum(b.real*(.5-y))+4*pi*np.sum(b.imag*np.log(2*np.abs(np.sin(pi*y))))
    def hdd(x):
        return 4*pi*pi*(c[-1]+np.sum(b.imag/np.tan(pi*(x+np.arange(q)/q))))
    x=(np.arange(q)+.5)/q
    delta=1e-6
    assert np.max(np.abs(np.array([(hd(z+delta)-hd(z-delta))/(2*delta)-hdd(z) for z in x])))<1e-5
    degenerate=c[-1]==0 and np.max(np.abs(b.imag))<1e-12
    slopes=np.array([hd(z)/(2*pi) for z in x])
    if degenerate:
        rounded=np.round(slopes,9)
        counts=np.unique(rounded,return_counts=True)[1]
        print(f"period={c.tolist()} degenerate slopes={rounded.tolist()} limsup={counts.max()/q:.9f}")
        assert np.max(np.abs([hdd(z) for z in x]))<1e-8
    else:
        print(f"period={c.tolist()} nondegenerate curvature_mid={[round(float(hdd(z)),6) for z in x]}")
print("PASS: variance scaling and periodic derivative diagnostics")
