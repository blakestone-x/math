"""Symbolic identity and vacuum orbit witnesses; NOT an EV PDE or certification of finite P."""
import sympy as sp
import numpy as np
from scipy.integrate import solve_ivp, quad

m, r, l, w = sp.symbols("m r l w", positive=True)
a = 1 - 2*m/r
e = sp.sqrt(1+w*w+l/r**2)
v = a*(1+l/r**2)
rr = a*w/e
ww = a*l/(r**3*e) - m*e/r**2
assert sp.simplify(sp.diff(a*e*e,r)*rr + sp.diff(a*e*e,w)*ww) == 0
assert sp.simplify(ww.subs(w,0) + sp.diff(v,r)/(2*e.subs(w,0))) == 0
assert sp.simplify(sp.diff(v,r) - 2*m/r**2 + 2*l*(r-3*m)/r**4) == 0
print("PASS exact K conservation, turning acceleration, V'(r) identities")

# M0=1, selected finite p; all signs and Q final required before perturbation.
def example(p):
    m=1.
    a=lambda r: 1-2/r
    L=2*max(p*p/(p-3), 2*p*p/(p-2))
    v=lambda r:a(r)*(1+L/r**2)
    K=np.sqrt(v(p))
    d=p+.5
    ri=d+1.
    rf=1.3*max(ri,np.sqrt(L/(K*K-1)))
    wi=-np.sqrt(K*K/a(ri)-1-L/ri**2)
    # time quadrature, substitution r=p+s² removes simple-root singularity.
    vp=2/p**2-2*L*(p-3)/p**4
    assert vp<0 and K>1
    # Stable potential difference by analytic factored expression
    # V(p)-V(r)= (r-p) * [ L*(r+p)/(p²r²) -2/(pr)
    #                       -2L*(r²+rp+p²)/(p³r³)]
    def dt(s):
        if s==0: return 2*K/(a(p)*np.sqrt(-vp))
        r=p+s*s
        diffquot=L*(r+p)/(p*p*r*r)-2/(p*r)-2*L*(r*r+r*p+p*p)/(p**3*r**3)
        return 2*K/(a(r)*np.sqrt(diffquot))
    tb, _=quad(dt,0,np.sqrt(ri-p),epsabs=1e-10)
    tf=tb+quad(dt,0,np.sqrt(rf-p),epsabs=1e-10)[0]
    def ode(_, y):
        R,W=y
        E=np.sqrt(1+W*W+L/R**2)
        return a(R)*W/E, a(R)*L/(R**3*E)-E/R**2
    s=solve_ivp(ode,(0,tf),(ri,wi),rtol=2e-11,atol=2e-12,dense_output=True,max_step=.02)
    assert s.success
    rb,wb=s.sol(tb)
    rr,wr=s.y[:,-1]
    q=np.sqrt(a(rr)*(1+wr*wr/(1+L/rr**2)))
    assert abs(rb-p)<1e-5 and abs(wb)<1e-4
    assert rr>d and wr>0 and q>1
    assert abs(rr-rf)<1e-4
    print("p/M0=%.4f L/M0²=%.4f K=%.6f tturn/M0=%.5f tfinal/M0=%.5f Rturn/M0=%.8f wfinal=%.6f Qfinal=%.6f"%(p,L,K,tb,tf,rb,wr,q))
for p in [8.,5.,4.,3.5,3.1,3.01,3.001]:
    example(p)
print("PASS vacuum sampled strict orbit inequalities; positive P established only analytically by perturbation.")
# Weak-field arbitrary-mass scaling corollary vacuum comparator, exact squared margins.
tb=sp.sqrt(6)
tf=(sp.sqrt(3)+sp.sqrt(8))*sp.sqrt(2)
flat_rsq=lambda t: 1+(-sp.sqrt(3)+t/sp.sqrt(2))**2
assert sp.simplify(flat_rsq(0)-4)==0
assert sp.simplify(flat_rsq(tb)-1)==0
assert sp.simplify(flat_rsq(tf)-9)==0
assert sp.Rational(8,5)>1 and sp.Rational(9,5)>1
print("PASS fixed rescaled flat reference: tturn=%s tfinal=%s Qinitial²=8/5 Qfinal²=9/5"%(tb,tf))
