"""Symbolic and sampled checks of the EV escape comparison; not an EV PDE solver."""
import sympy as S
import numpy as np
q, qp, lamt, mur, lamr, h, e, r, L, w=S.symbols('q qp lamt mur lamr h e r L w',real=True)
assert S.expand(qp*(1+q**2)-q*(1+qp**2)-(qp-q)*(1-q*qp))==0
# Derive cancellation of centrifugal terms along characteristics.
E=S.sqrt(1+w**2+L/r**2)
Rdot=h*w/E
Wdot=-lamt*w-h*mur*E+h*L/(r**3*E)
assert S.simplify((S.diff(E,r)*Rdot+S.diff(E,w)*Wdot)/E+lamt*w**2/E**2+h*mur*w/E)==0
assert S.simplify(-S.diff(S.log(S.sqrt(1+L/r**2)),r)-L/(r**3*(1+L/r**2)))==0
print("PASS exact characteristic and angular normalization identities")
rng=np.random.default_rng(95)
for i in range(1000):
    qset=rng.uniform(0,1,20)
    mass=rng.uniform(0,1,20)
    mn=qset.min(); mx=qset.max()
    assert np.dot(mass,(qset-mn)*(1-mn*qset))>=-1e-15
    assert np.dot(mass,(qset-mx)*(1-mx*qset))<=1e-15
print("PASS 1000 arbitrary positive discrete velocity mixtures, extrema signs")
M=1.; robs=2.8
x=lambda r:r+2*M*np.log(r/(2*M)-1)
for T in [1,10,20,40,50]:
    # choose stronger than exact requirement (subtract one more log unit)
    d=np.exp((x(robs)-T)/(2*M)-3)
    rplus=2*M*(1+d)
    rminus=2*M*(1+d/2)
    D=1-2*M/rminus
    W=2*np.sqrt((1+(.1/rminus**2))*(1-D)/D)
    assert D*(1+W*W/(1+.1/rminus**2))>1
    assert rminus<rplus<robs and x(robs)-x(rplus)>T
    print(f"sample M=1 T={T}: delta={d:.5e}, w_min={W:.5e}, gate={x(robs)-x(rplus):.6g}")
print("PASS gate and sufficient momentum threshold (sampled, not a PDE solver)")
