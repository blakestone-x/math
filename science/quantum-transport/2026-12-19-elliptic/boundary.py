"""Independent diagnostics of both contour boundary values by ODE continuation.

Only the explicit n=2,3 polynomials enter. No height inversion or mass
formula is used. This is a floating-point diagnostic, not an enclosure.
Requires NumPy and SciPy. Run with assertions enabled.
"""
import numpy as np
from scipy.integrate import quad, solve_ivp
from scipy.special import ellipk, ellipe

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def inspect(n):
    z = np.poly1d([1., 0.])
    if n == 2:
        P, Q = z*z-1/9, 2*np.sqrt(2)/9
        Delta = z*z+(2j/3)*z-1/3
        k = 4*np.sqrt(2)/9
        tz = (np.sqrt(2)+1j)/3
    elif n == 3:
        P, Q = z**3-z/3, 2/(3*np.sqrt(3))
        Delta = (z+1j/np.sqrt(3))*(z*z+(1j/np.sqrt(3))*z-2/3)
        k = 1/3
        tz = (np.sqrt(7)+1j)/(2*np.sqrt(3))
    else:
        raise ValueError("Use orders 2 or 3")
    DC = np.poly1d(Delta.c.conjugate())
    D1, C1 = Delta.deriv(), DC.deriv()
    w = k*k
    lam = 1j**(n-1)
    a, b = np.sqrt(1-k), np.sqrt(1+k)
    z0 = 4.
    t0 = (n-1)*np.pi/2 - 2*np.angle(Delta(z0))
    B0 = z0**2-1
    def integrate(g):
        return quad(g, 0., t0, complex_func=True, epsabs=2.e-14)[0]
    def omega(t):
        return 1/np.sqrt(B0**2-w*np.sin(t)**2)
    F0 = integrate(omega)
    O0 = integrate(lambda t: (w/2)*(np.exp(2j*t)-1)*omega(t))

    def rhs(z, state):
        F, O = state
        B, dB = z*z-1, 2*z
        D = Delta(z)
        u = lam*DC(z)/D
        du = (lam*C1(z)-u*D1(z))/D
        y = lam*B*(P(z)**2-Q**2)/D**2
        L = B*B + (w/2)*(u*u-1)
        dF = -(O+B*B*F-1j*B+1j*u*L/y)*dB/(B*(B**2-w)) - 1j*du/y
        dO = -B*F*dB-B*B*dF+1j*dB-1j*(B*u*dB+L*du)/y
        return np.array([dF,dO])

    def follow(points):
        state = np.array([F0, O0], dtype=complex)
        start = z0
        for end in points:
            dz = end-start
            sol = solve_ivp(lambda t,s: dz*rhs(start+t*dz,s),
                            (0.,1.),state,method='DOP853',
                            rtol=1.e-13,atol=1.e-14)
            assert sol.success
            state, start = sol.y[:,-1], end
        return state

    def at(z):
        return follow([z0+1.3j,z.real+1.3j,z])

    # Endpoint z=tz has T(z)=0 in the interior of the quadrant.
    assert abs(DC(tz)) < 1.e-14
    err_zero = np.max(abs(at(tz)-follow([z0+.24j,tz])))
    err = []
    for x in (.12*a, .5*a, .92*a, .5*(1+a), .5*(1+b), 1.1*b, 2*b):
        F, O = at(x)
        B = x*x-1
        R = (P(x)**2-Q**2)/(P(x)**2+Q**2)
        Fexp = 2*ellipk(1-w/B**2)/B if x<a else 0.
        Oexp = B*(1-R) - (2*B*ellipe(1-w/B**2) if x<a else 0.)
        err.append([abs(F.imag-Fexp),abs(O.imag-Oexp)])
    err_real = np.max(err,axis=0)

    err = []
    for v in (0.,.07,.22,.35,.51,1/np.sqrt(3),.75,1.,1.4,3.):
        F, O = at(1j*v)
        y = 1+v*v
        Fexp = -(n-1)*ellipk(w/y**2)/y
        Oexp = (n-1)*y*(ellipk(w/y**2)-ellipe(w/y**2))
        err.append([abs(F.real-Fexp),abs(O.real-Oexp)])
    err_imag = np.max(err,axis=0)
    if n == 3:
        assert abs(DC(1j/np.sqrt(3))) < 1.e-14
    print(f'n={n} endpoint path discrepancy at T=0 {err_zero:.3g}')
    print(f'  maximum positive real errors     Psi {err_real[0]:.3g}  Omega {err_real[1]:.3g}')
    print(f'  maximum imaginary axis errors    Psi {err_imag[0]:.3g}  Omega {err_imag[1]:.3g}')
    assert max(err_zero,*err_real,*err_imag)<1.e-10


if __name__ == '__main__':
    for n in (2,3):
        inspect(n)
