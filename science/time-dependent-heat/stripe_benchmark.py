"""A steady, small-amplitude check of the stationary stripe mechanism.

Run with Python 3.10+ and NumPy 2.x. No external data. This solves finite
Fourier/Legendre Galerkin systems for a manufactured roll in a 2-by-1 channel,
not the growing moving-square family. Convergence of these discrete solutions
is a diagnostic. This experiment does not test the high-power exponent or
dynamic stability. The underlying drive is multiplied by unit-mean masks,
so each case initially has its own power budget. A second comparison retunes
the manufactured amplitude before applying the mask to match gradient power.
Last digits are platform-dependent.
"""
import os
for key in ('OPENBLAS_NUM_THREADS', 'MKL_NUM_THREADS', 'OMP_NUM_THREADS'):
    os.environ[key] = '1'

import numpy as np
from numpy.polynomial.legendre import Legendre, leggauss

A, K, NU = 8., np.pi, 1.


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def stripe_spectrum():
    # Smooth nonnegative mask supported on half a period, mean one.
    t = 2*K*np.arange(32768)/32768
    c = np.cos(t)
    m = np.zeros_like(t)
    m[c > 0] = np.exp(1-c[c > 0]**-2)
    return np.fft.rfft(m/m.mean(), norm='forward').real


MASK = stripe_spectrum()


def solve(n, bandwidth, size, amplitude=A):
    # n=0 is an unmasked drive. Exclude the x-mean streamfunction by
    # symmetry: streamfunction odd, temperature and vertical force even.
    # All quadratic products use exact-mode padding in x and Gauss
    # quadrature sufficient for products of three polynomial basis functions.
    limit = max(12, bandwidth*n+2)
    nx = 3*limit+2
    d = 1j*K*np.arange(limit+1)[:, None]
    k2 = np.abs(d)**2
    t, weights = leggauss(2*size+10)
    z, weights = (t+1)/2, weights/2

    def basis(order, derivative):
        return np.stack([Legendre.basis(j+order).integ(
            m=order-derivative, lbnd=-1.)(t)*.5**(order-derivative)
            for j in range(size)], axis=1)

    b, bz, bzz = (basis(2, j) for j in range(3))
    e, ez = (basis(1, j) for j in range(2))

    def gram(basis_values):
        return basis_values.T @ (weights[:, None]*basis_values)

    # b vanishes with its normal derivative at both walls. e has zero trace.
    stokes = NU*(gram(bzz)+2*k2[:, :, None]*gram(bz)
                 +k2[:, :, None]**2*gram(b))
    diffusion = gram(ez)+k2[:, :, None]*gram(e)
    sinv, tinv = np.linalg.inv(stokes), np.linalg.inv(diffusion)

    def apply(inv, rhs):
        return np.einsum('kij,kj->ki', inv, rhs)

    def values(spec):
        return np.fft.irfft(spec, n=nx, axis=0, norm='forward')

    def modes(grid):
        return np.fft.rfft(grid, axis=0, norm='forward')[:limit+1]

    def mean(grid):
        return grid.mean(axis=0) @ weights

    # Manufactured solution psi = amplitude*h(z)*sin(pi*x), (v,w)=(-psi_z,psi_x).
    # With omega=Delta psi, curl balance reads nu*Delta omega =
    # u.grad omega - F_x. Horizontal momentum has zero x mean by parity, so
    # the remaining curl-free field is the gradient of a periodic pressure.
    h = z**2*(1-z)**2
    hp, hpp, hppp = 2*z*(1-z)*(1-2*z), 2-12*z+12*z*z, 24*z-12
    a = amplitude
    f1 = NU*a/K*(24-2*K**2*hpp+K**4*h)
    f2 = -a*a/4*(h*hppp-hp*hpp)
    # |h|<=1/16, |h'|<=1/5, -1<=h''<=2, |h'''|<=12.
    f0 = NU*a/K*(24+2*K**2+K**4/16)+a*a/4*(12/16+2/5)
    require(np.all(f0 >= abs(f1)+abs(f2)), 'upward force bound')

    def mask(j):
        if not n:
            return (j == 0).astype(float)
        return np.where(j % n == 0, MASK[abs(j)//n], 0.)

    # Project the product, including all shifts that enter a retained mode.
    # Truncation can give small pointwise oscillations outside support.
    j = np.arange(limit+1)[:, None]
    force = (mask(j)*f0 + .5*(mask(j-1)+mask(j+1))*f1
             + .5*(mask(j-2)+mask(j+2))*f2)
    fw = (force*weights) @ b

    def velocity(psi):
        return values(-psi @ bz.T), values((d*psi) @ b.T)

    def advect(v, w, field, basis0, basis1):
        # Weak divergence of u*field with impermeable plates.
        return d*((modes(v*field)*weights) @ basis0) - (
            (modes(w*field)*weights) @ basis1)

    def momentum(psi):
        v, w = velocity(psi)
        omega = values(psi @ bzz.T - (k2*psi) @ b.T)
        rhs = advect(v,w,omega,b,bz)-d*fw
        return apply(sinv, 1j*rhs.imag)

    def fixed_point(step):
        old = np.zeros((limit+1,size), dtype=complex)
        for _ in range(100):
            new = step(old)
            if np.linalg.norm(new-old) <= 2e-12*(1+np.linalg.norm(new)):
                return new
            old = new
        raise ArithmeticError('fixed point failed to converge')

    psi = fixed_point(momentum)
    v,w = velocity(psi)
    source = (((d*psi) @ b.T)*weights) @ e

    def heat(y):
        # T=1-z+Y and -Delta Y = w - div(u Y)
        rhs = source - advect(v,w,values(y @ e.T),e,ez)
        return apply(tinv, rhs.real)

    y = fixed_point(heat)
    theta = values(y @ e.T)
    diss = mean(values(y @ ez.T)**2 + values((d*y) @ e.T)**2)
    flux = 1+mean(w*theta)
    require(abs(diss-(flux-1)) < 1e-10, 'thermal energy balance')
    omega = values(psi @ bzz.T-(k2*psi) @ b.T)
    require(abs(NU*mean(omega**2)-mean(w*values(force))) < 1e-8,
            'mechanical power balance')
    angle = 2*K*np.arange(nx)[:, None]/nx
    err = mean((v+a*hp*np.sin(angle))**2+(w-a*K*h*np.cos(angle))**2)
    err_grad = mean((omega-a*(hpp-K**2*h)*np.sin(angle))**2)
    return np.array([np.sqrt(err), np.sqrt(err_grad), flux, mean(omega**2)])


def main():
    require(np.allclose(solve(0,0,12,0), [0,0,1,0], atol=1e-12, rtol=0),
            'diffusion baseline')
    print('PASS  diffusion baseline Nu=1')
    print('A fixed drive times unit-mean masks, unequal power budgets. P is mean squared velocity gradient.')
    print('Steady Galerkin benchmark, L=2, viscosity=diffusivity=1, amplitude=8')
    print('n=0 uses full force, n>0 uses fixed stripes occupying half the area')
    print('Errors are RMS differences from the unmasked manufactured velocity')
    results, matched = [], []
    for bandwidth, size in [(32,24), (56,36)]:
        tail = np.linalg.norm(MASK[bandwidth+1:])/np.linalg.norm(MASK)
        print(f'Legendre basis size {size}, mask Fourier tail ratio {tail:.2e}')
        print(' n    max mode    velocity err    gradient err     Nu           |Nu-Nu0|    P/P0')
        rows = []
        for n in [0,4,8,16,32,64]:
            row = solve(n,bandwidth,size)
            if n == 0:
                require(max(row[:2]) < 1e-9, 'manufactured reference')
                ref, power = row[2:]
            print(f'{n:2d}   {max(12,n*bandwidth+2):7d}    {row[0]:12.5e}    '
                  f'{row[1]:12.5e}    {row[2]:.9f}   {abs(row[2]-ref):.4e}  {row[3]/power:9.6f}')
            rows.append(row)
        results.append(np.array(rows))
        print('Matched mean squared gradient. Retune drive parameter A before masking.')
        print(' n         A           P/P0             Nu        fraction of Nu0-1')
        equal = []
        for j,n in enumerate([4,8,16,32,64],1):
            # For a Stokes solve with linear forcing the squared gradient is
            # proportional to A^2. Correct the small nonlinear error iteratively.
            a, row = A, rows[j]
            for _ in range(12):
                a *= np.sqrt(power/row[3])
                row = solve(n,bandwidth,size,a)
                if abs(row[3]/power-1) < 1e-8:
                    break
            require(abs(row[3]/power-1)<1e-8, 'matched gradient power')
            ratio = (row[2]-1)/(ref-1)
            print(f'{n:2d}   {a:11.7f}    {row[3]/power:12.9f}   {row[2]:12.9f}    {ratio:11.7f}')
            equal.append(ratio)
        matched.append(np.array(equal))
    change = abs(results[1]-results[0]).max(axis=0)
    print('Max changes on refinement in velocity error, gradient error, Nu and P')
    print(*(f'{c:.3e}' for c in change))
    require(np.all(change < [1e-5, 3e-3, 1e-8, 3e-2]), 'refinement control')
    require(np.all(np.diff(results[1][1:,:2], axis=0)<0), 'velocity convergence')
    require(abs(results[1][-1,2]-ref)<1e-5, 'heat flux comparison')
    drift = max(abs(matched[0]-matched[1]))
    print(f'Max change in matched excess fraction on refinement {drift:.3e}')
    require(drift<1e-4, 'matched excess refinement')
    print('PASS  matched power ratios within 1e-8')
    print('PASS  manufactured velocity, both energy balances and fine-grid trend')
    print('Finite steady experiment only. No high-power scaling or stability test.')


if __name__ == '__main__':
    main()
