"""Optional NumPy diagnostic for the moving-cutoff estimate. No certification."""
from math import exp, fsum, log, pi
import numpy as np

EDITS = np.array([248638593,358089555,440986045,510513898,571605529,626745453,
                  677394789,724499469,768713626,810511993,850252125,888211650])/1e8


def grid(m, b):
    a = np.arange(1,m+1)*pi**2
    natural = np.sqrt(2*a/3)
    v = np.where(natural<=b, natural, np.sqrt(a+.75*b*b)-b/2)
    v[:len(EDITS)] += EDITS-natural[:len(EDITS)]
    assert np.all(np.diff(v)>0)
    M = v[-1]
    assert M>b and abs(M*M+b*M-b*b/2-m*pi**2)<1e-8
    return M, v


def scaled_defect(M, v, order):
    """e^{2M} times 3/4 of the raw moment defect.
    Reflect the grid and integrate between consecutive hits in the u variable.
    The discarded corrections for the standardized loss are exponentially small.
    """
    z, weights = np.polynomial.legendre.leggauss(order)
    cuts = np.concatenate((np.arange(-28,1),v))
    positions = np.concatenate((v,2*M-v[::-1]))
    pieces = []
    for l,r in zip(cuts,cuts[1:]):
        u = (l+r)/2+z*(r-l)/2
        w = np.exp(u-M)
        xminus4 = ((1-w)/(1+w))**4
        start, end = np.searchsorted(positions,[l-45,r+45])
        a = np.exp(-np.abs(u[:,None]-positions[start:end]))
        S = (np.log1p(a)-np.log1p(-a)).sum(axis=1)
        y = (1+xminus4)*np.exp(2*(u-S))/((1+w)**4*(1+xminus4*np.exp(-2*S)))
        pieces.append(6*(r-l)*np.dot(weights,y))
    return fsum(pieces)


if __name__ == "__main__":
    print("Floating diagnostics for e^(2M) times 3/4 of the raw defect.")
    print("Initial grid uses displacement edits for every b.")
    print("The last column is the scaled defect minus 48 M exp(-b), divided by 24.")
    print("The predicted limit is approximately 2.58004. No certified bounds.")
    print("     m         M          b     M exp(-b)       defect      I proxy")
    for m in (128,512,2048):
        for b in (log(log(m)),log(m)/2, 4+log(m)/2, 7+log(m)/2):
            M,v = grid(m,b)
            loss = scaled_defect(M,v,20)
            repeat = scaled_defect(M,v,12)
            assert abs(loss-repeat)<1e-5
            h = M*exp(-b)
            print(f"{m:6d}  {M:9.4f}  {b:9.5f}  {h:11.4f}  {loss:11.4f}   {(loss-48*h)/24:10.6f}")
