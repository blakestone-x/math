"""Three-return-stage scattering-only test. No floating reservoirs or heat."""
from math import sqrt, log10
import numpy as np

if not __debug__:
    raise RuntimeError("Enable assertions")

PAIRS = [(0,1),(0,2),(1,2)]  # H, A, B
CROSSINGS = [-1.,.5,2.]
SIGNS = [1.,1.,-1.]
EYE = np.eye(3)


def leakage(width, align):
    z = CROSSINGS[2]-width*sqrt(3)
    result = EYE.astype(complex)
    for k,pair in enumerate(PAIRS):
        R = np.zeros((3,3))
        if align:
            for l,(i,j) in enumerate(PAIRS[:k]):
                R[i,j] = width/(sqrt(2)*(CROSSINGS[k]-CROSSINGS[l]))
                R[j,i] = -R[i,j]
        V = np.linalg.solve(EYE+.5*R,EYE-.5*R)
        x = (z-CROSSINGS[k])/width-SIGNS[k]*sqrt(3)
        U = EYE.astype(complex)
        U[np.ix_(pair,pair)] = (x*np.eye(2)+np.array([[1j,1.],[-1.,-1j]])/sqrt(2))/(x+1j)
        result = result@V@U@V.T
    S = result@result.T
    assert np.max(abs(S-S.T)) < 3e-14
    assert np.max(abs(S@S.conj().T-EYE)) < 3e-14
    return abs(S[0,1])**2


for align in (False,True):
    x,y = [leakage(d,align) for d in (.04,.02)]
    drop = 10*log10(x/y)
    print(f"mixers={align} HA leakage {x:.10g} -> {y:.10g}, drop {drop:.4f} dB")
    assert drop>12 if align else drop<7
