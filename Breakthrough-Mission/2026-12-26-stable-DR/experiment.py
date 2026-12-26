"""Finite-scale diagnostic on the solvable initial law in check_lattice.py.

No fitted constants. Floating-point values are not proofs or error bounds.
The retained prefix loses one slot per step. Missing positive coefficients
affect the zero probability only via exponentially damped normalization.
Requires Python 3.10+, NumPy and SciPy.
"""
import numpy as np
from scipy.signal import fftconvolve


def survival(beta, end=2048, pad=96):
    # m=2. Retain f(1),...,f(end+pad).  Compute q by geometric summation.
    k = np.arange(1, end+pad+1, dtype=float)
    u = np.r_[1.0, np.cumprod(k/(k+2+beta))]
    h = (beta/(2+beta)) * (2*u[:-1]-u[1:])
    weights = np.exp2(-np.arange(1, pad+1, dtype=float))
    vals = []
    for j in range(end+1):
        q = h[:pad] @ weights
        if j in (128, 512, 2048):
            vals.append(j*j*q)
        if j == end:
            break
        # Positive sites, f_next(k)=p*f(k+1)+(f_+*f_+)(k+1)/2
        h = (1-q)*h[1:] + fftconvolve(h, h)[:len(h)-1]/2
    return np.array(vals)


if __name__ == '__main__':
    print('beta      n=128      n=512     n=2048     proposed     pad delta')
    for b in (0.5, 1.0, 1.5, 2.0):
        val = survival(b)
        val2 = survival(b, pad=128)
        print(f'{b:4.1f}', *(f'{x:10.6f}' for x in val), f'{b*(b+2)/2:12.6f}',
              f'{np.max(np.abs(val-val2)):12.2e}')
