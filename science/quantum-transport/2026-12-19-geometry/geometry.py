"""Independent numerical diagnostics for the exact pole indexing and geometry.

Use Python with mpmath, NumPy and SciPy. Optionally pass a folder containing the polynomial
coefficient boxes for n=2..20. No pole asymptotics are used to seed Newton steps.
"""
import sys
from pathlib import Path
import json
import numpy as np
from scipy.special import elliprf, ellipkm1, roots_legendre
from scipy.optimize import brentq
import mpmath as mp
mp.mp.dps=80

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def coeffs(row):
    # Parse P,Q,Re Delta,Im Delta directly from parity and monicity.
    n=row["n"]
    raw=iter(mp.mpf(k)/10**82 for k in row["x"])
    def poly(start,monic=False):
        p=[mp.mpf(0)]*(n+1)
        if monic:
            p[n]=1
        for j in range(start,n,2):
            p[j]=next(raw)
        return p
    P=poly(n%2,True)
    Q=[mp.mpf(0)]*(n+1)
    for j in range(0,n-1-n%2,2):
        Q[j]=next(raw)
    D=poly(n%2,True)
    E=poly(1-n%2)
    Delta=[a-1j*b for a,b in zip(D,E)]
    k=2*mp.mpf(abs(row['x'][-1]))/10**82
    return list(reversed(P)),list(reversed(Q)),list(reversed(Delta)),k


def solve(p):
    p=p[next(i for i,c in enumerate(p) if c):]
    init=np.roots(np.array(p,dtype=complex))
    roots=[]
    for z in init:
        x=mp.findroot(lambda t:mp.polyval(p,t),complex(z),solver='newton')
        assert abs(mp.polyval(p,x))<mp.mpf('1e-57')
        assert all(abs(x-y)>mp.mpf('1e-10') for y in roots)
        roots.append(x)
    return roots


class Map:
    def __init__(self,n,k,degree):
        nodes,weights=roots_legendre(degree)
        def mesh(a,b,pieces):
            grid=np.linspace(a,b,pieces+1)
            half=np.diff(grid)[:,None]/2
            return (grid[:-1,None]+half*(nodes+1)).ravel(),(half*weights).ravel()
        # Compact real segment with an exponential coordinate near its right edge.
        a=np.sqrt(1-k)
        s,r=mesh(0,-np.log(k/(1+a)),24)
        d=np.exp(-s)
        x=1-d
        self.X=x*x
        self.R=4/np.pi*ellipkm1((k/(d*(2-d)))**2)*d*r
        # Rotate the other kernel by pi/8 to cover the positive imaginary axis.
        t,r=mesh(0,np.pi/2,16)
        rot=np.exp(1j*np.pi/8)
        v=rot*np.tan(t)
        self.V=v*v
        self.I=2*(n-1)/np.pi*elliprf(0.,1-(k/(1+self.V))**2,1.)*rot*r/np.cos(t)**2
        self.k=k
        self.M=(n+1)/2

    def __call__(self,z):
        B=z*z-1
        m=(self.k/B)**2
        K=elliprf(0.,1-m,1.)
        Kc=elliprf(0.,m,1.)+(2j*K if B.real<0 else 0j)
        V=z*(np.sum(self.R/(self.X-z*z))+np.sum(self.I/(self.V+z*z)))
        return (V-1j*Kc)/(2*K)


def inspect(row):
    n=row['n']
    P,Q,Delta,k=coeffs(row)
    poles=solve(Delta)
    assert len(poles)==n and all(z.imag>0 and abs(z)<1 for z in poles)
    inside=sorted([z.real for z in solve(P) if z.real>mp.mpf('1e-25')],reverse=True)
    outside=sorted([1/z.real for z in solve(Q) if z.real>mp.mpf('1e-25')],reverse=True)
    assert len(inside)==n//2 and len(outside)==n//2-1
    assert all(a>b>c for a,b,c in zip(inside,outside,inside[1:]))
    assert mp.polyval(P,1)>mp.polyval(Q,1)>0
    m=n//2
    det=lambda z:mp.fprod(z-x*x for x in inside)
    minor=lambda z:mp.fprod(z-x*x for x in outside)
    mass=[minor(x*x)/mp.diff(det,x*x) for x in inside]
    assert min(mass)>0 and abs(sum(mass)-1)<mp.mpf("1e-57")
    assert mp.polyval(Q,0)*sum(y/(1-x*x) for x,y in zip(inside,mass))<1

    f,g=[Map(n,float(k),d) for d in [28,52]]
    roots=[complex(z) for z in poles if z.real>mp.mpf('1e-25')]
    central=[1j*float(z.imag) for z in poles if abs(z.real)<mp.mpf('1e-25')]
    assert len(roots)==n//2 and len(central)==n%2
    y=brentq(lambda a:g(1j*a).imag,.08,3,xtol=1.e-14)
    assert 0<y<1 and abs(g(1j*y)-g.M)<1.e-9
    if central:
        assert abs(1j*y-central[0])<1.e-10
    labels=[round(g(z).real) for z in roots+central]
    assert sorted(labels)==list(range(1,(n+1)//2+1))
    er=max(abs(g(z)-j) for z,j in zip(roots+central,labels))
    diff=max(abs(g(z)-f(z)) for z in roots+central)
    assert max(er,diff)<1.e-9
    # Half-index labels and the sharp radial pencil bound.
    pp=solve([a+b for a,b in zip(P,Q)])
    pm=solve([a-b for a,b in zip(P,Q)])
    pos=[z.real for z in pm if abs(z.imag)<mp.mpf("1e-25") and z.real>0]
    assert len(pos)==1 and max(map(abs,poles))<pos[0]<1
    half=[complex(z) for z in pp+pm if z.imag>mp.mpf("1e-25") and z.real>mp.mpf("1e-25")]
    hc=[1j*float(z.imag) for z in pp+pm if z.imag>mp.mpf("1e-25") and abs(z.real)<mp.mpf("1e-25")]
    assert len(half)==(n-1)//2 and len(hc)==1-n%2
    hlabels=[round(g(z).real-.5)+.5 for z in half+hc]
    assert sorted(hlabels)==[j+.5 for j in range(1,n//2+1)]
    her=max(abs(g(z)-j) for z,j in zip(half+hc,hlabels))
    assert her<1.e-9
    # Uniform semicircle mesh and slope on the positive imaginary side.
    theta=np.linspace(.02,np.pi/2,81)
    U=max(g(np.exp(1j*t)).imag for t in theta)
    alts=[g(1j*a) for a in np.geomspace(.08,3,81)]
    assert all(a.imag>b.imag for a,b in zip(alts,alts[1:]))
    assert U<0 and max(abs(a.real-g.M) for a in alts)<1.e-8
    print(f'{n:2}  {her:11.4g}  {er:11.4g}  {diff:11.4g}  {y:12.8f}  {float(max(map(abs,poles))):12.8f}  {U:11.4g}')
    return her,er,diff


if __name__=='__main__':
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-cubic'
    rows=sum((json.loads((path/file).read_text()) for file in ['boxes.json','boxes9-20.json']),[])
    print(' n    half error   target err    grid shift       axis M     max |pole|  max arc ImG')
    errors=[inspect(row) for row in rows]
    print('max errors',np.max(errors,axis=0))
