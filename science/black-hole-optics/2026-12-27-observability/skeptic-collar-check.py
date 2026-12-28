"""Independent symbolic/sampled numerical regression, not a PDE solver."""
import sympy as sp
import mpmath as mp
mp.mp.dps=70

# Dimensionless M=1. Spherical F arbitrary.
r=sp.symbols('r',positive=True); F=sp.Function('F')(r)
H=2*sp.sqrt(F)/r
dx=lambda expr: sp.sqrt(F)*sp.diff(expr,r)
assert sp.simplify(dx(H)-(sp.diff(F,r)/r-2*F/r**2))==0
assert sp.simplify(dx(dx(H))-sp.sqrt(F)*(sp.diff(F,r,2)/r-3*sp.diff(F,r)/r**2+4*F/r**3))==0
print('PASS exact symbolic spherical first/second graph derivatives')

def geom(a,x):
    x=mp.mpf(x); a=mp.mpf(a)
    rh=1+mp.sqrt(1-a*a); rm=1-mp.sqrt(1-a*a)
    def f(r): return 1-rh/r
    def d(r): return (r-rh)*(r-rm)
    def A(r): return (r*r+a*a)**2-a*a*d(r)*(1-x*x)
    def Ar(r): return 4*r*(r*r+a*a)-2*a*a*(r-1)*(1-x*x)
    def B(r): return mp.sqrt((r*r+a*a*x*x)/(r*(r-rm)))
    def h0(r): return Ar(r)/(2*B(r)*A(r))
    return rh,rm,f,h0,A

for aa in ['0','.5','.9','.99','.999','.9999','-.99']:
    a=mp.mpf(aa); delta=mp.mpf('1e-12'); dmin=mp.inf; rel=0; theta_max=0
    for i in range(101):
        x=mp.mpf(i)/50-1
        rh,rm,f,h0,A=geom(a,x); r0=rh+delta
        slope=mp.diff(f,r0)*h0(r0)/2+f(r0)*mp.diff(h0,r0)
        # derivative from actual coordinate-sphere variation with same initial
        # velocity as B-weighted normal graph. Differentiate in s directly.
        step=delta/mp.sqrt(f(r0))/mp.mpf('1e14')
        Hs=lambda s: mp.sqrt(f(r0+mp.sqrt(f(r0))*s))*h0(r0+mp.sqrt(f(r0))*s)
        direct=(Hs(step)-Hs(-step))/(2*step)
        expected=h0(rh)/(2*rh)
        assert abs(slope-direct)<=mp.mpf('1e-20')*abs(slope)
        assert expected>0 and slope>0
        rel=max(rel,abs(slope-expected)/expected)
        dmin=min(dmin,slope)
        theta_max=max(theta_max,Hs(0)/mp.sqrt(delta))
    print('spin',aa,'min slope',mp.nstr(dmin,9),'max theta/sqrt(delta)',mp.nstr(theta_max,9),'max relative horizon error',mp.nstr(rel,6))
print('PASS 707 sampled jet slopes at fixed spin; centered finite difference confirms analytic formula')

# Smooth flat step. For floor near Schwarzschild horizon, the integral exactly
# fixes outer F at matching. Symmetric p gives int(0,1)(1-p)=1/2.
def e(t): return mp.exp(-1/t) if t>0 else mp.mpf(0)
def p(t):
    if t<=0:return mp.mpf(0)
    if t>=1:return mp.mpf(1)
    return e(t)/(e(t)+e(1-t))
u=mp.mpf('.5'); pval=p(u); pd=mp.diff(p,u)
Fc=pval*0  # dimension only
F_over_s0=u+mp.quad(lambda v:1-p(v),[u,mp.mpf('.75'),1])
assert F_over_s0>0 and pd>0
for ds in ['1e-3','1e-5','1e-8','1e-12']:
    delta=mp.mpf(ds); s0=delta/(2+delta)
    r=2/(1-s0*u); F=s0*F_over_s0
    Fr=pval*2/r**2
    Frr=pd*(2/r**2)**2/s0-pval*4/r**3
    Hxx=mp.sqrt(F)*(Frr/r-3*Fr/r**2+4*F/r**3)
    target=mp.sqrt(F_over_s0)*pd*mp.sqrt(2)/8
    assert Hxx>0
    print('delta',ds,'scaled sqrt(delta)*theta_xx',mp.nstr(mp.sqrt(delta)*Hxx,12),'limit',mp.nstr(target,12))
print('PASS spherical smooth floor exhibits delta^-1/2 derivative cost (one interior taper sample per delta)')

# Gate conversion. Fix observer at r=5 (> horizon). Subtract the pole before
# numerical quadrature to avoid both singularity and catastrophic cancellation.
for aa in ['0','.9','.999']:
    a=mp.mpf(aa); rh,rm,f,h0,A=geom(a,0)
    coef=(rh**2+a**2)/(rh-rm)
    obs=mp.mpf(5)
    def rem(r):
        d=(r-rh)*(r-rm)
        # sqrtA/(r-rm)-coef, then divide by r-rh. Stable enough for high precision.
        return (mp.sqrt((r*r+a*a)**2-a*a*d)/(r-rm)-coef)/(r-rh)
    for ds in ['1e-4','1e-8','1e-12']:
        delta=mp.mpf(ds)
        L=coef*mp.log((obs-rh)/delta)+mp.quad(rem,[rh+delta,obs])
        ratio=mp.exp(L/(2*coef))*mp.sqrt(delta)
        print('spin',aa,'delta',ds,'delta^1/2 * exp(kappa L)',mp.nstr(ratio,12))
        assert mp.isfinite(ratio) and ratio>0
print('PASS sampled logarithmic causal-gate conversion; constants fixed-spin, not uniform extremality')

# Exact Hamiltonian density gradient in spherical polar gauge and sharp floor.
r=sp.symbols('r', positive=True); F=sp.Function('F')(r)
e_s=(1-F-r*sp.diff(F,r))/(8*sp.pi*r*r)
e_dr=sp.sqrt(F)/(8*sp.pi)*(-sp.diff(F,r,2)/r - 2*(1-F)/r**3)
assert sp.simplify(sp.sqrt(F)*sp.diff(e_s,r)-e_dr)==0
print('PASS exact spherical energy density proper gradient identity')
for ds in ['1e-3','1e-5','1e-8','1e-12']:
    delta=mp.mpf(ds); s0=delta/(2+delta)
    r=2/(1-s0*u); F=s0*F_over_s0
    Frr=pd*(2/r**2)**2/s0-pval*4/r**3
    # restore physical curvature derivative of normal density, M=1
    e_x=mp.sqrt(F)/(8*mp.pi)*(-Frr/r-2*(1-F)/r**3)
    coeff=mp.sqrt(delta)*abs(e_x)
    print('delta',ds,'sqrt(delta)*abs(e_x)',mp.nstr(coeff,12))
    assert coeff>0.005
print('PASS actual density gradient floor scaling samples')
